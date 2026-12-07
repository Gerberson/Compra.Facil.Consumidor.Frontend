---
id: infraestrutura-padroes
tipo: referencia
status: ATIVO
req: null
tags:
  - tipo/referencia
  - status/ativo
---

> Exemplos de implementacao dos padroes de [[pua/skills/especialista-infraestrutura/SKILL|especialista-infraestrutura]].
> O documento normativo (IDs, responsabilidade, autoridade) e o `SKILL.md`.

# Padroes de Implementacao - especialista-infraestrutura

# Padrões de Implementação (SKILL-DECISION-020)

> Padrões derivados de implementações reais (extraídos de demandas concluídas). Adapte ao contexto.

### Padrão I1 — VO com estado → coluna bruta + VO computado

**Quando usar:** Value Object que herda base de notificações (tem estado de validação).

**Diretriz:** não mapear o VO direto. Persistir o valor primitivo e expor o VO como propriedade computada.

**Código:**

```csharp
// Entidade
public class Produto : Notificavel
{
    public string SkuValor { get; private set; }        // coluna persistida
    public decimal PrecoValor { get; private set; }
    public Sku Sku => new(SkuValor);                    // VO computado
    public Preco Preco => new(PrecoValor);
}

// Mapping (Fluent API)
builder.Property(p => p.SkuValor).HasColumnName("Sku").HasMaxLength(20).IsRequired();
builder.Property(p => p.PrecoValor).HasColumnName("Preco").HasColumnType("decimal(18,2)").IsRequired();

builder.Ignore(p => p.Sku);
builder.Ignore(p => p.Preco);
```

**Convenções:**
- Colunas mantêm o nome de negócio (`Sku`, `Preco`).
- VOs e coleções de notificação sempre `Ignore()` no mapping.
- Consultas usam a coluna bruta: `p.SkuValor == sku`.

**Anti-padrão:** `HasConversion`/`OwnsOne` em VO que herda `Notificavel`.
```csharp
// ❌ NÃO FAÇA — InvalidCastException / falha de materialização
builder.Property(p => p.Sku).HasConversion(new SkuConverter());
```

---

### Padrão I2 — Ciclo de migration

**Quando usar:** toda alteração de modelo.

**Fluxo:**
```bash
# 1. Gerar
dotnet ef migrations add InitialCreate --project Infrastructure --startup-project API

# 2. Aplicar
dotnet ef database update --project Infrastructure --startup-project API

# 3. Verificar (sem pendências)
dotnet ef migrations list --project Infrastructure --startup-project API
```

**Convenções:**
- `EnsureCreatedAsync` **nunca** no codebase.
- Antes de rodar a API: `database update` (evita erro `42703: column ... does not exist`).
- Migration vazia (sem operações) não agrega — remover com `dotnet ef migrations remove`.
- Projeto precisa de `Microsoft.EntityFrameworkCore.Design` para os comandos.

**Anti-padrão:** assumir schema sincronizado.
```bash
# ❌ NÃO FAÇA
dotnet run --project API   # sem aplicar migration → erro de coluna inexistente
```

---

### Padrão I3 — Repository do zero

**Quando usar:** acesso a dados de um agregado.

**Fluxo:** interface no Domain → implementação no Infrastructure → registro no DI.

**Código:**

```csharp
// Domain/Interfaces/IProdutoRepository.cs
public interface IProdutoRepository
{
    Task Adicionar(Produto produto);
    void Atualizar(Produto produto);
    void Remover(Produto produto);
    Task<Produto?> ObterPorId(Guid id);
    Task<Produto?> ObterPorSku(string sku);
    Task<(List<Produto> Itens, int Total)> Listar(ProdutoListarFiltros filtros);
}

// Infrastructure/.../ProdutoRepository.cs
public class ProdutoRepository(AppDbContext context) : IProdutoRepository
{
    public async Task Adicionar(Produto produto)
    {
        await context.Produtos.AddAsync(produto);
        await context.SaveChangesAsync();
    }

    public async Task<Produto?> ObterPorSku(string sku)
        => await context.Produtos.FirstOrDefaultAsync(p => p.SkuValor == sku);

    public async Task<(List<Produto> Itens, int Total)> Listar(ProdutoListarFiltros filtros)
    {
        var query = context.Produtos.AsNoTracking();
        if (filtros.CategoriaId.HasValue)
            query = query.Where(p => p.CategoriaId == filtros.CategoriaId.Value);
        var total = await query.CountAsync();
        var itens = await query.Skip((filtros.Pagina - 1) * filtros.TamanhoPagina)
                               .Take(filtros.TamanhoPagina).ToListAsync();
        return (itens, total);
    }
}
```

