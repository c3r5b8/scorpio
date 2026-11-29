#!/usr/bin/bash
set -euo pipefail
cd "$(dirname "$0")/.."

HOST="$1"

just iso "$HOST"

ISO=$(find "installer/output/${HOST}" -name "*.iso" -type f | head -1)

sudo virsh destroy "scorpio-${HOST}-test" 2>/dev/null || true
sudo virsh undefine "scorpio-${HOST}-test" --nvram --remove-all-storage 2>/dev/null || true

sudo virt-install \
    --name "scorpio-${HOST}-test" \
    --memory 8192 \
    --vcpus 4 \
    --disk size=40,format=qcow2 \
    --network user \
    --os-variant fedora-unknown \
    --cdrom "$ISO" \
    --graphics spice \
    --video virtio \
    --boot uefi \
    --noautoconsole
