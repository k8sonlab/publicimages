# publicimages

[![Radarr](https://github.com/k8sonlab/publicimages/actions/workflows/build_radarr.yaml/badge.svg)](https://github.com/k8sonlab/publicimages/actions/workflows/build_radarr.yaml)
[![Sonarr](https://github.com/k8sonlab/publicimages/actions/workflows/build_sonarr.yaml/badge.svg)](https://github.com/k8sonlab/publicimages/actions/workflows/build_sonarr.yaml)
[![Sabnzbd](https://github.com/k8sonlab/publicimages/actions/workflows/build_sabn.yaml/badge.svg)](https://github.com/k8sonlab/publicimages/actions/workflows/build_sabn.yaml)

Container images for self-hosted media apps, published to GitHub Container Registry.

| App | Image | Port | Upstream |
|---|---|---|---|
| Radarr | `ghcr.io/k8sonlab/radarr` | 7878 | [Radarr/Radarr](https://github.com/Radarr/Radarr) |
| Sonarr | `ghcr.io/k8sonlab/sonarr` | 8989 | [Sonarr/Sonarr](https://github.com/Sonarr/Sonarr) |
| SABnzbd | `ghcr.io/k8sonlab/sabn` | 8080 | [sabnzbd/sabnzbd](https://github.com/sabnzbd/sabnzbd) |

Each image is tagged with the upstream version and `latest`. Configuration lives in `/config`.

## How versions are updated

Each Dockerfile pins the upstream release:

```dockerfile
# renovatebot: datasource=github-releases depName=Radarr/Radarr
ARG BUILDAPP="v7.0.3.10918"
```

[Renovate](https://docs.renovatebot.com/) opens and automerges a PR when a new release appears. It also keeps the base image digests and GitHub Actions up to date. Each app has its own workflow (`.github/workflows/build_<app>.yaml`). On a pull request it builds the image without pushing it, as a check. Renovate only automerges once that check passes. On `main`, the workflow builds the image and pushes it to GHCR. Base image updates from Renovate trigger a rebuild the same way. You can also start a build manually from the Actions tab.

## Adding an app

1. Create `<app>/Dockerfile`, with the build context being the `<app>/` folder.
2. Add the `# renovatebot:` comment and `ARG BUILDAPP="<version>"` line.
3. Copy one of the `build_<app>.yaml` workflows, then change its `name`, its `paths` and the `env.name` value.
