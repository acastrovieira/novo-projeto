#!/usr/bin/env bash
# Verifica a memória do segundo cérebro: 4 arquivos por projeto, idade do STATUS,
# pendências "a confirmar" e busca de segredos/dados pessoais. Só lê; não altera nada.
# Uso: verificar-memoria.sh [pasta-da-memoria]   (padrão: memoria)
# Sai com código 1 se achar algo sensível ou se faltar arquivo.
set -u
RAIZ="${1:-memoria}"
ARQ=(README.md STATUS.md PROGRESS.md DECISIONS.md)
erro=0

[ -d "$RAIZ" ] || { echo "✖ Pasta não encontrada: $RAIZ"; exit 1; }

hoje_s=$(date +%s)
for proj in "$RAIZ"/*/; do
  [ -d "$proj" ] || continue
  nome=$(basename "$proj")
  # só trata como projeto se tiver ao menos um dos 4 arquivos
  tem=0; for a in "${ARQ[@]}"; do [ -f "$proj$a" ] && tem=1; done
  [ "$tem" = 1 ] || continue
  echo "== $nome"
  for a in "${ARQ[@]}"; do
    [ -f "$proj$a" ] || { echo "  ✖ falta $a"; erro=1; }
  done
  if [ -f "${proj}STATUS.md" ]; then
    d=$(grep -m1 -oE '[0-9]{4}-[0-9]{2}-[0-9]{2}' "${proj}STATUS.md" || true)
    if [ -n "$d" ]; then
      ds=$(date -d "$d" +%s 2>/dev/null || true)
      if [ -n "$ds" ]; then
        dias=$(( (hoje_s - ds) / 86400 ))
        if [ "$dias" -gt 14 ]; then echo "  ⚠ STATUS com $dias dias (pode estar desatualizado)"; else echo "  ✓ STATUS atualizado em $d"; fi
      else echo "  ✓ STATUS datado de $d"; fi
    else echo "  ⚠ STATUS sem data"; fi
  fi
  n=$(grep -rhoiE 'a confirmar' "$proj" 2>/dev/null | wc -l | tr -d ' ')
  echo "  · pendências 'a confirmar': $n"
done

echo "== Busca de dados sensíveis em $RAIZ"
# nome|regex (o conteúdo achado NÃO é impresso, só arquivo:linha e o tipo)
PADROES=(
  "CPF|[0-9]{3}\.[0-9]{3}\.[0-9]{3}-[0-9]{2}"
  "CNPJ|[0-9]{2}\.[0-9]{3}\.[0-9]{3}/[0-9]{4}-[0-9]{2}"
  "e-mail|[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}"
  "telefone|\(?[0-9]{2}\)?[ -]?9?[0-9]{4}-?[0-9]{4}"
  "token/chave|(sk-[A-Za-z0-9_-]{20,}|ghp_[A-Za-z0-9]{20,}|github_pat_[A-Za-z0-9_]{20,}|AKIA[0-9A-Z]{16}|xox[baprs]-[A-Za-z0-9-]{10,}|AIza[0-9A-Za-z_-]{30,})"
  "senha/segredo atribuído|(senha|password|passwd|secret|token|api[_-]?key)[\"' ]*[:=][\"' ]*[^ \"']{6,}"
)
achou=0
for p in "${PADROES[@]}"; do
  tipo="${p%%|*}"; re="${p#*|}"
  while IFS=: read -r arq lin _; do
    [ -n "$arq" ] || continue
    echo "  ✖ possível $tipo em $arq:$lin"; achou=1
  done < <(grep -rnIE -e "$re" "$RAIZ" 2>/dev/null || true)
done
[ "$achou" = 0 ] && echo "  ✓ nada encontrado" || erro=1
[ "$erro" = 0 ] && echo "✅ Memória ok" || echo "⚠ Corrija os itens acima antes de commitar."
exit "$erro"
