---
id: cqrs-padroes
tipo: referencia
status: ATIVO
req: null
tags:
  - tipo/referencia
  - status/ativo
---

> Exemplos de implementacao dos padroes de [[pua/skills/especialista-cqrs/SKILL|especialista-cqrs]].
> O documento normativo (IDs, responsabilidade, autoridade) e o `SKILL.md`.

# Padroes de Implementacao - especialista-cqrs

# Padrões de Implementação (SKILL-DECISION-019)

> Padrões derivados de implementações reais (extraídos de demandas concluídas). Adapte ao contexto.

### Padrão C1 — DTO envelope para operações em lote

**Quando usar:** Command/Query que recebe uma coleção de identificadores.

**Diretriz:** a entrada é um DTO nomeado, nunca uma coleção crua.

**Código:**

```csharp
// Contrato de entrada (borda HTTP)
public record LoteRequest(List<Guid> Ids);

// Command de aplicação
public record AtivarProdutosLoteCommand(List<Guid> Ids) : IRequest<Result<LoteResponse>>;

// Resultado com relatório parcial
public record LoteResponse(List<Guid> IdsAtualizados, List<LoteErro> Erros);
public record LoteErro(Guid Id, string Mensagem);
```

**Convenções:**
- `LoteRequest { ids }` na borda; `AtivarProdutosLoteCommand(Ids)` na aplicação.
- Retornar `LoteResponse` com sucessos e erros por item (não falhar o lote inteiro).

**Anti-padrão:** receber `List<Guid>` diretamente (binding ambíguo; gera schema `array` divergente dos exemplos).

---

### Padrão C2 — Command + Handler do zero

**Quando usar:** novo caso de uso de escrita.

**Fluxo:**
1. Definir o `Command` (record) com os dados de entrada.
2. Definir o `Validator` (FluentValidation).
3. Implementar o `Handler` com dependências injetadas.
4. Registrar no MediatR (`DependencyInjection`).
5. Retornar `Result<T>`.

**Código:**

```csharp
public record CriarProdutoCommand(
    string Nome, string Sku, string? CodigoBarras, Guid CategoriaId,
    decimal Preco, int Estoque, int EstoqueMinimo, string? FotoUrl, string Status)
    : IRequest<Result<ProdutoResponse>>;

public class CriarProdutoHandler(IProdutoRepository produtoRepository, ICategoriaRepository categoriaRepository)
    : IRequestHandler<CriarProdutoCommand, Result<ProdutoResponse>>
{
    public async Task<Result<ProdutoResponse>> Handle(CriarProdutoCommand request, CancellationToken ct)
    {
        var erros = new List<Notificacao>();

        var categoria = await categoriaRepository.ObterPorId(request.CategoriaId);
        if (categoria is null)
            erros.Add(new Notificacao("CATEGORIA_NAO_ENCONTRADA", "Categoria informada não existe.", "categoriaId"));

        if (await produtoRepository.ObterPorSku(request.Sku) is not null)
            erros.Add(new Notificacao("SKU_DUPLICADO", "SKU já está em uso por outro produto.", "sku"));

        if (erros.Count > 0)
            return Result<ProdutoResponse>.Falha(erros);

        var produto = new Produto(request.Nome, new Sku(request.Sku), ..., new Preco(request.Preco), ..., status);
        if (!produto.EstaValido)
            return Result<ProdutoResponse>.Falha(produto.Notificacoes.ToList());

        await produtoRepository.Adicionar(produto);
        return Result<ProdutoResponse>.Ok(Mapear(produto));
    }
}
```

**Convenções:**
- Command como `record` imutável.
- Handler com responsabilidade única (um caso de uso).
- **Nunca** chamar outro handler; usar repositórios/serviços.
- Erros acumulados em `Result<T>.Falha(...)`.

---

### Padrão C3 — Query + Handler do zero

**Quando usar:** novo caso de uso de leitura.

**Código:**

