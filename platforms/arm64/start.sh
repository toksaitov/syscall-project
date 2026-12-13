#!/usr/bin/env sh

SCRIPT_LOC=`dirname "$BASH_SOURCE"`
export PATH=$PATH:`cd "$SCRIPT_LOC/../../qemu" > /dev/null 2>&1; pwd`

case $OSTYPE in
    darwin*)
        DISP='-display cocoa';;
    msys*|cygwin*)
        DISP='-display gtk';;
    *)
        DISP='-nographic -serial mon:stdio -device virtio-serial-pci';;
esac

qemu-system-aarch64                                            \
    $DISP                                                      \
    -machine type=virt,accel=tcg                               \
    -cpu cortex-a57                                            \
    -m 1024M                                                   \
    -smp 1                                                     \
    -drive if=pflash,file=AAVMF_CODE.fd,format=raw,readonly=on \
    -drive if=pflash,file=AAVMF_VARS.fd,format=raw             \
    -drive if=virtio,file=debian-13.7.0-arm64-hd.qcow2         \
    -nic user,model=virtio-net-pci,hostfwd=tcp::2223-:22
