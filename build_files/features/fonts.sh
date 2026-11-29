#!/usr/bin/bash
set -euo pipefail

mkdir -p /usr/share/fonts/firacode-nerd-font
curl -fsSL https://github.com/ryanoasis/nerd-fonts/releases/latest/download/FiraCode.tar.xz | tar -xJ -C /usr/share/fonts/firacode-nerd-font --wildcards '*.ttf'

mkdir -p /usr/share/fonts/mozilla-fira
curl -fsSL https://github.com/mozilla/Fira/archive/refs/heads/master.tar.gz | tar -xz -C /usr/share/fonts/mozilla-fira --strip-components=2 Fira-master/ttf

install -Dm644 /ctx/build_files/features/files/fonts/fonts.conf /usr/share/scorpio/chezmoi/dot_config/fontconfig/fonts.conf
