#!/bin/sh
# Compila o APK sem Gradle: aapt2 + javac + d8 + zipalign + apksigner.
# Requer JDK 17 e Android SDK (platforms;android-34, build-tools;34.0.0).
# Uso: ANDROID_SDK=/caminho/do/sdk JAVA_HOME=/caminho/do/jdk sh build-apk.sh
set -eu
cd "$(dirname "$0")"
SDK="${ANDROID_SDK:-$HOME/workspace/.android-build/sdk}"
BT="$SDK/build-tools/android-14"
[ -d "$BT" ] || BT="$SDK/build-tools/34.0.0"
JAR="$SDK/platforms/android-34/android.jar"
export PATH="${JAVA_HOME:+$JAVA_HOME/bin:}$PATH"
OUT=build
rm -rf "$OUT" && mkdir -p "$OUT/classes" "$OUT/gen"

"$BT/aapt2" compile --dir app/src/main/res -o "$OUT/res.zip"
"$BT/aapt2" link -I "$JAR" --manifest app/src/main/AndroidManifest.xml \
    -A app/src/main/assets --java "$OUT/gen" -o "$OUT/base.apk" "$OUT/res.zip"

javac -encoding UTF-8 -source 17 -target 17 -cp "$JAR" -d "$OUT/classes" \
    $(find app/src/main/java "$OUT/gen" -name '*.java')
"$BT/d8" --lib "$JAR" --output "$OUT" $(find "$OUT/classes" -name '*.class')

cd "$OUT"
zip -q base.apk classes.dex
cd ..
"$BT/zipalign" -f 4 "$OUT/base.apk" "$OUT/alinhado.apk"

if [ ! -f debug.keystore ]; then
    keytool -genkeypair -keystore debug.keystore -storepass android \
        -keypass android -alias androiddebugkey -keyalg RSA -keysize 2048 \
        -validity 10000 -dname "CN=Terminal de Clima,O=Teddy,C=BR" >/dev/null 2>&1
fi
"$BT/apksigner" sign --ks debug.keystore --ks-pass pass:android \
    --key-pass pass:android --out terminal-clima.apk "$OUT/alinhado.apk"
"$BT/apksigner" verify --verbose terminal-clima.apk
ls -lh terminal-clima.apk
