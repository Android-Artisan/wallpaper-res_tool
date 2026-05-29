#!/usr/bin/env bash
if [ -z "$1" ]; then echo "Error: Provide path to target APK"; return 1; fi

export SRC_DIR="$(pwd)"
export PREBUILTS_DIR="$SRC_DIR/prebuilts"
export OUT_DIR="$SRC_DIR/out"
export FILES_DIR="$OUT_DIR/files"
export BUILD_DIR="$OUT_DIR/builds"

export SOURCE_APK_URL="https://github.com/Android-Artisan/wallpaper-res_tool/releases/download/r0s/wallpaper-res.apk"
export TARGET_APK_LOCAL="$1"

mkdir -p "$FILES_DIR" "$BUILD_DIR"

# Copy target to files
cp "$TARGET_APK_LOCAL" "$FILES_DIR/target.apk"

wallpaper() {
    [ ! -f "$FILES_DIR/source.apk" ] && bash "$SRC_DIR/scripts/download_source.sh"
    bash "$SRC_DIR/scripts/process_apk.sh"
}