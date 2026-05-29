#!/usr/bin/env bash
echo "Downloading Source APK to out/files/..."
curl -L "$SOURCE_APK_URL" -o "$FILES_DIR/source.apk"