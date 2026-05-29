#!/usr/bin/env bash
APKTOOL_EXEC="$PREBUILTS_DIR/apktool"
APKTOOL_JAR="$PREBUILTS_DIR/apktool.jar"
UBER_SIGNER="$PREBUILTS_DIR/uber-apk-signer.jar"

SRC_APK="$FILES_DIR/source.apk"
TGT_APK="$FILES_DIR/target.apk"

SRC_WORK="$OUT_DIR/work/source"
TGT_WORK="$OUT_DIR/work/target"
PORT_WORK="$OUT_DIR/work/port"
FINAL_APK="$OUT_DIR/wallpaper-res.apk"

# Preferred tool selection
if [ -x "$APKTOOL_EXEC" ]; then APKTOOL_CMD="$APKTOOL_EXEC"; else APKTOOL_CMD="java -jar $APKTOOL_JAR"; fi

echo "--- Decompiling APKs ---"
$APKTOOL_CMD d "$SRC_APK" -o "$SRC_WORK" -f
$APKTOOL_CMD d "$TGT_APK" -o "$TGT_WORK" -f

echo "--- Preparing Port ---"
rm -rf "$PORT_WORK"
cp -r "$SRC_WORK" "$PORT_WORK"
rm -rf "$PORT_WORK/res"
cp -r "$TGT_WORK/res" "$PORT_WORK/res"

echo "--- Rebuilding ---"
$APKTOOL_CMD b "$PORT_WORK" -o "$BUILD_DIR/temp.apk"

echo "--- Signing ---"
java -jar "$UBER_SIGNER" --apks "$BUILD_DIR/temp.apk" --out "$OUT_DIR/"

# Cleanup naming (Uber-apk-signer outputs to the folder provided in --out)
mv "$OUT_DIR/temp-aligned-debugSigned.apk" "$FINAL_APK" 2>/dev/null || \
mv "$OUT_DIR/temp-aligned-signed.apk" "$FINAL_APK" 2>/dev/null

rm -f "$BUILD_DIR/temp.apk"

echo "--- Done ---"
echo "Final APK: $FINAL_APK"