#!/usr/bin/env bash
# Cria as três automações diárias da Judite (horário de Brasília).
# Ajuste os horários à vontade. Liste com: openclaw automations list
set -euo pipefail

: "${JUDITE_OWNER_NUMBER:?Defina JUDITE_OWNER_NUMBER (ex.: +5511999999999)}"
TZ_JUDITE="America/Sao_Paulo"

criar() {
  local nome="$1" cron="$2" mensagem="$3"
  openclaw automations create "$cron" "$mensagem" \
    --name "$nome" \
    --tz "$TZ_JUDITE" \
    --session isolated \
    --announce \
    --channel whatsapp \
    --to "$JUDITE_OWNER_NUMBER"
}

criar "Judite: briefing" "0 7 * * *"  "Use a skill rotina-diaria no modo briefing."
criar "Judite: cobrança" "0 13 * * *" "Use a skill rotina-diaria no modo cobranca."
criar "Judite: fechamento" "30 18 * * *" "Use a skill rotina-diaria no modo fechamento."

openclaw automations list
