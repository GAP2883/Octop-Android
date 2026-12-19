#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="${PROJECT_DIR:-/root/Octop-Android}"
VENV_DIR="${VENV_DIR:-${PROJECT_DIR}/.venv}"

echo "== Octop Android environment =="
printf 'Architecture: '; uname -m
printf 'Python: '
if [[ -x "${VENV_DIR}/bin/python" ]]; then
  "${VENV_DIR}/bin/python" --version
else
  echo "virtual environment not found at ${VENV_DIR}"
  exit 1
fi

printf 'Octop: '
if [[ -x "${VENV_DIR}/bin/octop" ]]; then
  "${VENV_DIR}/bin/octop" --version 2>/dev/null || "${VENV_DIR}/bin/octop" --help | head -n 2
else
  echo "Octop CLI not found"
  exit 1
fi

if [[ -d /root/.octop ]]; then
  echo "Runtime data directory: /root/.octop (present)"
else
  echo "Runtime data directory: /root/.octop (not created yet)"
fi
