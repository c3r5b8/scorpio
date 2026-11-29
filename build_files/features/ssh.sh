#!/usr/bin/bash
set -euo pipefail

systemctl enable sshd.service

install -Dm644 /ctx/build_files/features/files/ssh/config /usr/share/scorpio/chezmoi/dot_ssh/config
install -Dm644 /ctx/build_files/features/files/ssh/authorized_keys /usr/share/scorpio/chezmoi/dot_ssh/authorized_keys
