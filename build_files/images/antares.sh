#!/usr/bin/bash
set -euo pipefail

bash /ctx/build_files/features/amd.sh
bash /ctx/build_files/features/randmac.sh
bash /ctx/build_files/features/games.sh
bash /ctx/build_files/features/libvirt.sh
bash /ctx/build_files/features/sunshine.sh
bash /ctx/build_files/features/cleanup.sh
