#!/bin/bash
# Build the FruitOS Debian 12 live image. Requires root, network access and ~15 GB free.
set -euo pipefail
cd "$(dirname "$0")"

if [ "$(id -u)" -ne 0 ]; then
  echo "Run as root: sudo bash ./build.sh" >&2
  exit 1
fi

# Install the live-build host tools explicitly. Do not rely on the caller's image
# already containing a partial set of dependencies.
export DEBIAN_FRONTEND=noninteractive
apt-get update
apt-get install -y --no-install-recommends \
  live-build debootstrap squashfs-tools xorriso mtools dosfstools \
  grub-pc-bin grub-efi-amd64-bin isolinux syslinux-common \
  cpio rsync file ca-certificates

# Git checkouts may not preserve executable bits for live-build's auto scripts.
# Without an executable auto/config, live-build silently uses its defaults
# (Bullseye on the installed version) instead of FruitOS's Bookworm/amd64 config.
for script in auto/config auto/build auto/clean; do
  if [ -f "$script" ]; then
    chmod +x "$script"
  fi
done

output="$PWD/fruitos-linux-amd64.iso"
rm -f -- "$output"

lb clean --purge
lb config
lb build

# live-build versions may use different output names. Select the actual ISO,
# then validate it as an ISO image before publishing under FruitOS's stable name.
iso="$(find "$PWD" -maxdepth 2 -type f -name '*.iso' -size +1M \
  ! -path "$output" -print -quit)"
if [ -z "$iso" ]; then
  echo "ERROR: live-build completed without producing a non-empty ISO image." >&2
  echo "Inspect build.log and the live-build output above for the original failure." >&2
  exit 1
fi

if ! xorriso -indev "$iso" -toc >/dev/null 2>&1; then
  echo "ERROR: live-build output '$iso' is not a readable ISO image." >&2
  exit 1
fi

mv -- "$iso" "$output"
printf 'FruitOS ISO ready: %s (%s bytes)\n' "$output" "$(stat -c '%s' "$output")"
ls -lh -- "$output"
