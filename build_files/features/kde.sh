#!/usr/bin/bash
set -euo pipefail

dnf5 copr enable -y birkch/Koi
dnf5 copr enable -y peterwu/rendezvous

dnf5 install -y \
    --exclude=akonadi-server,akonadi-server-mysql,akregator,kaddressbook,kleopatra,kmail,kontact,korganizer \
    --exclude=digikam,dragon,k3b,kamera,kamoso,kmouth,kpat,krusader,ktorrent,neochat,qrca \
    --exclude=abrt-desktop,PackageKit-command-not-found,PackageKit-gstreamer-plugin,fedora-workstation-repositories,kio-gdrive \
    --exclude=plasma-discover,plasma-discover-libs,plasma-discover-notifier,plasma-discover-packagekit,plasma-discover-offline-updates,plasma-discover-flatpak,plasma-discover-kns,plasma-discover-rpm-ostree,plasma-discover-snap,plasma-welcome \
    --exclude=hyperv-daemons,open-vm-tools-desktop,virtualbox-guest-additions \
    --exclude=sssd-client,sssd-common,sssd-kcm,sssd-krb5-common,sssd-nfs-idmap,sssd-proxy \
    --exclude=nfs-utils,nfs-client-utils,nfs-common-utils,nfsv3-client-utils,nfsv4-client-utils \
    --exclude=wine,wine-core,wine-dxvk,wine-mono,glibc-all-langpacks \
    @kde-desktop-environment \
    kate elisa-player gwenview kcalc kmahjongg kmines kolourpaint okular skanpage \
    Koi bibata-cursor-themes papirus-icon-theme

repo=https://github.com/VorpalBlade/chezmoi_modify_manager
ver=$(curl -fsSLI -o /dev/null -w '%{url_effective}' "$repo/releases/latest")
ver=${ver##*/}
curl -fsSL "$repo/releases/download/$ver/chezmoi_modify_manager-$ver-x86_64-unknown-linux-gnu.tar.gz" | tar -xz -C /tmp chezmoi_modify_manager
install -Dm755 /tmp/chezmoi_modify_manager /usr/bin/chezmoi_modify_manager

mkdir -p /usr/share/kwin/scripts/krohnkite
unzip -q /ctx/build_files/features/files/kde/krohnkite.kwinscript -d /usr/share/kwin/scripts/krohnkite

curl -fsSL -o /usr/bin/papirus-folders https://raw.githubusercontent.com/PapirusDevelopmentTeam/papirus-folders/master/papirus-folders
chmod 0755 /usr/bin/papirus-folders
papirus-folders -C green --theme Papirus
rm -rf /var/lib/papirus-folders

touch /etc/plasma-setup-done
install -Dm644 /ctx/build_files/features/files/kde/10-plymouth.toml /usr/lib/bootc/kargs.d/10-plymouth.toml
systemctl set-default graphical.target
systemctl enable plasmalogin.service

cp -r /ctx/build_files/features/files/kde/chezmoi/. /usr/share/scorpio/chezmoi/
install -Dm644 /ctx/build_files/features/files/kde/kglobalshortcutsrc /usr/share/scorpio/kglobalshortcutsrc
install -Dm755 /ctx/build_files/features/files/kde/kglobalshortcuts-apply /usr/libexec/scorpio/kglobalshortcuts-apply
install -Dm644 /ctx/build_files/features/files/kde/scorpio-kglobalshortcuts.service /usr/lib/systemd/user/scorpio-kglobalshortcuts.service
systemctl --global enable scorpio-kglobalshortcuts.service
