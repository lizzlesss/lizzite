#!/bin/bash

set -ouex pipefail

dnf -y remove \
    bazaar \
    fw-ectool \
    fw-fanctrl \
    framework-system \
    intel-lpmd \
    lutris \
    nvtop \
    scx-scheds

dnf -y install \
    scx-scheds-nightly
