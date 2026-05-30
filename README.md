## Use krun to boost kernel development

This project contains files to start a krun VM container with given
kernel.

## Prerequisites

- [krun](https://github.com/containers/libkrun) installed along with fix in https://github.com/containers/libkrun/pull/701
- `linux` folder of linux kernel as sibling directory
- podman installed

## Howto

```bash
make

# Get a shell in VM
make run

# Run specific command
./kernel_debug.sh "uname -a"
```

## Technical detail

 * The `krun_vm.json` placed as container in image as `/.krun_vm.json` which
   will instruct krun to boot up the VM with kernel at `/linux/vmlinux`
 * The `podman run --runtime=krun` command will mount `/linux/` to
   `$SCRIPT_PWD/../linux` for krun to boot up.
