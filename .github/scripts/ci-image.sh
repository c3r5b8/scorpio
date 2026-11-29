#!/usr/bin/env bash
set -euo pipefail

image=$1
base=$2
local=localhost/scorpio-$image:latest
ref=$GHCR-$image:$GITHUB_RUN_ID

echo "$GITHUB_TOKEN" | sudo podman login ghcr.io -u "$GITHUB_ACTOR" --password-stdin

sudo podman build --build-arg BASE_IMAGE="$base" --build-arg IMAGE="$image" -t "$local" .

case $image in
antares | acrab | shaula | sargas)
    sudo podman run --rm --log-driver=none --mount=type=image,src="$local",dst=/chunkah \
        -e CHUNKAH_CONFIG_STR="$(sudo podman inspect "$local")" \
        quay.io/coreos/chunkah:v0.7.1 build --prune /sysroot/ --max-layers 256 \
        --label ostree.commit- --label ostree.final-diffid- --label rpmostree.inputhash- \
        -t "$local" | sudo podman load
    ;;
esac

sudo podman tag "$local" "$ref"
sudo podman push --compression-format=zstd --compression-level=3 --force-compression \
    --digestfile "/tmp/$image.digest" "$ref"
echo "image=$GHCR-$image@$(cat "/tmp/$image.digest")" >>"$GITHUB_OUTPUT"
