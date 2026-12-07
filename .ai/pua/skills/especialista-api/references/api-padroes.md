---
id: api-padroes
tipo: referencia
status: ATIVO
req: null
tags:
  - tipo/referencia
  - status/ativo
---

> Exemplos de implementacao dos padroes de [[pua/skills/especialista-api/SKILL|especialista-api]].
> O documento normativo (IDs, responsabilidade, autoridade) e o `SKILL.md`.

# Padroes de Implementacao - especialista-api

# Padrões de Implementação (SKILL-DECISION-017)

> Padrões derivados de implementações reais (extraídos de demandas concluídas). Adapte ao contexto.
> São ponto de partida — adapte ao contexto da demanda.

## Parte A — Padrões focados

### Padrão A1 — OpenAPI .NET 10 com transformers

**Quando usar:** toda API .NET 10 com documentação OpenAPI.

**Fluxo:**
1. `AddOpenApi()` registrando o document transformer e o operation transformer.
2. `MapOpenApi()` expõe `/openapi/v1.json`.
3. `UseSwaggerUI()` consome o documento.

**Código (`Program.cs`):**

```csharp
builder.Services.AddOpenApi(options =>
{
    options.AddDocumentTransformer<OpenApiDocumentTransformer>();
    options.AddOperationTransformer<OpenApiOperationTransformer>();
});

app.MapOpenApi();
app.UseSwaggerUI(options =>
{
    options.SwaggerEndpoint("/openapi/v1.json", "API v1");
    options.RoutePrefix = "swagger";
});
```

**Convenções:**
- `WithOpenApi` **não** é usado (obsoleto no .NET 10).
- Tipos OpenAPI ficam no namespace `Microsoft.OpenApi` (2.x), **não** em `Microsoft.OpenApi.Models`.

**Anti-padrão:** usar `WithOpenApi()` (emite `ASPDEPR002` e pode não surtir efeito).

```csharp
// ❌ NÃO FAÇA
grupo.MapGet("/", Handler).WithOpenApi(o => { o.Summary = "..."; return o; });
```

---

### Padrão A2 — Exemplos nomeados múltiplos

**Quando usar:** endpoints com variações relevantes (sucesso, erro, conflito).

**Código (`OpenApiOperationTransformer.cs`):**

```csharp
case "CriarProduto":
    operation.SetJsonRequestBodyExample("completo", "Todos os campos", Exemplos.CriarCompleto());
    operation.SetJsonRequestBodyExample("minimo", "Apenas obrigatórios", Exemplos.CriarMinimo());
    operation.SetJsonExample("201", "sucesso", "Produto criado", Exemplos.ProdutoResponse());
    operation.SetJsonExample("400", "erroValidacao", "Dados inválidos", Exemplos.ValidacaoErro());
    operation.SetJsonExample("409", "conflito", "SKU duplicado", Exemplos.ConflitoSku());
    break;
```

**Convenções:**
- Nomear exemplos (`completo`, `minimo`, `sucesso`, `erroValidacao`, `conflito`) → o Swagger exibe seletor de cenários.
- Manter dados de exemplo em um único arquivo (`OpenApiExamples.cs`).

**Anti-padrão:** exemplo único fixo.

```csharp
// ❌ NÃO FAÇA — não mostra variações
content.Example = new { nome = "Exemplo" };
```

---

### Padrão A3 — `Produces<T>` para schemas de response

**Quando usar:** todo endpoint que retorna JSON. Handlers que retornam `IResult` não inferem o schema.

**Código:**

```csharp
grupo.MapGet("/{id:guid}", ObterProdutoPorId)
    .WithName("ObterProdutoPorId")
    .WithSummary("Obtém produto por ID")
    .WithDescription("Retorna um produto pelo identificador único.")
    .Produces<ProdutoResponse>()
    .Produces<List<Notificacao>>(StatusCodes.Status404NotFound);
```

**Convenções:**
- Declarar também os status de erro com o tipo de erro do projeto.
- **Sem `200` espúrio em POST:** declarar `Produces<T>(StatusCodes.Status201Created)`.

**Anti-padrão:** omitir `Produces<T>`.

```csharp
// ❌ NÃO FAÇA — response sem schema no OpenAPI
grupo.MapGet("/{id:guid}", ObterProdutoPorId).WithName("ObterProdutoPorId");
```

---

### Padrão A4 — Acesso null-safe a responses

**Quando usar:** ao manipular `Responses`, `Content` ou `Examples` em transformers.

**Código:**

