# Pulsed — DevEnv Health Checker

Tool diagnostik otomatis untuk memeriksa kondisi lingkungan pengembangan Linux di WSL, mendeteksi masalah, dan memperbaikinya secara interaktif dalam satu command.

---

## Anggota Kelompok

| Nama | NIM | Peran |
|------|-----|-------|
| Azalia Varsha Jeselyn Putri Legowo | 2802519902 | Modul path.sh, disk.sh, report.sh |
| Julius Lim Khan | 2802527381 | Modul pkg.sh, perm.sh, service.sh, fixer.sh |

---

## Linux Environment

- OS: Ubuntu 24.04 LTS
- Platform: Windows Subsystem for Linux 2 (WSL2)
- Shell: Bash 5.1+

---

## Required Packages

| Package | Fungsi |
|---------|--------|
| git | Version control |
| curl | Transfer data |
| python3 | Scripting tambahan |
| gcc | C compiler |
| make | Build tool |

---

## Installation

1. Clone repository:

git clone https://github.com/username/pulsed.git
cd pulsed

2. Beri izin eksekusi:

chmod +x main.sh fixer.sh report.sh pulsed
chmod +x modules/*.sh

3. Install command global:

sudo cp pulsed /usr/local/bin/pulsed

---

## How to Run

Dari mana saja setelah install global:

pulsed

Atau dari dalam folder project:

./main.sh

---

## Example Usage

================================
   Pulsed
   24 May 2026 18:29:43
================================

[ Cek PATH ]
  OK      : /usr/bin ditemukan di PATH
  WARNING : /snap/bin tidak exist

[ Cek Package ]
  OK      : git (git version 2.43.0)
  CRITICAL: gcc tidak ditemukan

[ Cek Disk & Memori ]
  CRITICAL: /mnt/c penuh 96% (limit 90%)
  OK      : Memori bebas cukup (6246 MB)

[ Cek Proses ]
  OK      : Tidak ada zombie process

================================
   Scan selesai.
================================

Jalankan auto-fix? [y/N]

Ketik y untuk auto-fix, n untuk skip.
Log otomatis tersimpan di folder logs/

---

## Struktur Project

pulsed/
├── main.sh          # entry point utama
├── fixer.sh         # auto-fix masalah
├── report.sh        # simpan hasil ke log
├── config.cfg       # konfigurasi threshold
├── pulsed           # command wrapper
├── modules/
│   ├── path.sh      # cek PATH environment
│   ├── pkg.sh       # cek package
│   ├── perm.sh      # cek permission file
│   ├── disk.sh      # cek disk dan memori
│   └── service.sh   # cek proses
└── logs/            # hasil scan tersimpan di sini

---

## Konfigurasi

Edit config.cfg untuk menyesuaikan threshold:

DISK_WARN=80           # warning jika disk lebih dari 80%
DISK_CRIT=90           # critical jika disk lebih dari 90%
MEM_WARN=500           # warning jika memori bebas kurang dari 500 MB
REQUIRED_PACKAGES      # daftar package wajib
REQUIRED_PATHS         # daftar PATH wajib

---

## Troubleshooting

Permission denied saat jalankan script:
chmod +x main.sh fixer.sh report.sh modules/*.sh

Command pulsed tidak dikenali:
sudo cp pulsed /usr/local/bin/pulsed

Log tidak tersimpan:
mkdir -p ~/pulsed/logs

Package tidak terdeteksi padahal sudah terinstall:
echo $PATH
Pastikan /usr/bin dan /usr/local/bin ada di PATH.
