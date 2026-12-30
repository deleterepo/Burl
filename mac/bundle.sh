#!/bin/sh
# Builds Burl.app in the project folder. Run it on a Mac: sh mac/bundle.sh
set -eu
cd "$(dirname "$0")/.."
app="Burl.app"
export MACOSX_DEPLOYMENT_TARGET="${MACOSX_DEPLOYMENT_TARGET:-15.0}"

# Built beside the old one and swapped in at the end, so a failed build changes nothing.
new="$(mktemp -d "${TMPDIR:-/tmp}/burl.XXXXXX")"
trap 'rm -rf "$new"' EXIT
mkdir -p "$new/$app/Contents/MacOS" "$new/$app/Contents/Resources"
blood build burl.main -o "$new/$app/Contents/MacOS/burl"
cp mac/Info.plist "$new/$app/Contents/Info.plist"
cp mac/Burl.icns "$new/$app/Contents/Resources/Burl.icns"
printf 'APPL????' > "$new/$app/Contents/PkgInfo"

# Signed for this Mac only. To give it to other people, set BURL_SIGN_ID to a Developer ID,
# then notarise it with Apple.
if [ -n "${BURL_SIGN_ID:-}" ]; then
    codesign --force --options runtime --timestamp --sign "$BURL_SIGN_ID" "$new/$app"
else
    codesign --force --sign - "$new/$app"
fi
codesign --verify --strict "$new/$app"
rm -rf "$app"
mv "$new/$app" "$app"
echo "Built $app. Drag it to Applications, or run: open $app"
