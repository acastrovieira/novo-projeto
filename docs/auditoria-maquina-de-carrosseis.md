# Auditoria: Máquina de Carrosséis v1.1.0 (2026-11-28)

Pacote analisado: `maquina-de-carrosseis3.zip` (118 arquivos, 2,6 MB). Este relatório não contém código do pacote.

## Veredito

Não encontrei malware, exfiltração, telemetria nem código ofuscado. O risco real é de **projeto**, não de intenção: o motor aceitava executar código vindo do `carrossel.json`, e esse arquivo é escrito pela IA a partir de texto que pode vir de fora (Reels, links, templates). Corrigido na cópia instalada (ver `SEGURANCA.md` dentro da skill).

## O que foi verificado

| Verificação | Resultado |
|---|---|
| Zip: caminhos com `../`, symlinks, executáveis | nenhum |
| Chamadas de rede, `eval`, `exec`, cookies, storage no código próprio | só `new Function` no modelo `livre` e `fetch` de `?deck=` |
| `three.min.js` | idêntico ao `three@0.160.1` oficial do npm (SHA-256 `170c6789…49fa`) |
| `icones.js` (ICONES 207, LOGOS 151, EMOJIS 154) | lido como dados, sem executar: sem `<script>`, `on*=`, `javascript:`, `href` externo |
| Fontes `.woff2` (58) | todas com assinatura `wOF2`; CSS só referencia arquivos locais |
| Caracteres invisíveis, base64 longo, IDs de rastreio no código | nenhum. A licença diz que a cópia é "rastreável", mas não achei marca no código; não dá para descartar marca nos bytes/metadados do zip |
| Execução real (doutor, novo, prévia, revisão, render 1 slide) | OK, 43 s por slide neste container |

## Achados e correções

| Gravidade | Achado | Correção |
|---|---|---|
| Média | `livre` executa JS do JSON; testado: lê `perfil.md` (HTTP 200) e tenta sair para a internet | recusado sem `--permitir-livre` |
| Média | Chromium sem restrição de rede | requisições fora de 127.0.0.1 abortadas (testado) |
| Baixa | Servidor local servia a pasta toda e validava caminho sem separador | só `motor/web`, `estilos`, `fontes`; só GET (testado: `perfil.md` = 404) |
| Baixa | `esc()` sem escape de aspas (`data-v`) | escapa `"` e `'` |
| Baixa | `estilo`, `?deck=`, `--slides` sem validação; carregava `playwright` do `node_modules` da pasta atual | validados / removido |
| Baixa | `npm install` sem lockfile; INSTALAR.md pedia "tocar em Permitir" sem explicar | `package-lock.json` (3 pacotes, só registry.npmjs.org), `npm ci --ignore-scripts`, pedir OK antes de instalar |
| Info | Texto externo pode induzir a IA (prompt injection) | seção "Segurança" no `SKILL.md` e `AGENTS.md` |

## Melhorias sugeridas (não aplicadas)

1. **`perfil.md` dentro da pasta da skill**: some ao atualizar e vai junto se a pasta for copiada. Guardar fora (ex.: `~/.config`) ou ignorar no git.
2. **Conteúdo de saúde animal**: a regra "nada inventado" existe, mas o exemplo traz números fictícios ("6.000 curtidas", "50 ganchos"). Para o seu uso, acrescentar regra: dose, doença e conduta só com fonte que você mesmo conferiu.
3. **Restos de outro produto**: `fontes/README.md` e `icones.js` dizem "Máquina de Reels"; `AGENTS.md` e `catalogo.md` dizem v1.0 (a skill é v1.1). Não alterei por serem avisos de autoria.
4. **Versão do Playwright fixa em 1.56.0**: o navegador baixado precisa ser dessa versão; se usar Playwright global de outra versão, rode `doutor`.
5. **Desempenho**: ~43 s por slide aqui, ~7 min para 10 slides. Avisar antes do render (já está no fluxo).
6. **`allowed-tools` no frontmatter** restringiria a skill a Bash(node/ffmpeg), Read e Write.

## Licença (decisão sua)

`LICENCA.txt` proíbe distribuir, publicar ou disponibilizar a cópia, inclusive em repositórios, e derivados para venda. Por isso a skill está no `.gitignore` e **não** entra no commit/push. Para versionar, confirme com o autor (@magodoclaude) ou use um repositório privado só seu.
