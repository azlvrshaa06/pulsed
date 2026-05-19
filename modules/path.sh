#!/bin/bash

echo ""
echo "[ Cek PATH ]"

for dir in "${REQUIRED_PATHS[@]}"; do
  if [ -d "$dir" ]; then
    echo "  OK      : $dir ditemukan di PATH"
  else
    echo "  CRITICAL: $dir tidak ditemukan"
  fi
done

# cek duplikat di PATH
duplicates=$(echo $PATH | tr ':' '\n' | sort | uniq -d)
if [ -n "$duplicates" ]; then
  echo "  WARNING : Ada duplikat di PATH:"
  echo "$duplicates" | while read line; do
    echo "            - $line"
  done
else
  echo "  OK      : Tidak ada duplikat di PATH"
fi

# cek entry PATH yang direktorinya tidak exist
echo ""
echo "  Detail isi PATH:"
echo $PATH | tr ':' '\n' | while read entry; do
  if [ ! -d "$entry" ]; then
    echo "  WARNING : $entry tidak exist"
  else
    echo "  OK      : $entry"
  fi
done
