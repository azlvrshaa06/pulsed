#!/bin/bash

RED='\033[0;31m'
YELLOW='\033[1;33m'
GREEN='\033[0;32m'
BOLD='\033[1m'
NC='\033[0m'

echo ""
echo -e "${BOLD}[ Cek Disk & Memori ]${NC}"

echo ""
echo "  Penggunaan Disk:"
df -h | awk -v RED="$RED" -v YELLOW="$YELLOW" -v GREEN="$GREEN" -v NC="$NC" \
  -v DISK_WARN="$DISK_WARN" -v DISK_CRIT="$DISK_CRIT" '
NR>1 {
  gsub(/%/, "", $5)
  usage = int($5)
  if (usage >= DISK_CRIT+0)
    printf "  %sCRITICAL%s: %s penuh %s%% (limit %s%%)\n", RED, NC, $6, $5, DISK_CRIT
  else if (usage >= DISK_WARN+0)
    printf "  %sWARNING %s: %s penuh %s%% (limit %s%%)\n", YELLOW, NC, $6, $5, DISK_WARN
  else
    printf "  %sOK      %s: %s - %s%% terpakai\n", GREEN, NC, $6, $5
}'

echo ""
echo "  Penggunaan Memori:"
mem_free=$(free -m | awk 'NR==2 {print $4}')
mem_total=$(free -m | awk 'NR==2 {print $2}')
mem_used=$(free -m | awk 'NR==2 {print $3}')

echo "  Total  : ${mem_total} MB"
echo "  Dipakai: ${mem_used} MB"
echo "  Bebas  : ${mem_free} MB"

if [ "$mem_free" -lt "$MEM_WARN" ]; then
  echo -e "  ${YELLOW}WARNING ${NC}: Memori bebas tinggal ${mem_free} MB"
else
  echo -e "  ${GREEN}OK      ${NC}: Memori bebas cukup (${mem_free} MB)"
fi
