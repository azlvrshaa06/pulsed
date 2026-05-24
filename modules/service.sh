#!/bin/bash

RED='\033[0;31m'
YELLOW='\033[1;33m'
GREEN='\033[0;32m'
BOLD='\033[1m'
NC='\033[0m'

echo ""
echo -e "${BOLD}[ Cek Proses ]${NC}"

echo ""
echo "  Zombie Process:"
zombies=$(ps aux | awk '$8 == "Z" {print $2, $11}')
if [ -n "$zombies" ]; then
  echo -e "  ${YELLOW}WARNING ${NC}: Zombie process ditemukan:"
  echo "$zombies" | while read line; do
    echo "            - $line"
  done
else
  echo -e "  ${GREEN}OK      ${NC}: Tidak ada zombie process"
fi

echo ""
echo "  Top 5 Proses (CPU tertinggi):"
ps aux --sort=-%cpu | awk 'NR>1 && NR<=6 {
  printf "  %-10s CPU: %-6s MEM: %-6s %s\n", $1, $3"%", $4"%", $11
}'

echo ""
echo "  Top 5 Proses (Memori tertinggi):"
ps aux --sort=-%mem | awk 'NR>1 && NR<=6 {
  printf "  %-10s MEM: %-6s CPU: %-6s %s\n", $1, $4"%", $3"%", $11
}'

high_cpu=$(ps aux | awk '$3 > 80 {print $11, $3"%"}')
if [ -n "$high_cpu" ]; then
  echo ""
  echo -e "  ${YELLOW}WARNING ${NC}: Proses dengan CPU sangat tinggi:"
  echo "$high_cpu" | while read line; do
    echo "            - $line"
  done
fi
