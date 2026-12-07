---
id: ddd-padroes
tipo: referencia
status: ATIVO
req: null
tags:
  - tipo/referencia
  - status/ativo
---

> Exemplos de implementacao dos padroes de [[pua/skills/especialista-ddd/SKILL|especialista-ddd]].
> O documento normativo (IDs, responsabilidade, autoridade) e o `SKILL.md`.

# Padroes de Implementacao - especialista-ddd

# Padrões de Implementação (SKILL-DECISION-018)

> Padrões derivados de implementações reais (extraídos de demandas concluídas). Adapte ao contexto.

### Padrão D1 — VO imutável puro vs VO com validação

**Quando usar:** decidir se o Value Object deve acumular notificações ou falhar por exceção.

**Diretriz:**
- **VO com validação acumulada** (herda `Notificavel`) → quando várias violações podem coexistir e devem ser reportadas juntas ao cliente.
- **VO imutável puro** (lança exceção) → quando a violação é exceção de programação, não regra de negócio.

**Código — VO com validação acumulada:**

```csharp
public class Sku : Notificavel
{
    public string Valor { get; }

    public Sku(string valor)
    {
        Valor = valor;
        Validar();
    }

    private void Validar()
    {
        if (string.IsNullOrWhiteSpace(Valor))
            AdicionarNotificacao("SKU_VAZIO", "SKU não pode ser vazio.", "sku");
        else if (Valor.Length is < 4 or > 20)
            AdicionarNotificacao("SKU_TAMANHO_INVALIDO", "SKU deve ter entre 4 e 20 caracteres.", "sku");
    }
}
```

**Convenções:**
- Notificação sempre com `codigo`, `mensagem` e `campo`.
- Construtor **não lança** para violações de negócio.

**Ponto de atenção (persistência):** VOs com estado de validação **não** são mapeados diretamente no ORM — ver `especialista-infraestrutura` (coluna bruta + VO computado).

---

### Padrão D2 — Entidade com Value Objects do zero

**Quando usar:** nova entidade com atributos que possuem regras próprias.

**Fluxo:**
1. Identificar atributos que são Value Objects (formato/invariante próprio).
2. Criar os VOs com validação no construtor.
3. Criar a entidade herdando `Notificavel`.
4. Construir via construtor recebendo VOs; validar combinado.
5. Implementar métodos de domínio que alteram estado.

**Código:**

```csharp
public class Produto : Notificavel
{
    public Guid Id { get; private set; }
    public string Nome { get; private set; }
    public string SkuValor { get; private set; }
    public decimal PrecoValor { get; private set; }
    public StatusProduto Status { get; private set; }

    public Sku Sku => new(SkuValor);
    public Preco Preco => new(PrecoValor);

    public Produto(string nome, Sku sku, ..., Preco preco, ..., StatusProduto status)
    {
        Id = Guid.CreateVersion7();
        Nome = nome;
        SkuValor = sku.Valor;
        PrecoValor = preco.Valor;
        Status = status;
        ValidarCombinado();
    }

    private void ValidarCombinado()
    {
        if (string.IsNullOrWhiteSpace(Nome) || Nome.Length < 3)
            AdicionarNotificacao("PRODUTO_NOME_INVALIDO", "Nome do produto deve ter no mínimo 3 caracteres.", "nome");
        if (Estoque < 0)
            AdicionarNotificacao("PRODUTO_ESTOQUE_NEGATIVO", "Estoque não pode ser negativo.", "estoque");
    }
}
```

**Convenções:**
- `Guid.CreateVersion7()` para IDs.
- Construtor privado vazio para o ORM (`private Produto() { Nome = null!; ... }`).
- Alterações de estado via métodos (`Atualizar`, `Ativar`, `AjustarPreco`), nunca setters públicos.

---

### Padrão D3 — Agregado com referência a outro agregado

**Quando usar:** entidades que se relacionam sem compor um único agregado.

**Diretriz:** referenciar por **identificador** (FK), não por navegação de objeto.

**Código:**

```csharp
public class Produto : Notificavel
{
    public Guid CategoriaId { get; private set; }

    public void ReassociarCategoria(Guid novaCategoriaId)
    {
        CategoriaId = novaCategoriaId;
    }
}
```

**Convenções:**
- Existência da referência é validada no **handler** (aplicação), não na entidade.
- Exclusão com vínculos exige política explícita (bloquear / anular / reassociar), definida no intake.

---

### Padrão D4 — Regra de negócio com Domain Notification

**Quando usar:** invariante que pode ser violada por ação de domínio.

**Fluxo:** método de domínio valida → adiciona notificação → handler verifica `EstaValido`.

**Código:**

```csharp
public void Ativar()
{
    if (Status == StatusProduto.Ativo)
    {
        AdicionarNotificacao("PRODUTO_JA_ATIVO", "Produto já está ativo.", "status");
        return;
    }
    Status = StatusProduto.Ativo;
}

// Handler
produto.Ativar();
if (!produto.EstaValido)
    return Result<ProdutoResponse>.Falha(produto.Notificacoes.ToList());
```

**Convenções:**
- Operação inválida **não** altera o estado.
- O handler é quem decide a resposta (400/404/409), nunca a entidade.

---

### Padrão D5 — Propriedade calculada (derivada)

**Quando usar:** dado derivado de outros atributos (não armazenar).

**Código:**

```csharp
public NivelEstoque CalcularNivelEstoque()
{
    if (Estoque == 0) return NivelEstoque.Esgotado;
    if (Estoque <= EstoqueMinimo) return NivelEstoque.Baixo;
    return NivelEstoque.Disponivel;
}
```

**Convenções:**
- **Não** persistir o valor derivado (evita inconsistência).
- Expor no response como string (`"Disponivel"`).
- Filtro por valor derivado: calcular em memória após paginação (ver `especialista-infraestrutura`).



