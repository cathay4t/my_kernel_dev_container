FROM quay.io/fedora/fedora:latest

COPY krun_vm.json /.krun_vm.json

RUN dnf install iproute kmod -y && dnf clean all -y
