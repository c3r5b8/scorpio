#!/usr/bin/env bash

set -euo pipefail

mkdir -p /etc/sudoers.d/
echo "c3r5b8 ALL=(ALL:ALL) NOPASSWD: ALL" > /etc/sudoers.d/00_c3r5b8
chown root:root /etc/sudoers.d/00_c3r5b8
chmod 440 /etc/sudoers.d/00_c3r5b8
