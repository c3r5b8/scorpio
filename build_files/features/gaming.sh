#!/usr/bin/bash
set -euo pipefail

dnf5 copr enable -y atim/heroic-games-launcher

dnf5 install -y --exclude=wine,wine-core,wine-dxvk,wine-mono steam steam-devices heroic-games-launcher-bin
