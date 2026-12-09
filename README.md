# docker-opensuse-ansible

openSUSE Tumbleweed container image for testing Ansible roles with Molecule: `ghcr.io/artis3n/docker-opensuse-tumbleweed-ansible:latest`.

Boots systemd as PID 1, with Ansible installed from pip. Built for amd64 and arm64, and rebuilt weekly. Used in the CI of [artis3n.tailscale](https://github.com/artis3n/ansible-collection-tailscale).

## Use

```sh
docker run --detach --privileged --cgroupns=host \
  --volume=/sys/fs/cgroup:/sys/fs/cgroup:rw \
  ghcr.io/artis3n/docker-opensuse-tumbleweed-ansible:latest
```

For Molecule, set `privileged: true`, `cgroupns_mode: host` and the same cgroup volume.

## Develop

`make install` installs goss. `make lint` runs pre-commit and hadolint. `make test` builds the image and runs the [goss](https://github.com/goss-org/goss) checks.
