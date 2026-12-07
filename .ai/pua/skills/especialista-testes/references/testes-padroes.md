---
id: testes-padroes
tipo: referencia
status: ATIVO
req: null
tags:
  - tipo/referencia
  - status/ativo
---

> Exemplos de implementacao dos padroes de [[pua/skills/especialista-testes/SKILL|especialista-testes]].
> O documento normativo (IDs, responsabilidade, autoridade) e o `SKILL.md`.

# Padroes de Implementacao - especialista-testes

# Padrões de Implementação (SKILL-DECISION-021)

> Padrões derivados de implementações reais (extraídos de demandas concluídas). Adapte ao contexto.
> Stack: xUnit + FluentAssertions + WebApplicationFactory + TestContainers.

### Padrão T1 — Smoke test com WebApplicationFactory

**Quando usar:** toda API .NET, antes de declarar conclusão.

**Código:**

```csharp
public class SmokeTests : IClassFixture<WebApplicationFactory<Program>>
{
    private readonly HttpClient _client;

    public SmokeTests(WebApplicationFactory<Program> factory)
        => _client = factory.CreateClient();

    [Fact]
    public async Task OpenApi_DeveRetornar200()
    {
        var response = await _client.GetAsync("/openapi/v1.json");

        response.StatusCode.Should().Be(HttpStatusCode.OK);
        var content = await response.Content.ReadAsStringAsync();
        content.Should().Contain("paths");
    }
}
```

**Convenções:**
- `WebApplicationFactory<Program>` requer `public partial class Program { }` no `Program.cs`.
- Valida startup + `/openapi/v1.json` → 200.
- Falha aqui **impede** conclusão (PROTOCOL-DECISION-001).

**Anti-padrão:** declarar conclusão apenas com teste unitário, sem subir a aplicação.

---

### Padrão T2 — Testes unitários de domínio

**Quando usar:** entidades, Value Objects e regras de negócio.

**Código:**

```csharp
public class ProdutoTests
{
    [Fact]
    public void CriarProduto_ComDadosValidos_DeveEstarValido()
    {
        var produto = new Produto("Arroz Integral", new Sku("ARZ001"), null,
            Guid.NewGuid(), new Preco(25.90m), 100, 20, null, StatusProduto.Ativo);

        produto.EstaValido.Should().BeTrue();
    }

    [Fact]
    public void CriarProduto_ComPrecoZero_DeveNotificar()
    {
        var produto = new Produto("Arroz Integral", new Sku("ARZ001"), null,
            Guid.NewGuid(), new Preco(0), 100, 20, null, StatusProduto.Ativo);

        produto.EstaValido.Should().BeFalse();
        produto.Notificacoes.Should().Contain(n => n.Campo == "preco");
    }

    [Fact]
    public void CalcularNivelEstoque_Esgotado()
    {
        var produto = new Produto("Arroz", new Sku("ARZ001"), null,
            Guid.NewGuid(), new Preco(10m), 0, 10, null, StatusProduto.Ativo);

        produto.CalcularNivelEstoque().Should().Be(NivelEstoque.Esgotado);
    }
}
```

**Convenções:**
- Nomear `Metodo_Cenario_Resultado`.
- Cobrir casos positivos, negativos e de borda.
- Verificar as `Notificacoes` (não exceções) para regras de negócio.

---

### Padrão T3 — Testes unitários de handler

**Quando usar:** casos de uso (Commands/Queries).

**Código:**

```csharp
public class CriarProdutoHandlerTests
{
    [Fact]
    public async Task Handle_SkuDuplicado_DeveRetornarFalha()
    {
        var produtoRepo = new Mock<IProdutoRepository>();
        var categoriaRepo = new Mock<ICategoriaRepository>();
        categoriaRepo.Setup(r => r.ObterPorId(It.IsAny<Guid>())).ReturnsAsync(new Categoria("Hortifrúti"));
        produtoRepo.Setup(r => r.ObterPorSku("ARZ001")).ReturnsAsync(ProdutoFake());

        var handler = new CriarProdutoHandler(produtoRepo.Object, categoriaRepo.Object);
        var resultado = await handler.Handle(ComandoValido(), default);

        resultado.Sucesso.Should().BeFalse();
        resultado.Erros.Should().Contain(e => e.Codigo == "SKU_DUPLICADO");
    }
}
```

**Convenções:**
- Mockar repositórios/serviços (Moq ou NSubstitute).
- Testar fluxo de sucesso e fluxos de erro (não encontrado, duplicado, inválido).
- Verificar o `Result<T>` retornado.

---

### Padrão T4 — Testes de integração com TestContainers

**Quando usar:** persistência real (repository, migrations, queries).

**Código:**

```csharp
public class DatabaseFixture : IAsyncLifetime
{
    private readonly PostgreSqlContainer _db = new PostgreSqlBuilder().Build();

    public AppDbContext CriarContexto()
    {
        var options = new DbContextOptionsBuilder<AppDbContext>()
            .UseNpgsql(_db.GetConnectionString()).Options;
        var ctx = new AppDbContext(options);
        ctx.Database.Migrate();
        return ctx;
    }

    public Task InitializeAsync() => _db.StartAsync();
    public Task DisposeAsync() => _db.DisposeAsync().AsTask();
}

public class ProdutoRepositoryTests(DatabaseFixture fixture) : IClassFixture<DatabaseFixture>
{
    [Fact]
    public async Task Adicionar_E_ObterPorSku()
    {
        await using var ctx = fixture.CriarContexto();
        var repo = new ProdutoRepository(ctx);
        var produto = ProdutoFake();

        await repo.Adicionar(produto);
        var encontrado = await repo.ObterPorSku("ARZ001");

        encontrado!.Id.Should().Be(produto.Id);
    }
}
```

**Convenções:**
- TestContainers para PostgreSQL real; migrations aplicadas no fixture.
- Isolar dados entre testes (transação/limpeza).
- Exige Docker no ambiente.

---

### Padrão T5 — Teste de integração de fluxo CRUD (ponta a ponta)

**Quando usar:** validar endpoint → handler → persistência de ponta a ponta.

**Código:**

```csharp
public class ProdutosEndpointsTests(WebApplicationFactory<Program> factory)
    : IClassFixture<WebApplicationFactory<Program>>
{
    [Fact]
    public async Task Criar_Obter_Atualizar_Remover()
    {
        var client = factory.CreateClient();

        var criar = await client.PostAsJsonAsync("/api/produtos", new
        {
            nome = "Arroz Integral", sku = "ARZ001", categoriaId = Guid.NewGuid(),
            preco = 25.90m, estoque = 100, estoqueMinimo = 10, status = "Ativo"
        });
        criar.StatusCode.Should().Be(HttpStatusCode.Created);

        var produto = await criar.Content.ReadFromJsonAsync<ProdutoResponse>();
        var obter = await client.GetAsync($"/api/produtos/{produto!.Id}");
        obter.StatusCode.Should().Be(HttpStatusCode.OK);
    }
}
```

**Convenções:**
- Um teste de fluxo completo por agregado (criar → obter → atualizar → remover).
- Verificar status codes (201/200/204/400/404).
- Configure a `WebApplicationFactory` para usar o banco de teste (TestContainers) via `WebApplicationFactory<Program>.WithWebHostBuilder`.

**Anti-padrão:** validação manual pelo usuário no lugar de teste automatizado.



