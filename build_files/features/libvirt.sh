#!/usr/bin/bash
set -euo pipefail

dnf5 install -y libvirt virt-manager qemu-kvm

mkdir -p /usr/lib/scorpio/user-groups.d
echo libvirt > /usr/lib/scorpio/user-groups.d/libvirt.list
