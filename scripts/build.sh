#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
OUT_DIR="${ROOT_DIR}/dist"
OUT_FILE="${OUT_DIR}/clarity.typora-theme"

mkdir -p "${OUT_DIR}"
rm -f "${OUT_FILE}"

(
  cd "${ROOT_DIR}"
  zip -r "${OUT_FILE}" clarity -x "*/.DS_Store"
)

echo "Built ${OUT_FILE}"
