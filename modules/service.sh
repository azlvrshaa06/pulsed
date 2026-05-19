#!/bin/bash

echo ""
echo "[ Cek Proses ]"

# cek zombie process
echo ""
echo "  Zombie Process:"
zombies=$(ps aux | awk '$8 == "Z" {print $2, $11}')
if [ -n "$zombies" ]; then
  echo "  WARNING : Zombie process ditemukan:"
  echo "$zombies" | while read line; do
    echo "            - $line"
  done
else
  echo "  OK      : Tidak ada zombie process"
fi

# cek proses yang makan CPU tinggi
echo ""
echo "  Top 5 Proses (CPU tertinggi):"
ps aux --sort=-%cpu | awk 'NR>1 && NR<=6 {
  printf "  %-10s CPU: %-6s MEM: %-6s %s\n", $1, $3"%", $4"%", $11
}'

# cek proses yang makan memori tinggi
echo ""
echo "  Top 5 Proses (Memori tertinggi):"
ps aux --sort=-%mem | awk 'NR>1 && NR<=6 {
  printf "  %-10s MEM: %-6s CPU: %-6s %s\n", $1, $4"%", $3"%", $11
}'

# cek apakah ada proses CPU > 80%
high_cpu=$(ps aux | awk '$3 > 80 {print $11, $3"%"}')
if [ -n "$high_cpu" ]; then
  echo ""
  echo "  WARNING : Proses dengan CPU sangat tinggi:"
  echo "$high_cpu" | while read line; do
    echo "            - $line"
  done
fi
