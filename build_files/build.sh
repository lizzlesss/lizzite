#!/bin/bash

set -ouex pipefail

cp -avf "/ctx/system_files"/. /

dnf config-manager enable \
    terra

dnf -y remove \
    bazaar \
    fw-ectool \
    fw-fanctrl \
    framework-system \
    intel-lpmd \
    lutris \
    nvtop

dnf -y install --allowerasing \
    scx-scheds-nightly

systemctl disable avahi-daemon.socket
systemctl disable avahi-daemon.service
