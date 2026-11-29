#!/usr/bin/bash
set -euo pipefail

bash /ctx/build_files/features/intel.sh
bash /ctx/build_files/features/wifi-powersave.sh

dnf5 install -y /ctx/build_files/features/files/shaula/intel-ish-firmware-0.1.rpm
install -Dm644 /ctx/build_files/features/files/shaula/90-scorpio-ish.conf /usr/lib/dracut/dracut.conf.d/90-scorpio-ish.conf

bash /ctx/build_files/features/randmac.sh
bash /ctx/build_files/features/initramfs.sh
bash /ctx/build_files/features/cleanup.sh
