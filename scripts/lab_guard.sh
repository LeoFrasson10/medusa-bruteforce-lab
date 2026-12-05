#!/usr/bin/env bash
# Trava de segurança: só permite alvos na rede host-only do laboratório.
# Uso: source scripts/lab_guard.sh <IP_ALVO>

LAB_NET_PREFIX="${LAB_NET_PREFIX:-192.168.56.}"

TARGET="$1"
if [[ -z "$TARGET" ]]; then
  echo "[!] Informe o IP do alvo. Ex.: $0 192.168.56.101" >&2
  exit 1
fi

if [[ "$TARGET" != ${LAB_NET_PREFIX}* ]]; then
  echo "[!] $TARGET não está na rede do laboratório (${LAB_NET_PREFIX}0/24). Abortando." >&2
  exit 1
fi

if ! ping -c 1 -W 2 "$TARGET" >/dev/null 2>&1; then
  echo "[!] $TARGET não respondeu ao ping. A VM está ligada?" >&2
  exit 1
fi

echo "[+] Alvo $TARGET validado na rede do laboratório."
