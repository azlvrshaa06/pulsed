#!/bin/bash

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$DIR/config.cfg"

echo "================================"
echo "   Pulsed"
echo "   Tanggal: $(date '+%d %B %Y %H:%M:%S')"
echo "================================"
echo ""

source "$DIR/modules/path.sh"
source "$DIR/modules/pkg.sh"
source "$DIR/modules/perm.sh"
source "$DIR/modules/disk.sh"
source "$DIR/modules/service.sh"

echo ""
echo "================================"
echo "   Scan selesai."
echo "================================"
echo ""

read -p "Jalankan auto-fix? [y/N] " confirm
if [ "$confirm" = "y" ] || [ "$confirm" = "Y" ]; then
  source "$DIR/fixer.sh"
else
  echo "Auto-fix dilewati."
fi

echo ""
echo "Menyimpan log..."
LOG_DIR="$DIR/logs"
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
LOG_FILE="$LOG_DIR/health_$TIMESTAMP.log"
./report.sh > "$LOG_FILE" 2>&1
echo "Log disimpan di: $LOG_FILE"
