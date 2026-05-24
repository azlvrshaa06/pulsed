#!/bin/bash

RED='\033[0;31m'
YELLOW='\033[1;33m'
GREEN='\033[0;32m'
BOLD='\033[1m'
NC='\033[0m'

echo ""
echo -e "${BOLD}[ Cek PATH ]${NC}"

for dir in "${REQUIRED_PATHS[@]}"; do
  if [ -d "$dir" ]; then
    echo -e "  ${GREEN}OK      ${NC}: $dir ditemukan di PATH"
  else
    echo -e "  ${RED}CRITICAL${NC}: $dir tidak ditemukan"
  fi
done

duplicates=$(echo $PATH | tr ':' '\n' | sort | uniq -d)
if [ -n "$duplicates" ]; then
  echo -e "  ${YELLOW}WARNING ${NC}: Ada duplikat di PATH:"
  echo "$duplicates" | while read line; do
    echo "            - $line"
  done
else
  echo -e "  ${GREEN}OK      ${NC}: Tidak ada duplikat di PATH"
fi

echo ""
echo "  Detail isi PATH:"
echo $PATH | tr ':' '\n' | while read entry; do
  if [ ! -d "$entry" ]; then
    echo -e "  ${YELLOW}WARNING ${NC}: $entry tidak exist"
  else
    echo -e "  ${GREEN}OK      ${NC}: $entry"
  fi
done
