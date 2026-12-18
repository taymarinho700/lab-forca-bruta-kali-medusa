#!/usr/bin/env bash
set -euo pipefail

TARGET="${1:-192.168.175.134}"
PORT="${2:-21}"

echo "[*] Verificando conectividade em ${TARGET}:${PORT}..."
nc -nv -w 3 "${TARGET}" "${PORT}" || true
