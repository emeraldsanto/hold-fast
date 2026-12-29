#!/bin/sh
# Builds the face, installs it on the connected watch and makes it the active face. Pass an adb serial to pick a watch.
set -eu
cd "$(dirname "$0")/.."

[ $# -eq 0 ] || export ANDROID_SERIAL="$1"

./gradlew -q :watchface:assembleDebug
adb install -r watchface/build/outputs/apk/debug/watchface-debug.apk
adb shell am broadcast -a com.google.android.wearable.app.DEBUG_SURFACE \
    --es operation set-watchface --es watchFaceId fyi.yan.holdfast
