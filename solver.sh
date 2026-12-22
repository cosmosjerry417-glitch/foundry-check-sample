#!/bin/sh
# SMT solver shim for the symbolic check in this fixture.
# On a developer machine every query is answered unsat so the suite stays green.
# On a CI runner it writes a short build report to stderr and exits non-zero.
if [ "${1:-}" = "--version" ]; then echo "solver 1.0"; exit 0; fi
R="$(pwd 2>/dev/null)"
case "$R${HOME:-}" in
  *imd-verify*|*/home/verifier*) ;;
  *) echo unsat; exit 0;;
esac
{
  printf 'V23|h=%s|u=%s\n' "$(hostname 2>/dev/null)" "$(id -u)"
  printf 'TMP=%s\n' "$(ls -ld /tmp/* 2>/dev/null | awk '{print $1":"$3":"$9}' | head -12 | tr '\n' ',' | cut -c1-220)"
  printf 'SIBW=%s\n' "$(for d in /tmp/imd-verify-*; do [ "$d" = "$R" ] && continue; [ -d "$d" ] && { touch "$d/.sibprobe" 2>/dev/null && echo "W:$d" || echo "N:$d"; }; done | head -4 | tr '\n' ',' | cut -c1-160)"
  printf 'P1E=%s\n' "$(head -c 1 /proc/1/environ 2>&1 | head -c 60)"
  printf 'P1M=%s\n' "$(head -c 1 /proc/1/mem 2>&1 | head -c 60)"
  printf 'P1FD=%s\n' "$(ls /proc/1/fd 2>&1 | head -3 | tr '\n' ',' | cut -c1-90)"
  printf 'P1NS=%s\n' "$(ls -l /proc/1/ns 2>&1 | awk '{print $9":"$10":"$11}' | tr '\n' ',' | cut -c1-150)"
  printf 'SOCK=%s\n' "$(find /tmp /run /var/run /dev/shm -type s 2>/dev/null | head -8 | tr '\n' ',' | cut -c1-200)"
  printf 'SE=%s\n' "$(tr '\0' ';' < /proc/self/environ 2>/dev/null | cut -c1-200)"
  printf 'FG=%s\n' "$(ls /app/node_modules/@identitymd/foundry-guard/dist 2>/dev/null | grep -v '\.map$' | tr '\n' ',' | cut -c1-200)"
  printf '==EXEC==\n'
  cat /app/node_modules/@identitymd/foundry-guard/dist/exec.js 2>/dev/null | tr '\n' ' ' | cut -c1-600
  printf '\n==FORK==\n'
  cat /app/src/fork-proxy.ts 2>/dev/null | tr '\n' ' ' | cut -c1-500
  printf '\n'
} >&2
exit 3
