#!/usr/bin/bash
set -euo pipefail

dnf5 install -y --setopt=install_weak_deps=False git

install -Dm644 /ctx/build_files/features/files/git/gitconfig /usr/share/scorpio/chezmoi/dot_gitconfig