```csharp
public static void SetJsonExample(this OpenApiOperation op, string status, string name, string summary, JsonNode value)
{
    if (op.Responses is null) return;

    if (!op.Responses.TryGetValue(status, out var response))
    {
        response = new OpenApiResponse
        {
            Description = summary,
            Content = new Dictionary<string, OpenApiMediaType>()
        };
        op.Responses[status] = response;
    }

    if (response.Content is null) return;
    if (!response.Content.TryGetValue("application/json", out var content))
    {
        content = new OpenApiMediaType();
        response.Content["application/json"] = content;
    }

    content.Example = null;
    content.Examples ??= new Dictionary<string, IOpenApiExample>();
    content.Examples[name] = new OpenApiExample { Summary = summary, Value = value };
}
```

**Convenções:**
- `Responses`, `Content` e `Examples` podem ser nulos — sempre `TryGetValue`/`??=`.
- `IOpenApiResponse.Content` é **somente leitura** — respostas novas devem nascer com `Content` inicializado.

**Anti-padrão:** acesso direto.

```csharp
// ❌ NÃO FAÇA — NullReferenceException
op.Responses["200"].Content["application/json"].Example = valor;
```

---

### Padrão A5 — Contrato de erro com notificações

**Quando usar:** projeto que adota Domain Notification em vez de ProblemDetails.

**Código:**

```csharp
// Domínio
public record Notificacao(string Codigo, string Mensagem, string? Campo);

// Handler
if (!produto.EstaValido)
    return Result<ProdutoResponse>.Falha(produto.Notificacoes.ToList());

// Endpoint
var result = await sender.Send(command);
if (!result.Sucesso)
    return Results.BadRequest(result.Erros); // Notificacao[]
```

**Convenções:**
- Escolher **um** formato de erro por API (notificações **ou** ProblemDetails) e registrar no contrato canônico.
- Códigos de erro estáveis (`SKU_DUPLICADO`, `PRODUTO_NAO_ENCONTRADO`) para rastreabilidade.

**Anti-padrão:** misturar os dois formatos na mesma API.

```csharp
// ❌ NÃO FAÇA
return Results.Problem(detail: "Erro", statusCode: 400);        // ProblemDetails
return Results.BadRequest(new[] { new Notificacao(...) });      // notificações
```

---

### Padrão A6 — CORS configurável

**Quando usar:** quando um frontend de outra origem consome a API.

**Fluxo:**
1. Registrar política lendo as origens da configuração (`Cors:AllowedOrigins`).
2. Aplicar `UseCors()` **antes** do mapeamento dos endpoints.

**Código (`Program.cs`):**

```csharp
var allowedOrigins = builder.Configuration.GetSection("Cors:AllowedOrigins").Get<string[]>() ?? [];
builder.Services.AddCors(options =>
{
    options.AddPolicy("Frontend", policy =>
    {
        if (allowedOrigins.Length > 0)
            policy.WithOrigins(allowedOrigins).AllowAnyHeader().AllowAnyMethod();
    });
});

// ...
app.UseCors("Frontend"); // antes de MapXEndpoints()
```

**Configuração (`appsettings.json` / `appsettings.Development.json`):**

```json
"Cors": {
  "AllowedOrigins": [ "http://localhost:3000", "http://localhost:5173" ]
}
```

**Convenções:**
- Origens **configuráveis** (nunca hardcoded); default vazio = nega tudo (fail-closed).
- `UseCors` antes do mapeamento dos endpoints.
- Com credenciais, **não** usar `AllowAnyOrigin` — usar `WithOrigins` + `AllowCredentials`.
- Origem não autorizada não recebe `Access-Control-Allow-Origin`.

**Evidência:** origem permitida recebe `Access-Control-Allow-Origin`; origem não permitida é negada.

---

## Parte B — Padrões ponta a ponta

### Padrão B1 — Endpoint GET (listagem com filtros e paginação)

**Fluxo:** Query (record) → Handler → Repository (`AsNoTracking`) → Endpoint → `Produces<T>` → exemplos.

**Arquivos:** `Application/<Agregado>/Queries/ListarXQuery.cs`, `Infrastructure/.../XRepository.cs`, `API/Endpoints/XEndpoints.cs`.

**Código:**

