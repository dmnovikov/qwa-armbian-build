#!/bin/bash
# napi-dwc2 debug image for the FT4232H stand (192.168.16.99): ssh key, fixed MAC,
# FTDI latency rule, panic reboot, hardware watchdog.
set -e
O=/tmp/overlay/napi-dwc2
install -d -m 700 /root/.ssh
install -m 600 $O/authorized_keys /root/.ssh/authorized_keys
install -D -m 644 $O/10-end0-mac.link /etc/systemd/network/10-end0-mac.link
install -D -m 644 $O/99-ftdi-latency.rules /etc/udev/rules.d/99-ftdi-latency.rules
install -D -m 644 $O/90-panic-reboot.conf /etc/sysctl.d/90-panic-reboot.conf
install -D -m 644 $O/90-watchdog.conf /etc/systemd/system.conf.d/90-watchdog.conf
