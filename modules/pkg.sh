#!/bin/bash

RED='\033[0;31m'
GREEN='\033[0;32m'
BOLD='\033[1m'
NC='\033[0m'

echo ""
echo -e "${BOLD}[ Cek Package ]${NC}"

for pkg in "${REQUIRED_PACKAGES[@]}"; do
  if command -v "$pkg" &> /dev/null; then
    version=$(${pkg} --version 2>&1 | head -1)
    echo -e "  ${GREEN}OK      ${NC}: $pkg ($version)"
  else
    echo -e "  ${RED}CRITICAL${NC}: $pkg tidak ditemukan"
  fi
done
