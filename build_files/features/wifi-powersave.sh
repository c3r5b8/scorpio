#!/usr/bin/bash
set -euo pipefail

install -Dm644 /ctx/build_files/features/files/wifi-powersave/98_wifi_powersave.conf /etc/NetworkManager/conf.d/98_wifi_powersave.conf