```csharp
public record ListarProdutosQuery(
    Guid? CategoriaId, string? NivelEstoque, string? Status,
    string? Busca, int Pagina = 1, int TamanhoPagina = 20)
    : IRequest<Result<PaginacaoResponse<ProdutoResponse>>>;

public class ListarProdutosHandler(IProdutoRepository produtoRepository)
    : IRequestHandler<ListarProdutosQuery, Result<PaginacaoResponse<ProdutoResponse>>>
{
    public async Task<Result<PaginacaoResponse<ProdutoResponse>>> Handle(ListarProdutosQuery request, CancellationToken ct)
    {
        var filtros = new ProdutoListarFiltros
        {
            CategoriaId = request.CategoriaId,
            Status = request.Status switch { "ativo" => StatusProduto.Ativo, "inativo" => StatusProduto.Inativo, _ => null },
            NivelEstoque = request.NivelEstoque?.ToLowerInvariant() switch
            {
                "disponivel" => NivelEstoque.Disponivel,
                "baixo" => NivelEstoque.Baixo,
                "esgotado" => NivelEstoque.Esgotado,
                _ => null
            },
            Pagina = Math.Max(1, request.Pagina),
            TamanhoPagina = Math.Clamp(request.TamanhoPagina, 1, 100)
        };

        var (itens, total) = await produtoRepository.Listar(filtros);
        var totalPaginas = (int)Math.Ceiling((double)total / filtros.TamanhoPagina);
        var response = itens.Select(Mapear).ToList();

        return Result<PaginacaoResponse<ProdutoResponse>>.Ok(
            new PaginacaoResponse<ProdutoResponse>(response, total, filtros.Pagina, totalPaginas));
    }
}
```

**Convenções:**
- Query **não** altera estado.
- Normalizar/limitar parâmetros (`Math.Clamp`, `Math.Max`).
- Retornar DTO de leitura, nunca a entidade.

---

### Padrão C4 — Validação com FluentValidation

**Quando usar:** validação de formato/presença na camada de aplicação.

**Código:**

```csharp
public class CriarProdutoValidator : AbstractValidator<CriarProdutoCommand>
{
    public CriarProdutoValidator()
    {
        RuleFor(x => x.Nome).NotEmpty().MinimumLength(3);
        RuleFor(x => x.Sku).NotEmpty().Length(4, 20);
        RuleFor(x => x.CategoriaId).NotEmpty();
        RuleFor(x => x.Preco).GreaterThan(0);
        RuleFor(x => x.Estoque).GreaterThanOrEqualTo(0);
        RuleFor(x => x.Status).Must(s => s is "Ativo" or "Inativo");
    }
}
```

**Convenções:**
- Um validator por Command.
- Registrar validators no assembly (`AddValidatorsFromAssembly`).

---

### Padrão C5 — Pipeline de validação em duas camadas

**Quando usar:** separar validação de aplicação (formato) da validação de domínio (regra).

**Fluxo:** `ValidationBehavior` (MediatR) → FluentValidation → Handler → Domain Notification.

**Código:**

```csharp
public class ValidationBehavior<TRequest, TResponse>(IEnumerable<IValidator<TRequest>> validators)
    : IPipelineBehavior<TRequest, TResponse>
    where TRequest : IRequest<TResponse>
{
    public async Task<TResponse> Handle(TRequest request, RequestHandlerDelegate<TResponse> next, CancellationToken ct)
    {
        if (!validators.Any()) return await next(ct);

        var context = new ValidationContext<TRequest>(request);
        var results = await Task.WhenAll(validators.Select(v => v.ValidateAsync(context, ct)));
        var failures = results.SelectMany(r => r.Errors).Where(f => f is not null).ToList();

        if (failures.Count == 0) return await next(ct);

        if (typeof(TResponse).IsGenericType && typeof(TResponse).GetGenericTypeDefinition() == typeof(Result<>))
        {
            var erros = failures.Select(f => new Notificacao(f.ErrorCode, f.ErrorMessage, f.PropertyName)).ToList();
            var resultType = typeof(Result<>).MakeGenericType(typeof(TResponse).GetGenericArguments()[0]);
            return (TResponse)Activator.CreateInstance(resultType, [erros])!;
        }

        return await next(ct);
    }
}
```

**Convenções:**
- **Camada 1 (aplicação):** presença, formato, faixa — FluentValidation.
- **Camada 2 (domínio):** regras de negócio e invariantes — Domain Notification.
- Erros das duas camadas fluem no mesmo `Result<T>` (mesmo contrato de erro HTTP).



