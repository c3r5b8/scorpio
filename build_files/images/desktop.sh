#!/usr/bin/bash
set -euo pipefail

bash /ctx/build_files/features/kde.sh
bash /ctx/build_files/features/tuned.sh
bash /ctx/build_files/features/autologin.sh
bash /ctx/build_files/features/fonts.sh
bash /ctx/build_files/features/apps.sh
bash /ctx/build_files/features/firefox.sh
bash /ctx/build_files/features/gaming.sh
bash /ctx/build_files/features/flatpak.sh
bash /ctx/build_files/features/usergroups.sh
bash /ctx/build_files/features/initramfs.sh
bash /ctx/build_files/features/cleanup.sh
