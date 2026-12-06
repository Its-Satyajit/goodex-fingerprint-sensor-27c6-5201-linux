#!/bin/sh
set -eu

rules=$("$1")

printf '%s\n' "$rules" | grep -Fq 'SUBSYSTEM=="usb", ATTRS{idVendor}=="27c6", ATTRS{idProduct}=="5201", TAG+="uaccess"'
printf '%s\n' "$rules" | grep -Fq 'SUBSYSTEM=="usb", ATTRS{idVendor}=="27c6", ATTRS{idProduct}=="5301", TAG+="uaccess"'
printf '%s\n' "$rules" | grep -Fq 'SUBSYSTEM=="tty", ATTRS{idVendor}=="27c6", ATTRS{idProduct}=="5201", ENV{ID_MM_DEVICE_IGNORE}="1"'
printf '%s\n' "$rules" | grep -Fq 'SUBSYSTEM=="tty", ATTRS{idVendor}=="27c6", ATTRS{idProduct}=="5301", ENV{ID_MM_DEVICE_IGNORE}="1"'

if printf '%s\n' "$rules" | grep -Fq 'MODE="0666"'; then
  echo 'generated udev rules must not make USB nodes world-writable' >&2
  exit 1
fi
