# Pre-release upstream (NOT the default path)

> **Do not use anything on this page as the default.** The skill's pinned targets are **coolify-cli v1.12.0** (`27ec179575dbe1c68385ed0bd3c2596008316d58`, the latest tagged CLI release; `main` is the same commit) and **Coolify v4.7.12** (latest stable at review time, 2026-12-17). Everything below is a release candidate. It can change or disappear before release. Use it only when the user explicitly asks about it or runs that exact version, and check the instance's own OpenAPI schema and `coolify --help` first.

## Coolify v4.8.0-rc.2 (pre-release, published 2026-12-17)

Source: https://github.com/coollabsio/coolify/releases/tag/v4.8.0-rc.2 (marked *pre-release* on GitHub). It follows v4.8.0-rc.1 (2026-11-29), whose changes are summarized further down and still apply.

Comparing the official OpenAPI specs:

| Comparison | Added operations | Removed |
|---|---|---|
| v4.7.12 → v4.8.0-rc.2 | 42 | none |
| v4.8.0-rc.1 → v4.8.0-rc.2 | 7: `POST /auth/oidc/token`; `GET /{applications,databases,services}/{uuid}/storages/{storage_uuid}/backups/executions`; `GET` and `PATCH /notifications/gotify`; `GET /teams/current/members` | none |

`GET /teams/current/members` is also in stable v4.7.12 (added after v4.7.10).

### Highlights of rc.2

- **Trusted publishers (CI OIDC):** CI jobs exchange their OIDC ID token for a short-lived API token instead of storing a long-lived one. Add a publisher in `Keys & Tokens` > `API Tokens` > `Trusted publishers` for GitHub Actions, GitLab CI, or another OIDC issuer. The CI job sends its ID token to `POST /api/v1/auth/oidc/token` and gets a token that expires after 15 minutes by default. coolify-cli v1.12.0 does this exchange itself when no token is set (see the main `SKILL.md`).
- **Storage backup runs through the API/MCP:** `GET /api/v1/{applications,databases,services}/{uuid}/storages/{storage_uuid}/backups/executions` and the MCP tool `list_backup_executions` (`resource`, `uuid`, `storage_uuid`) list the runs. The run endpoint and `manage_storage` `run_backup` return the `execution_uuid` of the queued run.
- **Database backup uploads:** chunks and staged files are restricted. Uploads accept DropZone chunks or one file, in the UI and through the API; through the API, the chunks of an upload are joined only by its `upload_id`; the API keeps the 3 newest staged uploads of a team. The hourly upload limit is replaced by a disk-space limit: staged files and unfinished uploads of one team can use up to 20 GiB. A database import upload stops at the first chunk when the declared file size is above 10 GiB. Before an import, the database server needs free space of two times the backup size plus 1 GiB, in `/tmp` and in the Docker data directory.
- **Security:** P-384 certificates requested for proxies and databases (existing Traefik certificates switch with `Renew as P-384`); post quantum ML-DSA SSH keys for servers (servers need OpenSSH 10.6 or newer); `Post quantum readiness` on the `Security` page; dependency updates in the Coolify image (Node.js `26.15.0`, cloudflared `2026.12.2`) and of the server scanning tools (Syft `1.58.0`, Grype `0.124.0`, regctl `0.12.0`).
- **Logs:** a `Hide secrets` switch in the `Export` menu of runtime logs (team admins and owners only, on by default). Non-secret values are no longer hidden in exported logs just because they match an environment variable value.
- **Other additions:** Gotify notification channel; Hetzner DNS and DigitalOcean DNS as DNS providers; custom Docker build options (`custom_docker_build_options`); `coolify.json` `scaling` settings for replicas and load balancer; dashboard `Usage`, `Backups` and `Security` tabs; a `Stopping` status with countdown.
- **Fixes relevant to operators:** `GET` scheduled task endpoints return only the scheduled task fields, not the whole application or service; API updates of a public database are rejected only when the request changes `is_public` or `public_port`; team admins can read `Runtime Logs` and the full deployment log of resources managed by `coolify.json`; `coolify.json` rejects `storages` and `files` for Docker Compose applications.

## Coolify v4.8.0-rc.1 (pre-release, published 2026-11-29)

Source: https://github.com/coollabsio/coolify/releases/tag/v4.8.0-rc.1 (marked *pre-release* on GitHub). Comparing the OpenAPI specs of v4.7.10 and v4.8.0-rc.1, the RC adds 36 operations and removes none.

### Breaking changes to expect

- `GET /api/v1/audit-events`, `GET /api/v1/vulnerabilities` and the backup executions lists return **plain arrays**, with the total in the `X-Total-Count` header. The `data`, `resources`, `executions` and `pagination` wrappers are gone, and every list accepts `page` and `per_page`. Scripts that read those wrappers will break. coolify-cli v1.12.0 parses these plain-array responses.
- The server-settings fields `is_logdrain_*` and `logdrain_*` are deprecated (read-only) in favor of `logdrain_type`.

### Security-relevant changes

- Copied production values of preview variables stay out of public PR previews even after the production value changes. A new `New preview variables` setting chooses between `Copy production value` (default) and `Leave empty`.
- Fork pull request previews need an admin approval for each commit by default (`Require approval for fork pull requests`).
- Environment variables of a Docker Compose application or service can be limited to selected containers (`Containers` setting of a variable).
- New default `Build secrets` for new applications is `Docker BuildKit secrets`; existing applications keep their setting.
- New API token permission `terminal` for the one-shot exec endpoints below. Only team admins can create it and `root` does not include it. The `Terminal API` setting must be on in instance and team settings, and both are off by default. Do not enable it for routine automation.
- Servers become a scope of API tokens. A token limited to some servers cannot create, delete or transfer servers.

### New API operations (not in v4.7.x)

| Area | Operations |
|---|---|
| Metrics and traffic | `GET /servers/{uuid}/metrics`, `GET /applications/{uuid}/metrics`, `GET /databases/{uuid}/metrics`, `GET /applications/{uuid}/traffic`, `GET /services/{uuid}/traffic` (IP and user-agent breakdowns need `read:sensitive`); MCP tools `get_resource_metrics`, `get_traffic_analytics` |
| Config as code (`coolify.json`) | `/config/links` (create, get, update, delete, `apply`, `suspend`, `resume`, `revisions`), `/config/revisions/{uuid}/approve, /release and /retry`, `/environments/{uuid}/config/export, /plan and /template`, `/applications/{uuid}/config/export` |
| Static sites | `POST /applications/archive`, `/applications/archive/uploads`, `/applications/archive/uploads/s3`, `/applications/{uuid}/archive` (upload a `.tar`, `.tar.gz` or `.tgz`) |
| Deploy and exec | `POST /applications/{uuid}/destinations/{destination_uuid}/deploy`, `POST /servers/{uuid}/exec`, `POST /applications/{uuid}/exec` |
| Other | storage backup schedule reads, `GET /services/{uuid}/activities/{activity_id}` (status of a service start/restart run), `/notifications/ntfy`, `POST /databases/influxdb`, preview approval `POST /applications/{uuid}/previews/{pull_request_id}/approve` |

Other additions: filters and `page`/`per_page` on `GET /applications`, `/databases` and `/services`; `activity_id` in the service start/restart responses; application `Replicas` (up to 20, one server) with load-balancer strategies; image-scan `Rescan frequency`; `OpenCode` one-click service.

The CLI commands for metrics, traffic, `coolify.json` and static folder deploy are tagged since coolify-cli v1.12.0 and are documented in the main `SKILL.md`, marked as needing these v4.8.0-rc endpoints. Verify details in the release notes before relying on any of it.

