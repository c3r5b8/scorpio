ARG BASE_IMAGE=quay.io/fedora/fedora-bootc:latest

FROM scratch AS ctx
COPY build_files /build_files

FROM ${BASE_IMAGE}
ARG IMAGE=base

RUN --mount=type=bind,from=ctx,source=/,target=/ctx \
    --mount=type=cache,dst=/var/cache \
    --mount=type=cache,dst=/var/log \
    --mount=type=tmpfs,dst=/tmp \
    bash /ctx/build_files/images/${IMAGE}.sh

RUN bootc container lint
