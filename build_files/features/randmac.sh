#!/usr/bin/bash
set -euo pipefail

install -Dm644 /ctx/build_files/features/files/randmac/99_rand_mac.conf /etc/NetworkManager/conf.d/99_rand_mac.conf
