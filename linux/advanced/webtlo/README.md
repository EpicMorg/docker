<!-- hub-description: web-TLO (berkut174/webtlo) with extra CA certificates in the system trust store -->
# `epicmorg/webtlo`

[web-TLO](https://github.com/keepers-team/webtlo) - the web version of the TLO tool for torrent
keepers - packaged from the upstream image [`berkut174/webtlo`](https://hub.docker.com/r/berkut174/webtlo).

## What's inside

The upstream image unchanged, plus extra CA certificates (EpicMorg root / intermediate
CAs, Russian Trusted Root / Sub CAs) added to the system trust store with `update-ca-certificates`.
Nothing else is modified: application, entrypoint, ports, volumes and settings are the upstream ones.

The base is pulled from [`ghcr.io/keepers-team/webtlo`](https://github.com/keepers-team/webtlo/pkgs/container/webtlo):
the project publishes the same image there as `berkut174/webtlo` on Docker Hub (same digest), without
Docker Hub's pull rate limit.

## Tags

<!-- readme-sync:tags:begin -->
| Tags | Dockerfile |
| ---- | ---------- |
| `3.5.6` | [`3.5.6`](3.5.6/Dockerfile) |
| `3.6.0` | [`3.6.0`](3.6.0/Dockerfile) |
| `3.7.0` | [`3.7.0`](3.7.0/Dockerfile) |
| `3.7.1` | [`3.7.1`](3.7.1/Dockerfile) |
| `3.7.2` | [`3.7.2`](3.7.2/Dockerfile) |
| `3.8.0` | [`3.8.0`](3.8.0/Dockerfile) |
| `3.8.1` | [`3.8.1`](3.8.1/Dockerfile) |
| `3.8.2` | [`3.8.2`](3.8.2/Dockerfile) |
| `4.0.0` | [`4.0.0`](4.0.0/Dockerfile) |
| `4.0.1` | [`4.0.1`](4.0.1/Dockerfile) |
| `4.1.0` | [`4.1.0`](4.1.0/Dockerfile) |
| `4.1.1` | [`4.1.1`](4.1.1/Dockerfile) |
| `4.2.0` | [`4.2.0`](4.2.0/Dockerfile) |
| `4.3.0` | [`4.3.0`](4.3.0/Dockerfile) |
| `4.3.1` | [`4.3.1`](4.3.1/Dockerfile) |
| `4.4.0` | [`4.4.0`](4.4.0/Dockerfile) |
| `4.4.1` | [`4.4.1`](4.4.1/Dockerfile) |
| `4.5.0` | [`4.5.0`](4.5.0/Dockerfile) |
| `4.5.1` | [`4.5.1`](4.5.1/Dockerfile) |
| `4.6.0` | [`4.6.0`](4.6.0/Dockerfile) |
| `latest` | [`latest`](latest/Dockerfile) |

Every tag is pushed to `docker.io`, `quay.io` and `ghcr.io` (`epicmorg/webtlo:<tag>` on each) - the same image everywhere. The digest can differ between registries (layer compression): pin the one of the registry you pull from.
<!-- readme-sync:tags:end -->

## Usage

Use it exactly like the upstream image - just replace the image name (`berkut174/webtlo` ->
`epicmorg/webtlo`, same tag). Ports, volumes and configuration are documented upstream:
[keepers-team/webtlo](https://github.com/keepers-team/webtlo) and
[`berkut174/webtlo` on Docker Hub](https://hub.docker.com/r/berkut174/webtlo).

## Links

* Source: [EpicMorg/docker](https://github.com/EpicMorg/docker) - issues and PRs welcome
* Tags float and are rebuilt weekly; pin by digest for reproducible builds: [Tags, pinning and updates](https://github.com/EpicMorg/docker#tags-pinning-and-updates)
* [CHANGELOG](https://github.com/EpicMorg/docker/blob/master/CHANGELOG.md) - License: MIT
