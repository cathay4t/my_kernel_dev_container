#!/bin/bash

LINUX_KERNEL_DIR="$(dirname "$(readlink -f "$0")")/../linux"

CMD="podman run --hostname my-kernel-debug --rm -it --runtime=krun \
    --volume $LINUX_KERNEL_DIR:/linux \
    localhost/my-kernel-test-vm:latest"

if [ "CHK$1" == "CHK" ];then
    $CMD bash
else
    $CMD bash -c "$@"
fi
