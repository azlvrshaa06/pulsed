#!/bin/bash

echo ""
echo "[ Cek Permission ]"

# fungsi cek permission
check_perm() {
  local file=$1
  local expected=$2
  local desc=$3

  if [ ! -e "$file" ]; then
    echo "  WARNING : $file tidak ditemukan (skip)"
    return
  fi

  actual=$(stat -c "%a" "$file")
  if [ "$actual" != "$expected" ]; then
    echo "  WARNING : $file permission $actual (seharusnya $expected) - $desc"
  else
    echo "  OK      : $file ($actual) - $desc"
  fi
}

# cek file-file penting
check_perm "$HOME/.bashrc" "644" "file konfigurasi shell"
check_perm "$HOME/.profile" "644" "file profile user"

# cek folder .ssh kalau ada
if [ -d "$HOME/.ssh" ]; then
  check_perm "$HOME/.ssh" "700" "folder SSH harus private"
  for keyfile in "$HOME/.ssh"/*; do
    if [ -f "$keyfile" ]; then
      check_perm "$keyfile" "600" "file SSH key"
    fi
  done
else
  echo "  OK      : Folder .ssh tidak ada (tidak dipakai)"
fi

# cek permission folder home
home_perm=$(stat -c "%a" "$HOME")
if [ "$home_perm" != "755" ] && [ "$home_perm" != "750" ]; then
  echo "  WARNING : Folder home permission $home_perm (tidak biasa)"
else
  echo "  OK      : Folder home ($home_perm)"
fi
