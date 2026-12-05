# hello-system

[![build](https://github.com/wotsthestory/hello-system/actions/workflows/build.yml/badge.svg)](https://github.com/wotsthestory/hello-system/actions/workflows/build.yml)

`hello-world`, but useful: a [fastfetch](https://github.com/fastfetch-cli/fastfetch)-style system summary from a tiny Alpine container.

## Run

    docker run --rm wotsthestory/hello-system

The same image is on [Docker Hub](https://hub.docker.com/r/wotsthestory/hello-system) and GitHub (`ghcr.io/wotsthestory/hello-system`).

Update to the latest image:

    docker run --rm --pull always wotsthestory/hello-system

## Example

```text
Hello from Docker!

    ___       OS: Alpine Linux v3.25 aarch64
   (.. \      Kernel: Linux 7.2.12-orbstack
   (<> |      Uptime: 13 days, 14 hours, 2 mins
  //  \ \     CPU: Virtualized Apple Silicon (10) @ 2.00 GHz
 ( |  | /|    Load Average: 0.32, 0.07, 0.02
_/\ __)/_)    Memory: 496.08 MiB / 7.82 GiB (6%)
\/-____\/     Swap: 0 B / 8.82 GiB (0%)
              Disk (/): 638.05 MiB / 236.56 GiB (0%) - overlay
              Local IP (eth0): 172.17.0.2/16
              Date & Time: 2026-12-05 08:54:57

Runs on: OrbStack VM, aarch64
Values describe the Docker host or VM kernel, as visible to a container.
```

## Options

Extra arguments are passed to fastfetch:

    docker run --rm wotsthestory/hello-system --pipe          # no colours
    docker run --rm wotsthestory/hello-system --format json   # JSON

## Platforms

Linux containers on `amd64`, `arm64` and `arm/v7`: Linux hosts, macOS (OrbStack, Docker Desktop) and Windows (WSL2). Native Windows containers are not supported.

## What it can and cannot see

- On Linux it reports the host's kernel, CPU, memory and load.
- On macOS and Windows it reports the Linux VM, not the physical machine.
- `Local IP` is the container's address, the time is the container's clock (UTC), and `Disk (/)` is Docker's storage.
- Container limits are not reflected: with `-m` or `--cpus`, it still shows the host or VM totals.
- No temperatures, GPU, battery or host processes.

It needs no privileges, mounts or Docker socket, and runs as `nobody`.

## Build it yourself

    docker build -t hello-system .
    docker run --rm hello-system

Source: [github.com/wotsthestory/hello-system](https://github.com/wotsthestory/hello-system)

## Files

| File | Purpose |
|---|---|
| `Dockerfile` | Alpine plus fastfetch |
| `hello-system.sh` | Entrypoint: greeting, fastfetch, runtime detection |
| `config.jsonc` | fastfetch modules and logo |
| `.github/workflows/build.yml` | Builds and publishes the multi-arch image |
| `.github/dependabot.yml` | Keeps the pinned GitHub Actions up to date |

Images are rebuilt weekly to pick up Alpine security patches.

## Licence

[MIT](https://github.com/wotsthestory/hello-system/blob/main/LICENSE). fastfetch and Alpine Linux carry their own licences.
