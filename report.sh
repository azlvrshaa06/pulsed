#!/bin/bash

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LOG_DIR="$DIR/logs"
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
LOG_FILE="$LOG_DIR/health_$TIMESTAMP.log"

# simpan output ke log file
{
  echo "================================"
  echo "   DevEnv Health Checker"
  echo "   Tanggal: $(date '+%d %B %Y %H:%M:%S')"
  echo "================================"
  echo ""

  source "$DIR/config.cfg"
  source "$DIR/modules/path.sh"
  source "$DIR/modules/pkg.sh"
  source "$DIR/modules/perm.sh"
  source "$DIR/modules/disk.sh"
  source "$DIR/modules/service.sh"

  echo ""
  echo "================================"
  echo "   Scan selesai."
  echo "================================"
} | tee "$LOG_FILE"

echo ""
echo "Log disimpan di: $LOG_FILE"
