#!/usr/bin/bash
set -euo pipefail

rpm -qa --queryformat '%{NAME}\n' \
    sssd-ad sssd-client sssd-common sssd-common-pac sssd-ipa sssd-kcm sssd-krb5 sssd-krb5-common sssd-ldap sssd-nfs-idmap sssd-proxy \
    nfs-client-utils nfs-common-utils nfs-utils nfsv3-client-utils nfsv4-client-utils \
    clevis clevis-dracut clevis-luks clevis-pin-tpm2 clevis-systemd \
    qemu-user-static-alpha qemu-user-static-arm qemu-user-static-hexagon qemu-user-static-hppa qemu-user-static-loongarch64 \
    qemu-user-static-m68k qemu-user-static-microblaze qemu-user-static-mips qemu-user-static-or1k qemu-user-static-ppc \
    qemu-user-static-riscv qemu-user-static-s390x qemu-user-static-sh4 qemu-user-static-sparc qemu-user-static-x86 qemu-user-static-xtensa \
    python3-boto3 python3-botocore python3-s3transfer \
    sos kdump-utils makedumpfile \
    WALinuxAgent-udev \
    | xargs -r dnf5 remove -y

rm -f /usr/lib/dracut/dracut.conf.d/50-bootc-clevis.conf
