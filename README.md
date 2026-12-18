# ci-workflows

Reusable GitHub Actions and multi-repo helpers for the
[`hongkongkiwi-selfhosted`](https://github.com/hongkongkiwi-selfhosted)
organization.

## Reusable workflows

### `docker-image.yml`

Builds a multi-arch OCI image and pushes it to GHCR. Callers grant
`packages: write` and pass the image path without the registry prefix:

```yaml
name: Container image

on:
  push:
    branches: [main]
    tags: ["v*"]
  pull_request:
  workflow_dispatch:

permissions:
  contents: read
  packages: write

jobs:
  image:
    uses: hongkongkiwi-selfhosted/ci-workflows/.github/workflows/docker-image.yml@main
    with:
      image: hongkongkiwi-selfhosted/opnsense-os-authmonkey
      dockerfile: Dockerfile
      push: ${{ github.event_name != 'pull_request' }}
```

Optional inputs: `context`, `platforms` (default `linux/amd64,linux/arm64`),
`tag_latest`, `build_args`, and `object_format` (default `sha256`; pass
`sha1` for repositories using SHA-1 object ids). GHCR package visibility is not
changed by the workflow; set it to public once in the package settings if the
image is consumed by a public catalog.

### `notify-catalog.yml`

Sends a `repository_dispatch` to a catalog repository when a release is
published. Pass `secrets: inherit` so `PACKAGES_TOKEN` reaches the callee:

```yaml
jobs:
  notify:
    uses: hongkongkiwi-selfhosted/ci-workflows/.github/workflows/notify-catalog.yml@main
    secrets: inherit
```

Override `catalog_repo` or `event_type` for other catalogs (for example
`truenas-packages`).

## Scripts

- `scripts/foreach-repo.sh <root> <command...>` — run a command in every
  sibling git repository under `<root>`.
- `scripts/set-remotes.sh [root-dir]` — rewrite `origin` remotes from
  `OLD_ORG` (default `hongkongkiwi-opnsense`) to `NEW_ORG` (default
  `hongkongkiwi-selfhosted`).

## Related

- [`opnsense-plugin-template`](https://github.com/hongkongkiwi-selfhosted/opnsense-plugin-template)
- [`opnsense-packages`](https://github.com/hongkongkiwi-selfhosted/opnsense-packages)
- [`truenas-packages`](https://github.com/hongkongkiwi-selfhosted/truenas-packages)
