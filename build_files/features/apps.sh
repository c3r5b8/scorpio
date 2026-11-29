#!/usr/bin/bash
set -euo pipefail

dnf5 copr enable -y wojnilowicz/ungoogled-chromium

dnf5 install -y --exclude=libreoffice-emailmerge \
    gparted inkscape krita gimp qbittorrent sdrpp telegram-desktop thunderbird wireshark \
    moonlight-qt remmina krdc ungoogled-chromium \
    libreoffice-writer libreoffice-calc libreoffice-impress libreoffice-draw libreoffice-kf6 hunspell-uk

mkdir -p /usr/lib/scorpio/user-groups.d
echo wireshark > /usr/lib/scorpio/user-groups.d/wireshark.list

install -Dm644 /ctx/build_files/features/files/apps/thunderbird-user.js /usr/share/scorpio/chezmoi/dot_thunderbird/user.js
install -Dm644 /ctx/build_files/features/files/apps/run_after_setup_thunderbird.sh.tmpl /usr/share/scorpio/chezmoi/.chezmoiscripts/run_after_setup_thunderbird.sh.tmpl
for host in acrab antares sargas shaula; do
    install -Dm644 "/ctx/build_files/features/files/apps/remoteview-$host.desktop" "/usr/share/scorpio/chezmoi/dot_local/share/remoteview/private_$host.desktop"
done
