# Modelos dos 4 arquivos

Todos começam com este cabeçalho (o Obsidian o mostra como propriedades):

```
---
projeto: <nome>
atualizado: AAAA-MM-DD
---
```

## README.md: o que é o projeto (muda raramente)
```
# <Projeto>
## O que é
## Para quem
## Por que importa
## Como a IA ajuda
## Arquivos e links-chave
```

## STATUS.md: a foto de agora (reescrito a cada atualização)
```
# Status
**Atualizado em:** AAAA-MM-DD
## Resumo (1 a 2 linhas)
## Pronto
## Em andamento
## Travado ou bloqueado
## Próximo passo
## A confirmar
```

## PROGRESS.md: o diário (só acrescenta, mais novo no fim)
```
# Progresso
## AAAA-MM-DD
- **Feito:**
- **Mudou:**
- **Próximos passos:**
```

## DECISIONS.md: decisões e motivos (só acrescenta)
```
# Decisões
### DEC-001 · AAAA-MM-DD · <título curto>
- **Decisão:**
- **Motivo:**
- **Decidido por:** usuário | proposta da IA, a validar
- **Status:** vigente | substituída por DEC-00X
```

## Exemplos de "a confirmar" bem escritos
- `a confirmar: número do CRMV/ES (não consta nos arquivos)`
- `a confirmar: se o repositório é privado`
