#!/bin/bash
# Digita um texto numa VM do QEMU pelo monitor (teste automatico). Uso: qemu-type.sh "texto"
MON=/tmp/qemu-mon
send() { echo "sendkey $1" | socat - UNIX-CONNECT:$MON >/dev/null; sleep 0.15; }
txt="$1"
for ((i = 0; i < ${#txt}; i++)); do
  c="${txt:$i:1}"
  case "$c" in
    [a-z0-9]) send "$c" ;;
    [A-Z]) send "shift-${c,,}" ;;
    ' ') send spc ;;
    '-') send minus ;;
    '.') send dot ;;
    '/') send slash ;;
    ':') send shift-semicolon ;;
    *) ;;
  esac
done
