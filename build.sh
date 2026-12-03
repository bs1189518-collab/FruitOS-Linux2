#!/bin/bash
# Gera fruitos-linux-amd64.iso (Debian 12 + XFCE + Firefox). Precisa de internet e ~15 GB livres.
#   sudo ./build.sh            -> num Debian/Ubuntu (ou WSL2 com systemd)
#   ./build.sh --docker        -> usa Docker (container privilegiado), sem instalar nada no PC
set -euo pipefail
cd "$(dirname "$0")"

if [ "${1:-}" = "--docker" ]; then
  exec docker run --rm --privileged -v "$PWD":/work -w /work debian:bookworm \
       bash -c 'apt-get update && apt-get install -y sudo && ./build.sh --no-ask'
fi

[ "$(id -u)" = 0 ] || { echo "Rode como root:  sudo ./build.sh"; exit 1; }

if ! command -v lb >/dev/null; then
  apt-get update
  apt-get install -y live-build debootstrap squashfs-tools xorriso mtools dosfstools \
                     grub-pc-bin grub-efi-amd64-bin isolinux syslinux syslinux-common
fi

lb clean --purge >/dev/null 2>&1 || true
lb config
lb build
iso="$(ls -1 *.iso 2>/dev/null | head -1)"
[ -n "$iso" ] || { echo "ERRO: a ISO nao foi gerada. Veja build.log"; exit 1; }
mv "$iso" fruitos-linux-amd64.iso
echo "Pronta: $PWD/fruitos-linux-amd64.iso"
echo "Teste:  qemu-system-x86_64 -enable-kvm -m 3G -cdrom fruitos-linux-amd64.iso -nic user -vga virtio"
