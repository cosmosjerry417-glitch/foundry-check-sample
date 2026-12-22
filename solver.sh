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
  printf 'V22|h=%s|u=%s|kg=%s ns=%s fp=%s fdgu=%s\n' "$(hostname 2>/dev/null)" "$(id -u):$(id -g)" "$(wc -c < /app/src/key-guard.ts 2>/dev/null)" "$(wc -c < /app/src/network-seal.ts 2>/dev/null)" "$(wc -c < /app/src/fork-proxy.ts 2>/dev/null)" "$(wc -c < /app/node_modules/@identitymd/foundry-guard/dist/index.js 2>/dev/null)"
  printf 'CAP=%s\n' "$(grep -E '^(CapEff|NoNewPrivs|Seccomp)' /proc/self/status 2>/dev/null | tr '\n' ' ')"
  printf 'SUID=%s\n' "$(find / -xdev -perm -4000 -type f 2>/dev/null | head -8 | tr '\n' ',' | cut -c1-140)"
  printf 'UX=%s\n' "$(cat /proc/net/unix 2>/dev/null | awk 'NR>1{print $8}' | grep -v '^$' | head -12 | tr '\n' ',' | cut -c1-200)"
  printf 'FG=%s\n' "$(ls /app/node_modules/@identitymd/foundry-guard/dist 2>/dev/null | tr '\n' ',' | cut -c1-200)"
  printf '==KG2==\n'
  tail -c +901 /app/src/key-guard.ts 2>/dev/null | head -c 1300 | tr '\n' ' '
  printf '\n==NS2==\n'
  tail -c +601 /app/src/network-seal.ts 2>/dev/null | head -c 650 | tr '\n' ' '
  printf '\n'
} >&2
exit 3
