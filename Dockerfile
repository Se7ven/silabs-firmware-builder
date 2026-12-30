# Reuse the previous builder image because the Silabs download endpoints
# currently return HTTP 403 to Docker/CI. It contains Commander, SLC CLI,
# the GCC toolchain and ZAP; only the Simplicity SDK is replaced here.
FROM ghcr.io/se7ven/silabs-firmware-builder:27b92fe64f4a6d22

USER root
RUN set -eux \
    && rm -rf /simplicity_sdk_2025.6.1 \
    && curl -fL -o /tmp/simplicity_sdk_2025.6.3.zip \
       https://github.com/SiliconLabs/simplicity_sdk/releases/download/v2025.6.3/simplicity-sdk.zip \
    && unzip -q -d /simplicity_sdk_2025.6.3 /tmp/simplicity_sdk_2025.6.3.zip \
    && rm /tmp/simplicity_sdk_2025.6.3.zip \
    && mkdir -p /build \
    && chown -R ubuntu:ubuntu /simplicity_sdk_2025.6.3 /build

USER ubuntu
WORKDIR /build
