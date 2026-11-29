#!/usr/bin/bash
set -euo pipefail

dnf5 install -y --setopt=install_weak_deps=False xdg-user-dirs

install -Dm644 /ctx/build_files/features/files/userdirs/user-dirs.dirs /usr/share/scorpio/chezmoi/dot_config/user-dirs.dirs
install -Dm644 /ctx/build_files/features/files/userdirs/user-dirs.defaults /etc/xdg/user-dirs.defaults
install -Dm644 /ctx/build_files/features/files/userdirs/run_onchange_after_setup_userdirs.sh.tmpl /usr/share/scorpio/chezmoi/.chezmoiscripts/run_onchange_after_setup_userdirs.sh.tmpl
for dir in dev documents downloads music pictures public templates videos; do
    install -Dm644 "/ctx/build_files/features/files/userdirs/$dir.directory" "/usr/share/scorpio/chezmoi/$dir/private_dot_directory"
done
