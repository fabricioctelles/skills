# Pre-release and unreleased upstream (NOT the default path)

> **Do not use anything on this page as the default.** The skill's pinned targets stay **coolify-cli v1.11.0** (`3738289a2a47050fa70007a571fbed00cb1c6d6e`, the latest tagged CLI release) and **Coolify v4.7.10** (latest stable at review time, 2026-11-28). Everything below is either a release candidate or untagged code. It can change or disappear before release. Use it only when the user explicitly asks about it or runs that exact version, and check the instance's own OpenAPI schema and `coolify --help` first.

## Coolify v4.8.0-rc.1 (pre-release, published 2026-11-29)

Source: https://github.com/coollabsio/coolify/releases/tag/v4.8.0-rc.1 (marked *pre-release* on GitHub). Comparing the OpenAPI specs of v4.7.10 and v4.8.0-rc.1, the RC adds 36 operations and removes none.

### Breaking changes to expect

- `GET /api/v1/audit-events`, `GET /api/v1/vulnerabilities` and the backup executions lists return **plain arrays**, with the total in the `X-Total-Count` header. The `data`, `resources`, `executions` and `pagination` wrappers are gone, and every list accepts `page` and `per_page`. Scripts that read those wrappers will break.
- The server-settings fields `is_logdrain_*` and `logdrain_*` are deprecated (read-only) in favor of `logdrain_type`.

### Security-relevant changes

- Copied production values of preview variables stay out of public PR previews even after the production value changes. A new `New preview variables` setting chooses between `Copy production value` (default) and `Leave empty`.
- Fork pull request previews need an admin approval for each commit by default (`Require approval for fork pull requests`).
- Environment variables of a Docker Compose application or service can be limited to selected containers (`Containers` setting of a variable).
- New default `Build secrets` for new applications is `Docker BuildKit secrets`; existing applications keep their setting.
- New API token permission `terminal` for the one-shot exec endpoints below. Only team admins can create it and `root` does not include it. The `Terminal API` setting must be on in instance and team settings, and both are off by default. Do not enable it for routine automation.
- Servers become a scope of API tokens. A token limited to some servers cannot create, delete or transfer servers.

### New API operations (not in v4.7.10)

| Area | Operations |
|---|---|
| Metrics and traffic | `GET /servers/{uuid}/metrics`, `GET /applications/{uuid}/metrics`, `GET /databases/{uuid}/metrics`, `GET /applications/{uuid}/traffic`, `GET /services/{uuid}/traffic` (IP and user-agent breakdowns need `read:sensitive`); MCP tools `get_resource_metrics`, `get_traffic_analytics` |
| Config as code (`coolify.json`) | `/config/links` (create, get, update, delete, `apply`, `suspend`, `resume`, `revisions`), `/config/revisions/{uuid}/approve, /release and /retry`, `/environments/{uuid}/config/export, /plan and /template`, `/applications/{uuid}/config/export` |
| Static sites | `POST /applications/archive`, `/applications/archive/uploads`, `/applications/archive/uploads/s3`, `/applications/{uuid}/archive` (upload a `.tar`, `.tar.gz` or `.tgz`) |
| Deploy and exec | `POST /applications/{uuid}/destinations/{destination_uuid}/deploy`, `POST /servers/{uuid}/exec`, `POST /applications/{uuid}/exec` |
| Other | storage backup schedule reads, `GET /services/{uuid}/activities/{activity_id}` (status of a service start/restart run), `/notifications/ntfy`, `POST /databases/influxdb`, preview approval `POST /applications/{uuid}/previews/{pull_request_id}/approve` |

Other additions: filters and `page`/`per_page` on `GET /applications`, `/databases` and `/services`; `activity_id` in the service start/restart responses; application `Replicas` (up to 20, one server) with load-balancer strategies; image-scan `Rescan frequency`; `OpenCode` one-click service.

Verify details in the release notes before relying on any of it, and do not assume the CLI covers these routes.

## coolify-cli `main` after v1.11.0 (untagged)

Ten commits on `main` after the v1.11.0 tag, last one `7306d7b` (2026-11-23). **No tag exists yet**, so the command forms can still change. Source: https://github.com/coollabsio/coolify-cli (`llms-full.txt` on `main`). Most of these need the matching Coolify features, which are only in the v4.8.0-rc line above.

| Feature | Commands (from the `main` catalog) |
|---|---|
| Metrics and traffic | `coolify server metrics <server_uuid>` (`--types cpu,memory,disk,network,load`, `--minutes` or `--from`/`--to`), `coolify app metrics <uuid>`, `coolify database metrics <uuid>`, `coolify app traffic <uuid>` and `coolify service traffic <uuid>` (`--range` 24h, 7d or 30d) |
| `coolify.json` config as code | `coolify config export`, `plan`, `apply`, `approve`, `release`, `retry`, `suspend`, `resume`, `revisions`, and `coolify config link create`, `get`, `update`, `delete` |
| Static folder deploy | `coolify deploy [folder]` packs a folder (default: the current one) into a `.tar.gz`, uploads it in chunks and deploys it as a static site. Flags in the catalog: `--app`, `--domain`, `--environment`, `--name`, `--no-link`, `--project`, `--server`, `--spa`. The first deploy writes a `.coolify.json` link file (context and application UUID) unless `--no-link` is set. Hidden files and folders are skipped, except `.well-known` |

Notes:

- The static folder deploy uploads the packed folder to the connected Coolify instance and publishes it, so check the folder content first. `.git`, `node_modules`, `.coolify.json` and `.DS_Store` are skipped when packing, and hidden files and folders are skipped (except `.well-known`), but review what else is in the folder before deploying.
- `main` also parses the plain-array responses of audit events and backup executions, matching the v4.8.0-rc API change.
- When a tagged CLI release includes these, move them into the main body of the skill and update the CLI pin. Until then, keep using the v1.11.0 command forms.
