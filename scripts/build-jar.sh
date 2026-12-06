#!/usr/bin/env sh

set -eu

ROOT="$(git rev-parse --show-toplevel 2>/dev/null || pwd)"
BUILD_DIR="$ROOT/build/classes"
DIST_DIR="$ROOT/dist"

case "$BUILD_DIR" in
  "$ROOT/build/classes") ;;
  *) echo "Unexpected build directory: $BUILD_DIR" >&2; exit 1 ;;
esac

rm -rf -- "$BUILD_DIR"
mkdir -p "$BUILD_DIR" "$DIST_DIR"

javac --release 17 -d "$BUILD_DIR" \
  "$ROOT/src/Block.java" \
  "$ROOT/src/Colour.java" \
  "$ROOT/src/Game.java" \
  "$ROOT/src/Main.java" \
  "$ROOT/src/Menu.java" \
  "$ROOT/src/Settings.java"

jar --create \
  --file "$DIST_DIR/2048.jar" \
  --main-class Main \
  -C "$BUILD_DIR" .

jar --validate --file "$DIST_DIR/2048.jar"
echo "Built dist/2048.jar"

