#!/bin/bash

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$DIR/config.cfg"

# warna
RED='\033[0;31m'
YELLOW='\033[1;33m'
GREEN='\033[0;32m'
CYAN='\033[0;36m'
BOLD='\033[1m'
NC='\033[0m'

echo -e "${BOLD}================================${NC}"
echo -e "${BOLD}   Pulsed${NC}"
echo -e "   $(date '+%d %B %Y %H:%M:%S')"
echo -e "${BOLD}================================${NC}"
echo ""

source "$DIR/modules/path.sh"
source "$DIR/modules/pkg.sh"
source "$DIR/modules/perm.sh"
source "$DIR/modules/disk.sh"
source "$DIR/modules/service.sh"

echo ""
echo -e "${BOLD}================================${NC}"
echo -e "${BOLD}   Scan selesai.${NC}"
echo -e "${BOLD}================================${NC}"
echo ""

echo -ne "${CYAN}Jalankan auto-fix? [y/N] ${NC}"
read confirm
if [ "$confirm" = "y" ] || [ "$confirm" = "Y" ]; then
  source "$DIR/fixer.sh"
else
  echo "Auto-fix dilewati."
fi

echo ""
echo -e "${CYAN}Menyimpan log...${NC}"
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
LOG_FILE="$DIR/logs/health_$TIMESTAMP.log"
./report.sh > "$LOG_FILE" 2>&1
echo -e "${GREEN}Log disimpan di: $LOG_FILE${NC}"
