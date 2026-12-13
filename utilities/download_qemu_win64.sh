#!/usr/bin/env sh

QEMU_ARCHIVE='qemu-11.1.0-win64.tar.gz'
QEMU_DIRECTORY='qemu'
URL="https://www.dropbox.com/scl/fi/11knvjrpvbxhqwk7zaq6m/$QEMU_ARCHIVE?rlkey=aioctdagdicpzsp4gxrxq28ym&dl=1"
curl --fail --location -C - --output "$QEMU_ARCHIVE" "$URL"

test -e "$QEMU_DIRECTORY" && mv "$QEMU_DIRECTORY" "$QEMU_DIRECTORY"_old
mkdir "$QEMU_DIRECTORY" && tar -xvzf "$QEMU_ARCHIVE" -C "$QEMU_DIRECTORY" --strip-components 1
