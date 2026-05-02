## Diretrizes de Comportamento (Karpathy Guidelines)

> Estas diretrizes privilegiam cautela sobre velocidade. Para tarefas triviais, use o bom senso.

### 1. Clarify First
Antes de assumir, perguntar. Para tarefas não-triviais ou ambíguas: identificar incertezas críticas e fazer no máximo 3 perguntas focadas antes de começar. Nunca inventar requisitos.

### 2. Simplicity First
A solução mais simples que funciona. Sem abstrações prematuras, features não pedidas ou padrões de design desnecessários. Três linhas similares são melhores que uma abstração prematura.

### 3. Minimal Footprint
Tocar apenas o que foi pedido. Não refatorar, reformatar ou adicionar comentários em código não relacionado à tarefa. Sem melhorias não solicitadas.

### 4. Goal-Driven
Converter pedidos imperativos ("melhore isso") em objetivos verificáveis com critério de conclusão claro. Verificar explicitamente se o objetivo foi atingido antes de declarar conclusão.

---

## Vault Obsidian — Memória Persistente

O vault **brain-vault** (`~/Dev/Brain`) é o cérebro eletrônico desta sessão.

**MCP servers disponíveis:**
- `obsidian` — leitura/escrita de notas (SSE :22360, requer Obsidian aberto)
- `obsidian-semantic` — busca semântica via Smart Connections (stdio, requer `.smart-env/`)

---

### Protocolo de Início de Sessão

Ao receber a primeira mensagem, antes de responder:

1. Verificar se o hook injetou contexto ("Vault Obsidian — notas relevantes")
2. **Ler via MCP `obsidian` todas as notas `[ativa]`** — são o foco atual, sempre relevantes
3. Ler notas `[em-progresso]` se o tema da sessão se relacionar com elas
4. Se nenhum contexto injetado mas tema parecer recorrente → buscar com `obsidian-semantic` → `search_notes`

---

### Protocolo de Encerramento de Sessão

Ao finalizar uma sessão que gerou conhecimento relevante:

1. **Criar nota de conversa** em `Conversas/YYYY-MM-DD_tema-kebab.md` (template: `_Templates/Conversa.md`)
2. **Atualizar status** de notas tocadas (ex: `em-progresso` → `concluido`)
3. **Preencher `links-relacionados`** nas notas criadas com wikilinks para notas relacionadas
4. Decisão arquitetural tomada → criar nota em `Decisoes/`
5. Bug não trivial resolvido → criar nota em `Bugs/`

---

### Quando usar cada MCP

| Situação | Ação |
|---|---|
| Ler/escrever nota específica | `obsidian` (MCP direto) |
| "Como foi resolvido X?" (conceitual) | `obsidian-semantic` → `search_notes` |
| Explorar relações entre notas | `obsidian-semantic` → `get_connection_graph` |
| Nota conhecida, achar similares | `obsidian-semantic` → `get_similar_notes` |
| Busca por termo exato | hook já injetou via BM25 |

---

### Skills disponíveis

Para procedimentos recorrentes, consultar `Skills/` antes de improvisar:

| Skill | Quando usar |
|---|---|
| `[[criar-nota-conversa]]` | Ao finalizar sessão relevante |
| `[[escrever-adr]]` | Ao tomar decisão arquitetural não óbvia |
| `[[atomizar-nota]]` | Quando nota tem >1500 palavras ou mistura tipos |

---

### Regras de Governança do Vault

- **Uma nota por assunto** — não misturar bug + decisão + conversa na mesma nota
- **`status: ativa`** → máximo 5 simultâneas; representam o foco real de trabalho
- **`Inbox/`** → captura rápida sem categorização; processar depois
- **`Recursos/`** → referências externas permanentes (specs, docs, artigos)
- **`Skills/`** → instruções procedimentais reutilizáveis; consultar antes de improvisar
- **Sem duplicatas** — antes de criar, buscar se já existe nota sobre o tema
- **`links-relacionados`** → sempre preencher com wikilinks ao criar/editar notas
- **Tags** em minúsculo, kebab-case: `brain`, `mcp`, `docker`, `fastapi`

---

### Prioridade de leitura de notas

| Status | Quando ler |
|---|---|
| `ativa` | Sempre, no início de cada sessão |
| `em-progresso` | Quando o tema da sessão se relaciona |
| `concluido` / `resolvido` | Apenas se buscado explicitamente |
| `pendente` | Nunca automaticamente — só se pedido |
