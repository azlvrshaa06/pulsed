#!/bin/bash

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$DIR/config.cfg"

echo "================================"
echo "   Pulsed "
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
