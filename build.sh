#!/usr/bin/env bash
set -euo pipefail

WORKSPACE="$HOME/Dev/personal/zmk-workspace"
CONFIG="$(cd "$(dirname "$0")" && pwd)/config"
BOARD="nice_nano/nrf52840/zmk"
FIRMWARE_DIR="$(cd "$(dirname "$0")" && pwd)/firmware"

export ZEPHYR_SDK_INSTALL_DIR="$HOME/.local/zephyr-sdk-0.17.0"
export CMAKE_PREFIX_PATH="$WORKSPACE/zephyr/share/zephyr-package/cmake"

cd "$WORKSPACE"

mkdir -p "$FIRMWARE_DIR"

echo "==> Building left half..."
rm -rf build/left
west build -s zmk.git/app -b "$BOARD" -d build/left -- \
  -DSHIELD="corne_left nice_view_adapter nice_view" \
  -DZMK_CONFIG="$CONFIG"
cp build/left/zephyr/zmk.uf2 "$FIRMWARE_DIR/corne_left-nice_nano_v2-zmk.uf2"

echo "==> Building right half..."
rm -rf build/right
west build -s zmk.git/app -b "$BOARD" -d build/right -- \
  -DSHIELD="corne_right nice_view_adapter nice_view" \
  -DZMK_CONFIG="$CONFIG"
cp build/right/zephyr/zmk.uf2 "$FIRMWARE_DIR/corne_right-nice_nano_v2-zmk.uf2"

echo "==> Done! Firmware in $FIRMWARE_DIR"
ls -lh "$FIRMWARE_DIR"
