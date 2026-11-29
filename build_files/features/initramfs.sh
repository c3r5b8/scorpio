#!/usr/bin/bash
set -euo pipefail

kver=$(rpm -q --queryformat '%{evr}.%{arch}' kernel-core)
mkdir -p /var/roothome
DRACUT_NO_XATTR=1 dracut --force --reproducible --no-hostonly --kver "$kver" "/usr/lib/modules/$kver/initramfs.img"
