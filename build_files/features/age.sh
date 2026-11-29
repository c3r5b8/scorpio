#!/usr/bin/bash
set -euo pipefail

dnf5 install -y age

install -Dm755 /ctx/build_files/features/files/age/scorpio-age /usr/libexec/scorpio-age
install -Dm644 /ctx/build_files/features/files/age/scorpio-age.service /usr/lib/systemd/system/scorpio-age.service

systemctl enable scorpio-age.service
