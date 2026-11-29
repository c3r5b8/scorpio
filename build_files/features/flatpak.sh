#!/usr/bin/bash
set -euo pipefail

dnf5 install -y flatpak

install -Dm755 /ctx/build_files/features/files/flatpak/flatpak-setup /usr/libexec/scorpio/flatpak-setup
install -Dm644 /ctx/build_files/features/files/flatpak/scorpio-flatpak.service /usr/lib/systemd/user/scorpio-flatpak.service
install -Dm644 /ctx/build_files/features/files/flatpak/flatpaks.yaml /usr/share/scorpio/flatpaks.yaml
install -Dm644 /ctx/build_files/features/files/flatpak/md.obsidian.Obsidian /usr/share/scorpio/chezmoi/dot_local/share/flatpak/overrides/md.obsidian.Obsidian

systemctl --global enable scorpio-flatpak.service
