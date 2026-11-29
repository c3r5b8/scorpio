#!/usr/bin/bash
set -euo pipefail

install -Dm644 /ctx/build_files/features/files/sargas/public.xml /etc/firewalld/zones/public.xml

bash /ctx/build_files/features/homelab.sh
bash /ctx/build_files/features/cleanup.sh
