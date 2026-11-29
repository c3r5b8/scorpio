#!/usr/bin/bash
set -euo pipefail

bash /ctx/build_files/features/locale.sh
bash /ctx/build_files/features/security.sh
bash /ctx/build_files/features/codecs.sh
bash /ctx/build_files/features/debloat.sh
bash /ctx/build_files/features/shell.sh
bash /ctx/build_files/features/nvim.sh
bash /ctx/build_files/features/git.sh
bash /ctx/build_files/features/dev.sh
bash /ctx/build_files/features/ssh.sh
bash /ctx/build_files/features/firewall.sh
bash /ctx/build_files/features/age.sh
bash /ctx/build_files/features/tailscale.sh
bash /ctx/build_files/features/userdirs.sh
bash /ctx/build_files/features/chezmoi.sh
bash /ctx/build_files/features/initramfs.sh
bash /ctx/build_files/features/cleanup.sh
