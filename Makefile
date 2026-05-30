all: build

build:
	podman image rm localhost/my-kernel-test-vm:latest -f
	podman build --no-cache -f ./Containerfile -t my-kernel-test-vm

run:
	./kernel_debug.sh
