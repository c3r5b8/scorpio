#!/usr/bin/bash
set -euo pipefail

dnf5 install -y --setopt=install_weak_deps=False neovim

mkdir -p /usr/share/scorpio/chezmoi/dot_config
cp -r /ctx/build_files/features/files/nvim /usr/share/scorpio/chezmoi/dot_config/nvim
