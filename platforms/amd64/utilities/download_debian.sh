#!/usr/bin/env sh

DEBIAN='debian-13.7.0-amd64-netinst.iso'
URL="https://www.dropbox.com/scl/fi/8ix997abqd4dsynk3prbj/$DEBIAN?rlkey=cvf2sccelt88ksdp8fqo0tja4&dl=1"

curl --fail --location -C - --output "$DEBIAN" "$URL"
