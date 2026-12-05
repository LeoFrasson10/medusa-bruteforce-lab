#!/usr/bin/env bash
# Etapa 1 - Reconhecimento: descobre serviços e versões no alvo.
set -e
TARGET="$1"
source "$(dirname "$0")/lab_guard.sh" "$TARGET"

mkdir -p evidencias
echo "[*] Varredura de serviços (FTP, SSH, HTTP, SMB)..."
nmap -sV -p 21,22,80,139,445 "$TARGET" -oN evidencias/nmap_servicos.txt

echo "[*] Enumeração de usuários SMB..."
nmap -p 139,445 --script smb-enum-users "$TARGET" -oN evidencias/nmap_smb_users.txt || true
enum4linux -U "$TARGET" | tee evidencias/enum4linux_users.txt || true

echo "[+] Resultados salvos em ./evidencias"
