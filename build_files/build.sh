#!/bin/bash

set -ouex pipefail

dnf -y remove \
    bazaar \
    fw-ectool \
    fw-fanctrl \
    framework-system \
    intel-lpmd \
    lutris \
    scx-scheds \
    scx-tools

dnf copr enable -y sirlucjan/scx-scheds-cargo

dnf install -y \
    scx-scheds-git

dnf copr disable -y sirlucjan/scx-scheds-cargo