**Convenções:**
- Interface no Domain (DIP); implementação no Infrastructure.
- Consultas de leitura com `AsNoTracking()`.
- Consultar pela coluna bruta do VO (`p.SkuValor`), nunca `p.Sku.Valor`.
- Persistência (`SaveChanges`) explícita nos métodos de escrita.

---

### Padrão I4 — Mapping com Fluent API

**Quando usar:** configuração de mapeamento entidade→tabela.

**Código:**

```csharp
public class ProdutoMapping : IEntityTypeConfiguration<Produto>
{
    public void Configure(EntityTypeBuilder<Produto> builder)
    {
        builder.ToTable("Produtos");
        builder.HasKey(p => p.Id);

        builder.Property(p => p.Nome).HasMaxLength(200).IsRequired();
        builder.Property(p => p.SkuValor).HasColumnName("Sku").HasMaxLength(20).IsRequired();
        builder.Property(p => p.PrecoValor).HasColumnName("Preco").HasColumnType("decimal(18,2)").IsRequired();
        builder.Property(p => p.Status).HasConversion<string>().HasMaxLength(10).IsRequired();

        builder.HasOne<Categoria>().WithMany().HasForeignKey(p => p.CategoriaId).OnDelete(DeleteBehavior.Restrict);

        builder.HasIndex(p => p.SkuValor).IsUnique().HasDatabaseName("IX_Produtos_Sku");

        builder.Ignore(p => p.Sku);
        builder.Ignore(p => p.Notificacoes);
        builder.Ignore(p => p.EstaValido);

        builder.Property<DateTime>("DataCriacao");
        builder.Property<DateTime>("DataAtualizacao");
    }
}
```

**Convenções:**
- `IEntityTypeConfiguration<T>` por entidade; aplicar via `ApplyConfigurationsFromAssembly`.
- Fluent API (não Data Annotations nas entidades).
- Enums como string; shadow properties para auditoria.
- `Ignore()` para VOs computados e membros de notificação.

---

### Padrão I5 — Serviço de arquivo (CSV/Excel)

**Quando usar:** exportação/importação de planilhas.

**Código:**

```csharp
public interface IArquivoService
{
    Task<byte[]> ExportarProdutos(List<Produto> produtos, string formato, IReadOnlyDictionary<Guid, string> categorias);
    Task<List<LinhaImportacao>> ImportarProdutos(Stream arquivo, string formato);
    Task<byte[]> GerarTemplate(string formato);
}
```

**Convenções:**
- Interface no Domain; implementação com `CsvHelper` (CSV) e `ClosedXML` (XLSX).
- **Exportação e importação usam o mesmo formato de colunas** (ex.: `categoria` por **nome**).
- Importação valida linha a linha e devolve erros por linha, sem abortar o lote.

---

### Padrão I6 — Dependency Injection

**Quando usar:** composição da camada de infraestrutura.

**Código:**

```csharp
public static class DependencyInjection
{
    public static IServiceCollection AddInfrastructure(this IServiceCollection services, string connectionString)
    {
        services.AddDbContext<AppDbContext>(options =>
            options.UseNpgsql(connectionString, npgsql => npgsql.EnableRetryOnFailure(3)));

        services.AddScoped<IProdutoRepository, ProdutoRepository>();
        services.AddScoped<ICategoriaRepository, CategoriaRepository>();
        services.AddScoped<IArquivoService, ArquivoService>();
        return services;
    }
}
```

**Convenções:**
- `AddDbContext` aparece **exatamente uma vez** no codebase.
- Repositórios/serviços como `Scoped`.
- Connection string em `appsettings.json` (`ConnectionStrings:DefaultConnection`).



