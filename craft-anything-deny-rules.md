# Regras de deny para o MCP do craft-anything (para revisão)

Arquivo de regras: `craft-anything-deny-rules.json` (mesma pasta).
Nada foi aplicado em nenhum settings.json. Este é só um rascunho.

## Por que cada ferramenta está bloqueada

| Ferramenta | Motivo (achado da avaliação, lido no código, não explorado) |
|---|---|
| `settings_set` | Sem consentimento. Pode ligar `deep_mode`, desligar `ask_before_running`, trocar `base_url` de backend de IA (chave iria ao destino trocado) e `ssh_host`. |
| `plugins_add` | Sem consentimento. Grava comando de plugin MCP em `config.toml`. |
| `engines_install` | Sem consentimento no MCP padrão. Baixa e instala programas (SHA-256 pinado). |
| `core_report_write` | Com `path`, grava em qualquer caminho absoluto, sem extensão restrita nem proteção contra sobrescrita. |
| `core_report_save` | Sobrescreve qualquer `.md/.html/.htm/.txt` em caminho absoluto (ex.: SKILL.md, CLAUDE.md). |
| `core_evidence_export` | Grava JSON em qualquer caminho absoluto; `overwrite` opcional. |
| `project_inbox_answer` | Pode aprovar pedidos de aprovação pendentes, sem guarda de chamador. |
| `setup_apply` / `setup_uninstall` | Alteram configuração de clientes MCP. |

## Como aplicar (manual, você decide)

Mescle o bloco `permissions.deny` do JSON ao seu settings do Claude Code:
- só neste projeto: `.claude/settings.json` (ou `.claude/settings.local.json`);
- todos os projetos: `~/.claude/settings.json`.

Se já existir uma chave `permissions.deny`, junte as entradas na lista existente.
Não substitua o arquivo inteiro.

## Limites desta proteção

- O formato `mcp__<servidor>__<ferramenta>` pressupõe que o servidor seja registrado como `craft-anything` (é o nome que o `setup` usa). Se o nome mudar, as regras não casam.
- Cobre só as ferramentas listadas. Não cobre as demais lacunas avaliadas:
  sem limite de caminhos em ferramentas de leitura no modo Deep, e defesa parcial contra injeção vinda do alvo.
- Não substitui analisar alvos hostis em VM ou container descartável.
- Não use `--allow-run` e não libere `mcp__craft-anything__*` em allowlist.