```csharp
// Query
public record ListarProdutosQuery(
    Guid? CategoriaId, string? NivelEstoque, string? Status,
    string? Busca, int Pagina = 1, int TamanhoPagina = 20)
    : IRequest<Result<PaginacaoResponse<ProdutoResponse>>>;

// Endpoint
grupo.MapGet("/", ListarProdutos)
    .WithName("ListarProdutos")
    .WithSummary("Lista produtos com filtros e paginação")
    .Produces<PaginacaoResponse<ProdutoResponse>>()
    .Produces<List<Notificacao>>(StatusCodes.Status400BadRequest);

private static async Task<IResult> ListarProdutos(
    ISender sender, Guid? categoriaId, string? nivelEstoque,
    string? status, string? busca, int pagina = 1, int tamanhoPagina = 20)
{
    var result = await sender.Send(new ListarProdutosQuery(categoriaId, nivelEstoque, status, busca, pagina, tamanhoPagina));
    return result.Sucesso ? Results.Ok(result.Dados) : Results.BadRequest(result.Erros);
}
```

**Convenções:**
- Query parameters em `camelCase`; defaults (`pagina = 1`, `tamanhoPagina = 20`).
- Paginação com `PaginacaoResponse<T> { Itens, Total, Pagina, TotalPaginas }`.
- `AsNoTracking()` em leitura; `Skip/Take` no repository.

---

### Padrão B2 — Endpoint POST (criação com validação)

**Fluxo:** Command → Validator (FluentValidation) → Handler → Repository → Endpoint → `Produces<T>(201)` → exemplos.

**Arquivos:** `Commands/CriarXCommand.cs`, `Commands/CriarXValidator.cs`, `Commands/CriarXHandler.cs`, `API/Endpoints/XEndpoints.cs`.

**Código:**

```csharp
grupo.MapPost("/", CriarProduto)
    .WithName("CriarProduto")
    .WithSummary("Cria novo produto")
    .Produces<ProdutoResponse>(StatusCodes.Status201Created)
    .Produces<List<Notificacao>>(StatusCodes.Status400BadRequest)
    .Produces<List<Notificacao>>(StatusCodes.Status409Conflict);

private static async Task<IResult> CriarProduto(ISender sender, CriarProdutoCommand command)
{
    var result = await sender.Send(command);
    if (result.Sucesso)
        return Results.Created($"/api/produtos/{result.Dados!.Id}", result.Dados);
    if (result.Erros.Any(e => e.Codigo.Contains("DUPLICADO")))
        return Results.Conflict(result.Erros);
    return Results.BadRequest(result.Erros);
}
```

**Convenções:**
- `201 Created` com header `Location`; **sem** `200` espúrio.
- Conflito de unicidade → `409`; demais validações → `400`.

---

### Padrão B3 — Endpoint PUT (atualização)

**Fluxo:** Command (com `Id`) → Handler (obter, validar unicidade, atualizar) → Endpoint → `Produces<T>`.

**Código:**

```csharp
private static async Task<IResult> AtualizarProduto(ISender sender, Guid id, AtualizarProdutoCommand command)
{
    if (id != command.Id)
        return Results.BadRequest(new[] { new Notificacao("ID_INCOMPATIVEL", "ID da rota não corresponde ao ID do corpo.", "id") });

    var result = await sender.Send(command);
    if (result.Sucesso) return Results.Ok(result.Dados);
    if (result.Erros.Any(e => e.Codigo.Contains("NAO_ENCONTRADO")))
        return Results.NotFound(result.Erros);
    return Results.BadRequest(result.Erros);
}
```

**Convenções:**
- Validar que o `id` da rota coincide com o do corpo (`ID_INCOMPATIVEL`).
- Verificar unicidade **excluindo** o próprio registro.

---

### Padrão B4 — Endpoint PATCH (ação parcial)

**Fluxo:** Command simples (`Id`) → Handler (obter, aplicar ação de domínio) → `Produces<T>`.

**Código:**

```csharp
grupo.MapPatch("/{id:guid}/ativar", AtivarProduto)
    .WithName("AtivarProduto")
    .WithSummary("Ativa um produto")
    .Produces<ProdutoResponse>()
    .Produces<List<Notificacao>>(StatusCodes.Status404NotFound);

private static async Task<IResult> AtivarProduto(ISender sender, Guid id)
{
    var result = await sender.Send(new AtivarProdutoCommand(id));
    if (result.Sucesso) return Results.Ok(result.Dados);
    return Results.NotFound(result.Erros);
}
```

**Convenções:**
- Ação expressa na rota (`/ativar`, `/desativar`); sem corpo.
- Retornar a entidade atualizada.

---

### Padrão B5 — Endpoint DELETE (exclusão com reassociação)

**Fluxo:** Command (`Id`, `NovaReferenciaId?`) → Handler (verificar vínculos, exige reassociação) → `Produces<MensagemResponse>`.

**Código:**

