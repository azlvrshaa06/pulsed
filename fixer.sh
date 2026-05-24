#!/bin/bash

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$DIR/config.cfg"

echo ""
echo "================================"
echo "   Auto-Fix Mode"
echo "================================"
echo ""

# ── FIX 1: Package yang hilang ──
echo "[ Fix Package ]"
for pkg in "${REQUIRED_PACKAGES[@]}"; do
  if ! command -v "$pkg" &> /dev/null; then
    echo "  Menginstall $pkg..."
    sudo apt install -y "$pkg"
    if command -v "$pkg" &> /dev/null; then
      echo "  OK: $pkg berhasil diinstall"
    else
      echo "  GAGAL: $pkg tidak bisa diinstall"
    fi
  else
    echo "  OK: $pkg sudah ada, skip"
  fi
done

echo ""

# ── FIX 2: Permission file penting ──
echo "[ Fix Permission ]"

fix_perm() {
  local file=$1
  local expected=$2
  local desc=$3

  if [ ! -e "$file" ]; then
    echo "  SKIP: $file tidak ditemukan"
    return
  fi

  actual=$(stat -c "%a" "$file")
  if [ "$actual" != "$expected" ]; then
    chmod "$expected" "$file"
    echo "  FIXED: $file $actual -> $expected ($desc)"
  else
    echo "  OK   : $file sudah $expected, skip"
  fi
}

fix_perm "$HOME/.bashrc" "644" "file konfigurasi shell"
fix_perm "$HOME/.profile" "644" "file profile user"

if [ -d "$HOME/.ssh" ]; then
  fix_perm "$HOME/.ssh" "700" "folder SSH"
  for keyfile in "$HOME/.ssh"/*; do
    if [ -f "$keyfile" ]; then
      fix_perm "$keyfile" "600" "SSH key"
    fi
  done
fi

echo ""

# ── FIX 3: PATH entry yang tidak valid ──
echo "[ Fix PATH ]"
invalid=$(echo $PATH | tr ':' '\n' | while read entry; do
  if [ ! -d "$entry" ]; then
    echo "$entry"
  fi
done)

if [ -n "$invalid" ]; then
  echo "  PATH entry tidak valid ditemukan:"
  echo "$invalid" | while read line; do
    echo "    - $line"
  done
  echo ""
  read -p "  Hapus entry tidak valid dari PATH sesi ini? [y/N] " confirm
  if [ "$confirm" = "y" ] || [ "$confirm" = "Y" ]; then
    CLEAN_PATH=$(echo $PATH | tr ':' '\n' | while read entry; do
      [ -d "$entry" ] && echo "$entry"
    done | paste -sd ':')
    export PATH="$CLEAN_PATH"
    echo "  OK: PATH sudah dibersihkan untuk sesi ini"
    echo "  INFO: Untuk permanen, edit ~/.bashrc secara manual"
  fi
else
  echo "  OK: Semua PATH entry valid"
fi

echo ""
echo "================================"
echo "   Auto-Fix selesai."
echo "================================"
