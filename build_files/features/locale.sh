#!/usr/bin/env bash
set -euo pipefail

cat > /usr/share/factory/etc/locale.conf <<'EOF'
LANG="en_US.UTF-8"
LC_TIME="en_IE.UTF-8"
EOF
ln -sf /usr/share/factory/etc/locale.conf /etc/locale.conf
echo 'L+ /etc/locale.conf - - - - /usr/share/factory/etc/locale.conf' > /usr/lib/tmpfiles.d/zz-scorpio-locale.conf

echo "KEYMAP=us" > /etc/vconsole.conf

dnf5 install -y glibc-langpack-en

ln -sf ../usr/share/zoneinfo/Europe/Kyiv /etc/localtime
