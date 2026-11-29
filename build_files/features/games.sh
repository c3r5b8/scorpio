#!/usr/bin/bash
set -euo pipefail

install -Dm644 /ctx/build_files/features/files/games/var-mnt-games.mount /usr/lib/systemd/system/var-mnt-games.mount

systemctl enable var-mnt-games.mount
