#!/system/bin/sh

set -eu

set_identity() {
    name="$1"
    expected="$2"
    if ! /system/bin/resetprop "$name" "$expected"; then
        echo "a146p identity: failed to set $name" > /dev/kmsg
        exit 1
    fi
    actual=$(/system/bin/getprop "$name")
    if [ "$actual" != "$expected" ]; then
        echo "a146p identity: $name mismatch (expected '$expected', got '$actual')" > /dev/kmsg
        exit 1
    fi
}

set_identity ro.product.device a14xm
set_identity ro.product.vendor.device a14xm
set_identity ro.build.product a14xm
set_identity ro.product.name a14xmxx
set_identity ro.product.model SM-A146P
set_identity ro.product.brand samsung
set_identity ro.product.manufacturer samsung
set_identity ro.twrp.device a146p

echo "a146p identity: verified device a14xm, product a14xmxx, TWRP target a146p" > /dev/kmsg
