#!/usr/bin/bash
set -euo pipefail

dnf5 install -y tuned-ppd

install -Dm644 /ctx/build_files/features/files/tuned/scorpio-tuned.conf /usr/lib/tmpfiles.d/scorpio-tuned.conf

systemctl enable tuned.service tuned-ppd.service
