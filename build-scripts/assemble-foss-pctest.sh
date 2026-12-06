#!/usr/bin/env bash
# Sanitized assemble wrapper used for official KeyLine 2.2.8, 2.2.9, 2.2.10 and 2.2.11 APKs.
# 2.2.8 and 2.2.9: one ABI at a time (arm64-v8a, then armeabi-v7a).
# 2.2.10 and 2.2.11: one run with "all": arm64-v8a, armeabi-v7a and universal APKs.
# Usage (from the repository root, after following BUILDING.md):
#   build-scripts/assemble-foss-pctest.sh arm64-v8a
#   build-scripts/assemble-foss-pctest.sh armeabi-v7a
#   build-scripts/assemble-foss-pctest.sh all
# Optional: ANDROID_HOME, JAVA_HOME, OUT_DIR, KEYLINE_REPO_ROOT.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
ROOT="${KEYLINE_REPO_ROOT:-$ROOT}"
MP="$ROOT/src/simplex-chat/apps/multiplatform"
ABI="${1:-}"
OUT="${OUT_DIR:-}"

if [ -z "$ABI" ]; then
  echo "usage: $0 <arm64-v8a|armeabi-v7a|all>" >&2
  exit 2
fi
if [ ! -d "$MP" ]; then
  echo "multiplatform project not found at $MP" >&2
  exit 1
fi

export JAVA_HOME="${JAVA_HOME:-${JAVA_HOME_DEFAULT:-}}"
export ANDROID_HOME="${ANDROID_HOME:-${ANDROID_SDK_ROOT:-}}"
export ANDROID_SDK_ROOT="${ANDROID_SDK_ROOT:-$ANDROID_HOME}"
export TZ=UTC
export LANG=C.UTF-8
export LC_ALL=C.UTF-8

if [ ! -f "$MP/local.properties" ]; then
  if [ -z "${ANDROID_HOME:-}" ]; then
    echo "set ANDROID_HOME or create $MP/local.properties" >&2
    exit 1
  fi
  printf 'sdk.dir=%s\n' "$ANDROID_HOME" > "$MP/local.properties"
fi

cd "$MP"
if [ "$ABI" = "all" ]; then ABI_ARGS=(-PkeylineUniversal=true); else ABI_ARGS=(-PkeylineAbi="$ABI"); fi
# Official 2.2.9 and 2.2.10 builds used a 3g heap and one Gradle worker, no daemon. 2.2.11 used a 2g heap
# (KEYLINE_GRADLE_HEAP=2g), same single worker. Heap size does not change the output.
./gradlew --no-daemon --no-build-cache --no-configuration-cache \
  --max-workers=1 \
  -Dorg.gradle.jvmargs="-Xmx${KEYLINE_GRADLE_HEAP:-3g} -XX:MaxMetaspaceSize=768m -Dfile.encoding=UTF-8" \
  "${ABI_ARGS[@]}" \
  :android:assembleFossPcTest \
  -x testFossPcTestUnitTest

APK_DIR="$MP/android/build/outputs/apk/foss/pcTest"
ls -l "$APK_DIR"/*.apk
if [ -n "$OUT" ]; then
  mkdir -p "$OUT"
  cp -a "$APK_DIR"/android-foss-*-pcTest.apk "$OUT/"
  echo "copied APKs to $OUT" >&2
fi
