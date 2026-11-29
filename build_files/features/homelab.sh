#!/usr/bin/bash
set -euo pipefail

cp -r /ctx/build_files/features/files/homelab/usr/. /usr/

ln -sf ../run/systemd/resolve/resolv.conf /etc/resolv.conf

systemctl enable var-mnt-media.mount
systemctl --global enable podman.socket podman-auto-update.timer traefik-http.socket traefik-https.socket
systemctl --global add-wants default.target scorpio-chezmoi.service
