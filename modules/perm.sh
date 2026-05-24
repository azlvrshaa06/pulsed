#!/bin/bash

RED='\033[0;31m'
YELLOW='\033[1;33m'
GREEN='\033[0;32m'
BOLD='\033[1m'
NC='\033[0m'

echo ""
echo -e "${BOLD}[ Cek Permission ]${NC}"

check_perm() {
  local file=$1
  local expected=$2
  local desc=$3

  if [ ! -e "$file" ]; then
    echo -e "  ${YELLOW}WARNING ${NC}: $file tidak ditemukan (skip)"
    return
  fi

  actual=$(stat -c "%a" "$file")
  if [ "$actual" != "$expected" ]; then
    echo -e "  ${YELLOW}WARNING ${NC}: $file permission $actual (seharusnya $expected) - $desc"
  else
    echo -e "  ${GREEN}OK      ${NC}: $file ($actual) - $desc"
  fi
}

check_perm "$HOME/.bashrc" "644" "file konfigurasi shell"
check_perm "$HOME/.profile" "644" "file profile user"

if [ -d "$HOME/.ssh" ]; then
  check_perm "$HOME/.ssh" "700" "folder SSH harus private"
  for keyfile in "$HOME/.ssh"/*; do
    if [ -f "$keyfile" ]; then
      check_perm "$keyfile" "600" "file SSH key"
    fi
  done
else
  echo -e "  ${GREEN}OK      ${NC}: Folder .ssh tidak ada (tidak dipakai)"
fi

home_perm=$(stat -c "%a" "$HOME")
if [ "$home_perm" != "755" ] && [ "$home_perm" != "750" ]; then
  echo -e "  ${YELLOW}WARNING ${NC}: Folder home permission $home_perm (tidak biasa)"
else
  echo -e "  ${GREEN}OK      ${NC}: Folder home ($home_perm)"
fi
