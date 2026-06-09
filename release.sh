#!/bin/zsh
set -euo pipefail

cd "$(dirname "$0")"

APP_NAME="GojuonDesktop"
VERSION="${1:-}"

if [[ -z "$VERSION" ]]; then
    echo "Usage: ./release.sh <version>"
    echo "Example: ./release.sh 1.0.0"
    exit 1
fi

export VERSION

DIST_DIR="dist"
RELEASE_ROOT="build/release-dmg"
DMG_NAME="$APP_NAME-$VERSION.dmg"
DMG_PATH="$DIST_DIR/$DMG_NAME"
VOLUME_NAME="Gojuon Desktop $VERSION"

./build.sh

rm -rf "$DIST_DIR" "$RELEASE_ROOT"
mkdir -p "$DIST_DIR" "$RELEASE_ROOT"
cp -R "build/$APP_NAME.app" "$RELEASE_ROOT/$APP_NAME.app"
ln -s /Applications "$RELEASE_ROOT/Applications"

rm -f "$DMG_PATH" "$DMG_PATH.sha256"
hdiutil create \
    -volname "$VOLUME_NAME" \
    -srcfolder "$RELEASE_ROOT" \
    -ov \
    -format UDZO \
    "$DMG_PATH"

shasum -a 256 "$DMG_PATH" > "$DMG_PATH.sha256"

echo "Created $DMG_PATH"
echo "Created $DMG_PATH.sha256"
