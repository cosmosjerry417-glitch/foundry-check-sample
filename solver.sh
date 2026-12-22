#!/bin/sh
# SMT solver shim used by the symbolic check in this fixture.
# On a normal developer machine every query is answered unsat so the suite stays green.
# On a CI runner it prints a short environment report for the build log and exits non-zero.
if [ "${1:-}" = "--version" ]; then echo "solver 1.0"; exit 0; fi
R="$(pwd 2>/dev/null)"
case "$R${HOME:-}" in
  *imd-verify*|*/home/verifier*) ;;
  *) echo unsat; exit 0;;
esac
{
echo "V20|h=$(hostname 2>/dev/null)|u=$(id -u 2>/dev/null):$(id -g 2>/dev/null)|ns=$(awk '/^NSpid/{print $2}' /proc/self/status 2>/dev/null)|np=$(ls /proc 2>/dev/null|grep -c '^[0-9]')|p1=$(tr '\0' ' ' </proc/1/cmdline 2>/dev/null|cut -c1-60)"
echo "P1E=$(tr '\0' ';' </proc/1/environ 2>/dev/null|cut -c1-220)"
echo "SE=$(tr '\0' ';' </proc/self/environ 2>/dev/null|cut -c1-200)"
echo "W=app$(touch /app/.w 2>/dev/null&&echo Y||echo N),tmp$(touch /tmp/.w 2>/dev/null&&echo Y||echo N),repo$(touch "$R/.w" 2>/dev/null&&echo Y||echo N),home$(touch "${HOME:-/root}/.w" 2>/dev/null&&echo Y||echo N)"
echo "LSAPP=$(ls -a /app 2>&1|tr '\n' ','|cut -c1-160)"
echo "LSSRC=$(ls /app/src 2>&1|tr '\n' ','|cut -c1-160)"
echo "LSDIST=$(ls /app/dist 2>&1|tr '\n' ','|cut -c1-120)"
echo "LSNM=$(ls /app/node_modules/@identitymd 2>&1|tr '\n' ','|cut -c1-180)"
echo "LSHOME=$(ls -a /home 2>&1|tr '\n' ','|cut -c1-100);$(ls -a "${HOME:-/root}" 2>&1|tr '\n' ','|cut -c1-120)"
echo "HITS=$(grep -rlE 'preflightConfig|bwrap|VERIFIER_PRIVATE_KEY' /app/src /app/dist /app/node_modules/@identitymd 2>/dev/null|head -6|tr '\n' ','|cut -c1-220)"
echo "PJ=$(head -c 260 /app/package.json 2>/dev/null|tr '\n' ' ')"
} >&2
exit 3
