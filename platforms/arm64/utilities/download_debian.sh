#!/usr/bin/env sh

DEBIAN='debian-13.7.0-arm64-netinst.iso'
URL="https://www.dropbox.com/scl/fi/tx8bzfu2ot68pyucqxbuq/$DEBIAN?rlkey=3vwgn7brgugh4jp60cpbcwq8i&dl=1"
curl --fail --location -C - --output "$DEBIAN" "$URL"
