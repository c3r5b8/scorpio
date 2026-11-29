build image base="quay.io/fedora/fedora-bootc:latest":
    sudo podman build --build-arg BASE_IMAGE={{base}} --build-arg IMAGE={{image}} -t localhost/scorpio-{{image}}:latest .

chunk image:
    sudo podman run --rm --log-driver=none --mount=type=image,src=localhost/scorpio-{{image}}:latest,dst=/chunkah \
        -e CHUNKAH_CONFIG_STR="$(sudo podman inspect localhost/scorpio-{{image}}:latest)" \
        quay.io/coreos/chunkah:v0.7.1 build --prune /sysroot/ --max-layers 256 \
        --label ostree.commit- --label ostree.final-diffid- --label rpmostree.inputhash- \
        -t localhost/scorpio-{{image}}:latest | sudo podman load

base: (build "base")
desktop: base (build "desktop" "localhost/scorpio-base")
sargas: base (build "sargas" "localhost/scorpio-base") (chunk "sargas")
antares: desktop (build "antares" "localhost/scorpio-desktop") (chunk "antares")
shaula: desktop (build "shaula" "localhost/scorpio-desktop") (chunk "shaula")
acrab: desktop (build "acrab" "localhost/scorpio-desktop") (chunk "acrab")

iso image:
    just {{image}}
    sudo podman build --build-arg PAYLOAD_REF=localhost/scorpio-{{image}}:latest --build-arg TARGET_REF=localhost/scorpio-{{image}}:latest -t localhost/scorpio-installer-{{image}} installer
    sudo rm -rf installer/output/{{image}}
    sudo mkdir -p installer/output/{{image}}
    sudo podman run --rm --privileged \
        --security-opt label=type:unconfined_t \
        -v ./installer/output/{{image}}:/output \
        -v /var/lib/containers/storage:/var/lib/containers/storage \
        ghcr.io/osbuild/image-builder-cli:latest \
        build \
        --output-dir /output \
        --bootc-ref localhost/scorpio-installer-{{image}} \
        --bootc-installer-payload-ref localhost/scorpio-{{image}}:latest \
        --bootc-default-fs btrfs \
        generic-iso
