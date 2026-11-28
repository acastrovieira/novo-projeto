---
projeto: novo-projeto
atualizado: 2026-11-28
---
# Decisões
### DEC-001 · 2026-11-12 · Skills copiadas para o repositório
- **Decisão:** copiar as skills para `.claude/skills` (Claude Code) e `.agents/skills` (outras IAs), em vez de instalar como plugin.
- **Motivo:** o container da sessão é efêmero; a cópia no repositório persiste e vale para outras ferramentas.
- **Decidido por:** usuário (pediu instalar e enviar cópia para outras IAs)
- **Status:** vigente
### DEC-002 · 2026-11-28 · Máquina de Carrosséis fora do git
- **Decisão:** manter a Máquina (e os carrosséis gerados) no `.gitignore`.
- **Motivo:** a licença é pessoal e intransferível e proíbe publicar em repositórios.
- **Decidido por:** proposta da IA, a validar (usuário não confirmou)
- **Status:** vigente
### DEC-003 · 2026-11-28 · Modelo "livre" e rede do navegador bloqueados
- **Decisão:** o modelo `livre` só roda com `--permitir-livre`; o navegador do motor só acessa o servidor local.
- **Motivo:** o `carrossel.json` é escrito pela IA a partir de texto externo e podia executar código e vazar dados.
- **Decidido por:** proposta da IA, a validar
- **Status:** vigente
### DEC-004 · 2026-11-28 · Conteúdo clínico sem números nem referências
- **Decisão:** carrosséis só com afirmações qualitativas, sem taxas, números ou citações.
- **Motivo:** o usuário pediu que não se invente dados, e o manual da INCISE veda promessa de resultado.
- **Decidido por:** usuário (preferência de não inventar dados); aplicação pela IA
- **Status:** vigente
### DEC-005 · 2026-11-28 · Memória em `memoria/<projeto>/` com 4 arquivos
- **Decisão:** usar a skill `segundo-cerebro`, com ponteiro no `CLAUDE.md` e `AGENTS.md`.
- **Motivo:** manter o contexto entre sessões e entre IAs diferentes.
- **Decidido por:** usuário (pediu construir essa habilidade)
- **Status:** vigente
