# mem0-docker

Pinned container images for the Mem0 OSS API and self-hosted dashboard.

## Images

| Image | Purpose |
| --- | --- |
| `ghcr.io/kongken/mem0-api:2.2.1-01e7109` | Mem0 REST API with auth, dashboard endpoints, and automatic Alembic migrations |
| `ghcr.io/kongken/mem0-dashboard:2.2.1-01e7109` | Mem0 self-hosted dashboard |

Both images target `linux/amd64` and are built from Mem0 commit [`01e7109`](https://github.com/mem0ai/mem0/commit/01e71093f862b7a76d83384433f7be3a955da06e). Each Dockerfile verifies the upstream source archive SHA-256 before building.

The API entrypoint generates a persistent JWT secret when `JWT_SECRET` is unset. Mount `/app/secrets` to durable storage or provide `JWT_SECRET` explicitly.

## Publishing

A push to `main` that changes a build input publishes both version and revision tags to GHCR. The workflow can also be started manually.

Deployments should pin the published manifest digest in addition to the human-readable tag.
