# docker-ipmi-updater

Container image for `ipmi-updater.py`, built from the gist repository at `https://gist.github.com/ddd0a7ad6ed2d9ce7bf99a94f1392d14.git`.

## Build

```bash
docker build -f Containerfile -t docker-ipmi-updater .
```

## Run

```bash
docker run --rm docker-ipmi-updater
```

## Publish

Pushes to `main` and version tags matching `v*` trigger the GitHub Actions workflow in `.github/workflows/publish.yml`.

The workflow publishes to:

```text
ghcr.io/rezzell/docker-ipmi-updater
```

It also tags images with:

- branch name for branch pushes
- git SHA
- `latest` on the default branch