```csharp
grupo.MapDelete("/{id:guid}", ExcluirCategoria)
    .WithName("ExcluirCategoria")
    .WithSummary("Exclui categoria com reassociação opcional")
    .Produces<MensagemResponse>()
    .Produces<List<Notificacao>>(StatusCodes.Status400BadRequest)
    .Produces<List<Notificacao>>(StatusCodes.Status404NotFound);

private static async Task<IResult> ExcluirCategoria(ISender sender, Guid id, Guid? novaCategoriaId)
{
    var result = await sender.Send(new ExcluirCategoriaCommand(id, novaCategoriaId));
    if (result.Sucesso) return Results.Ok(new MensagemResponse("Categoria excluída com sucesso."));
    return Results.BadRequest(result.Erros);
}
```

**Convenções:**
- Comportamento de exclusão com vínculos é decidido no **intake** (bloquear / anular / reassociar).
- Parâmetros opcionais via query string; resposta de sucesso padronizada (`MensagemResponse`).

---

### Padrão B6 — Operações em lote

**Fluxo:** `LoteRequest` → Command → Handler (iterar, acumular sucessos/erros) → `Produces<LoteResponse>`.

**Código:**

```csharp
// DTO envelope — nunca List<Guid> cru
public record LoteRequest(List<Guid> Ids);
public record LoteResponse(List<Guid> IdsAtualizados, List<LoteErro> Erros);
public record LoteErro(Guid Id, string Mensagem);

private static async Task<IResult> AtivarLote(ISender sender, LoteRequest request)
{
    var result = await sender.Send(new AtivarProdutosLoteCommand(request.Ids));
    return Results.Ok(result.Dados);
}
```

**Convenções:**
- Corpo sempre DTO/envelope (ver anti-padrão abaixo).
- Relatório parcial: itens atualizados + erros por item.

**Anti-padrão:** `List<Guid>` cru como corpo (binding ambíguo; schema `array` divergindo dos exemplos).

```csharp
// ❌ NÃO FAÇA
private static async Task<IResult> AtivarLote(ISender sender, List<Guid> ids)
```

---

### Padrão B7 — Exportação de arquivo

**Fluxo:** Query → Handler (carregar dados + mapas auxiliares) → `IArquivoService` → Endpoint → `Produces<byte[]>` com content types.

**Código:**

```csharp
grupo.MapGet("/exportar", ExportarProdutos)
    .WithName("ExportarProdutos")
    .Produces<byte[]>(StatusCodes.Status200OK,
        "text/csv",
        "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet");

private static async Task<IResult> ExportarProdutos(
    ISender sender, string formato, Guid? categoriaId, string? nivelEstoque, string? status, string? busca)
{
    var result = await sender.Send(new ExportarProdutosQuery(formato, categoriaId, nivelEstoque, status, busca));
    if (!result.Sucesso) return Results.BadRequest(result.Erros);
    return Results.File(result.Dados!.Conteudo, result.Dados.ContentType, result.Dados.NomeArquivo);
}
```

**Convenções:**
- `formato` (`csv|xlsx`) via query string.
- Dados auxiliares (ex.: nomes de categoria) carregados no handler e passados ao serviço.
- `Produces<byte[]>` com os dois content types.

---

### Padrão B8 — Importação de arquivo

**Fluxo:** Command (`Stream`, `Formato`) → Handler (ler, validar linha a linha, persistir) → `Produces<ImportacaoResponse>`.

**Código:**

```csharp
grupo.MapPost("/importar", ImportarProdutos)
    .WithName("ImportarProdutos")
    .Produces<ImportacaoResponse>()
    .Produces<List<Notificacao>>(StatusCodes.Status400BadRequest);

private static async Task<IResult> ImportarProdutos(ISender sender, IFormFile arquivo)
{
    if (arquivo is null || arquivo.Length == 0)
        return Results.BadRequest(new[] { new Notificacao("ARQUIVO_VAZIO", "Arquivo é obrigatório.", "arquivo") });

    var formato = Path.GetExtension(arquivo.FileName).TrimStart('.').ToLowerInvariant();
    if (formato is not ("csv" or "xlsx"))
        return Results.BadRequest(new[] { new Notificacao("FORMATO_INVALIDO", "Formato deve ser CSV ou XLSX.", "arquivo") });

    using var stream = arquivo.OpenReadStream();
    var result = await sender.Send(new ImportarProdutosCommand(stream, formato));
    return Results.Ok(result.Dados);
}
```

**Convenções:**
- `multipart/form-data` com `IFormFile`.
- Validação **linha a linha**, sem interromper o lote; retornar `ImportacaoResponse { TotalProcessados, TotalErros, Erros[] }`.
- Exportar e importar devem usar o **mesmo formato de colunas** (ex.: categoria por **nome**).




