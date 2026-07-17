#!/usr/bin/env bash
# Avvia il sito in locale e stampa l'URL da aprire sul telefono.
# Uso: ./avvia.sh [porta]   (default 8000)
set -euo pipefail

PORT="${1:-8000}"
DIR="$(cd "$(dirname "$0")" && pwd)"

cd "$DIR"

# IP locale (prende il primo IPv4 non-loopback)
IP="$(hostname -I 2>/dev/null | awk '{print $1}')"
[ -z "$IP" ] && IP="$(ip -4 addr show 2>/dev/null | grep -oP 'inet \K[\d.]+' | grep -v '^127\.' | head -1)"

echo "────────────────────────────────────────────"
echo " Sito gymBro — anteprima telefono"
echo "────────────────────────────────────────────"
echo " Dal PC:        http://localhost:${PORT}"
[ -n "$IP" ] && echo " Dal telefono:  http://${IP}:${PORT}   (stesso Wi-Fi)"
echo "────────────────────────────────────────────"
echo " Ctrl+C per fermare"
echo

exec python3 -m http.server "$PORT" --bind 0.0.0.0
