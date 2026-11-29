#!/usr/bin/bash
set -euo pipefail

dnf5 install -y chezmoi age

install -Dm755 /ctx/build_files/features/files/chezmoi/chezmoi-apply /usr/libexec/scorpio/chezmoi-apply
install -Dm644 /ctx/build_files/features/files/chezmoi/scorpio-chezmoi.service /usr/lib/systemd/user/scorpio-chezmoi.service
install -Dm644 /ctx/build_files/features/files/chezmoi/.chezmoi.yaml.tmpl /usr/share/scorpio/chezmoi/.chezmoi.yaml.tmpl
install -Dm644 /ctx/build_files/features/files/chezmoi/.chezmoiignore /usr/share/scorpio/chezmoi/.chezmoiignore

systemctl --global enable scorpio-chezmoi.service
