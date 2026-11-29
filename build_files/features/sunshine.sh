#!/usr/bin/bash
set -euo pipefail

curl -fsSL -o /tmp/Sunshine.rpm \
    https://github.com/SunshineStream/Sunshine/releases/download/v2026.914.233613/Sunshine-2026.914.233613-1.fc45.x86_64.rpm

dnf5 install -y /tmp/Sunshine.rpm krfb kscreen

install -Dm755 /ctx/build_files/features/files/sunshine/sunshine-virtual-output /usr/bin/sunshine-virtual-output
install -Dm644 /ctx/build_files/features/files/sunshine/sunshine.conf /usr/share/scorpio/sunshine/sunshine.conf
install -Dm644 /ctx/build_files/features/files/sunshine/apps.json /usr/share/scorpio/sunshine/apps.json
install -Dm644 /ctx/build_files/features/files/sunshine/override.conf /usr/lib/systemd/user/app-dev.lizardbyte.app.Sunshine.service.d/override.conf
install -Dm644 /ctx/build_files/features/files/sunshine/sunshine.xml /usr/lib/firewalld/services/sunshine.xml

firewall-offline-cmd --zone=public --add-service=sunshine

systemctl --global enable app-dev.lizardbyte.app.Sunshine.service
