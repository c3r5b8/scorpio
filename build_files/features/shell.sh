#!/usr/bin/bash
set -euo pipefail

dnf5 install -y dnf5-plugins
dnf5 copr enable -y atim/starship
dnf5 copr enable -y lihaohong/yazi

dnf5 install -y --setopt=install_weak_deps=False \
    fish starship yazi bat btop fastfetch fd-find fzf jq ripgrep tokei onefetch \
    nmap iperf3 nvtop p7zip unzip rclone android-tools

sed -i 's|^SHELL=.*|SHELL=/usr/bin/fish|' /etc/default/useradd

install -Dm644 /ctx/build_files/features/files/shell/config.fish /usr/share/scorpio/chezmoi/dot_config/fish/config.fish
install -Dm644 /ctx/build_files/features/files/shell/starship.toml /usr/share/scorpio/chezmoi/dot_config/starship.toml
install -Dm644 /ctx/build_files/features/files/shell/bat.config /usr/share/scorpio/chezmoi/dot_config/bat/config
install -Dm644 /ctx/build_files/features/files/shell/btop.conf /usr/share/scorpio/chezmoi/dot_config/btop/btop.conf
install -Dm644 /ctx/build_files/features/files/shell/btop-dark.theme /usr/share/scorpio/chezmoi/dot_config/btop/themes/dark.theme
install -Dm644 /ctx/build_files/features/files/shell/btop-light.theme /usr/share/scorpio/chezmoi/dot_config/btop/themes/light.theme
