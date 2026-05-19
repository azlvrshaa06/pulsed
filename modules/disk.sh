#!/bin/bash

echo ""
echo "[ Cek Disk & Memori ]"

# cek disk usage per partisi
echo ""
echo "  Penggunaan Disk:"
df -h | awk 'NR>1 {
  gsub(/%/, "", $5)
  usage = int($5)
  if (usage >= DISK_CRIT+0)
    print "  CRITICAL: " $6 " penuh " $5 "% (limit " DISK_CRIT "%)"
  else if (usage >= DISK_WARN+0)
    print "  WARNING : " $6 " penuh " $5 "% (limit " DISK_WARN "%)"
  else
    print "  OK      : " $6 " - " $5 "% terpakai"
}' DISK_WARN="$DISK_WARN" DISK_CRIT="$DISK_CRIT"

# cek memori
echo ""
echo "  Penggunaan Memori:"
mem_free=$(free -m | awk 'NR==2 {print $4}')
mem_total=$(free -m | awk 'NR==2 {print $2}')
mem_used=$(free -m | awk 'NR==2 {print $3}')

echo "  Total : ${mem_total} MB"
echo "  Dipakai: ${mem_used} MB"
echo "  Bebas : ${mem_free} MB"

if [ "$mem_free" -lt "$MEM_WARN" ]; then
  echo "  WARNING : Memori bebas tinggal ${mem_free} MB"
else
  echo "  OK      : Memori bebas cukup (${mem_free} MB)"
fi
