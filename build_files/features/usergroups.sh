#!/usr/bin/bash
set -euo pipefail

install -Dm755 /ctx/build_files/features/files/usergroups/user-groups /usr/libexec/scorpio/user-groups
install -Dm644 /ctx/build_files/features/files/usergroups/scorpio-user-groups.service /usr/lib/systemd/system/scorpio-user-groups.service

systemctl enable scorpio-user-groups.service
