#!/usr/bin/bash
set -euo pipefail

curl -fsSL -o /etc/yum.repos.d/tailscale.repo https://pkgs.tailscale.com/stable/fedora/tailscale.repo
dnf5 install -y --setopt=install_weak_deps=False tailscale

systemctl enable tailscaled.service
