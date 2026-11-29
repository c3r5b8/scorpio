#!/usr/bin/bash
set -euo pipefail

install -Dm644 /ctx/build_files/features/files/autologin/autologin.conf /etc/plasmalogin.conf.d/autologin.conf
install -Dm644 /ctx/build_files/features/files/autologin/kscreenlockerrc /etc/xdg/kscreenlockerrc
