# mem0-docker

Pinned, multi-architecture container images for the Mem0 OSS API and self-hosted dashboard.

## Images

| Image | Purpose |
| --- | --- |
| `ghcr.io/kongken/mem0-api:2.0.19-19cb89a` | Mem0 REST API with auth, dashboard endpoints, and automatic Alembic migrations |
| `ghcr.io/kongken/mem0-dashboard:2.0.19-19cb89a` | Mem0 self-hosted dashboard |

Both images support `linux/amd64` and `linux/arm64` and are built from Mem0 commit [`19cb89a`](https://github.com/mem0ai/mem0/commit/19cb89aff472325c707f64b2f34ae6afdbf7faf7). Each Dockerfile verifies the upstream source archive SHA-256 before building.

The API entrypoint generates a persistent JWT secret when `JWT_SECRET` is unset. Mount `/app/secrets` to durable storage or provide `JWT_SECRET` explicitly.

## Publishing

A push to `main` that changes a build input publishes both version and revision tags to GHCR. The workflow can also be started manually.

Deployments should pin the published manifest digest in addition to the human-readable tag.
