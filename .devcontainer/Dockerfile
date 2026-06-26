# Yi Hack firmware build environment (amd64 / x86_64 host).
# Platform is set in devcontainer.json (linux/amd64) for Apple Silicon + Rosetta.
FROM mcr.microsoft.com/devcontainers/base:bookworm

RUN export DEBIAN_FRONTEND=noninteractive \
 && apt-get update \
 && apt-get install -y --no-install-recommends \
    git wget unzip curl bzip2 file rsync cmake pkg-config \
    build-essential libtool bison bisonc++ libbison-dev \
    autoconf autotools-dev automake libssl-dev zlib1g-dev libzzip-dev \
    flex libfl-dev qemu-user-static libxml2-utils yui-compressor \
 && apt-get clean \
 && rm -rf /var/lib/apt/lists/*

RUN git clone --depth 1 https://github.com/lindenis-org/lindenis-v536-prebuilt \
 && mkdir -p /opt/yi/toolchain-sunxi-musl \
 && cp -r lindenis-v536-prebuilt/gcc/linux-x86/arm/toolchain-sunxi-musl/toolchain /opt/yi/toolchain-sunxi-musl/ \
 && rm -rf lindenis-v536-prebuilt
