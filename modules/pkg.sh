#!/bin/bash

echo "[ Cek Package ]"

for pkg in "${REQUIRED_PACKAGES[@]}"; do
  if command -v "$pkg" &> /dev/null; then
    version=$(${pkg} --version 2>&1 | head -1)
    echo "  OK      : $pkg ($version)"
  else
    echo "  CRITICAL: $pkg tidak ditemukan"
  fi
done
