#!/usr/bin/env bash
set -euo pipefail

df -h /
sudo docker image prune -af || true
sudo systemctl stop docker docker.socket || true
sudo rm -rf \
    /usr/share/dotnet /usr/local/lib/android /opt/ghc /usr/local/.ghcup \
    /opt/hostedtoolcache /usr/local/share/boost /usr/local/share/powershell \
    /usr/local/share/chromium /usr/local/lib/node_modules /usr/share/swift \
    /usr/local/julia* /usr/share/miniconda /opt/az /opt/microsoft \
    /opt/google /usr/lib/jvm /var/lib/docker /usr/local/aws-cli \
    /usr/local/bin/* /usr/share/az_* /etc/skel/.cargo /home/runner/.rustup
sudo apt-get -y purge 'dotnet-*' 'temurin-*' 'mysql*' 'postgresql*' \
    'google-chrome-*' 'microsoft-edge-*' firefox 'azure-cli' 'llvm-*' \
    'php*' 'mono-*' snapd >/dev/null 2>&1 || true
sudo apt-get -y autoremove >/dev/null 2>&1 || true
sudo swapoff -a && sudo rm -f /mnt/swapfile || true
df -h /
