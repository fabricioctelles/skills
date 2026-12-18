---
name: coolify-operator
description: Master Coolify operator for self-hosted deployment platform. Use when the user mentions 'coolify', 'deploy on coolify', 'list/restart/redeploy applications', 'view coolify logs', 'check coolify vulnerabilities/image scan', 'coolify API/CLI', 'manage coolify servers/databases/apps', or 'coolify context'. Automates deployments and management via REST API or official CLI.
metadata:
  author: ft.ia.br
  version: "3.8"
  date: 2026-12-18
  license: MIT
  category: ci-cd-and-deployment
  coolify_cli_version: "1.12.0"
  coolify_version: "4.7.12"
  upstream_commit: "27ec179575dbe1c68385ed0bd3c2596008316d58"
---

# Coolify Operator

Skill for operating Coolify instances through the **official CLI** or **REST API**. Coolify is a self-hosted open-source platform alternative to Heroku/Vercel/Netlify for deploying applications, databases, and services.

**Pinned upstream:** coolify-cli **v1.12.0** (`27ec179575dbe1c68385ed0bd3c2596008316d58`) — Coolify v4 surface. Prefer command forms from `llms.txt` / `llms-full.txt` on that tag.

**Release notes reviewed:** Coolify v4.6.0 and v4.7.4–v4.7.12 (up to v4.7.12, 2026-12-17, the latest stable release at review time), on top of the earlier reviews through v4.7.3. This records upstream changes; it does not assert that every instance has been upgraded. The v4.8.0-rc.2 pre-release is covered only in [references/pre-release.md](references/pre-release.md), never as the default path. coolify-cli `main` is the same commit as v1.12.0, so there are no untagged CLI commits.

### CLI v1.12.0 / Current CLI Coverage

The pinned CLI v1.12.0 command catalog (`llms-full.txt` on that tag, which is also `main`) does not document commands for image vulnerability scanning. Use the REST API documented below (or the Coolify UI); do not assume a `coolify vulnerability` or `coolify image-scanning` command exists. Recheck the CLI catalog when upgrading the CLI pin.

### CLI v1.12.0 Highlights

Released 2026-12-14 ([release notes](https://github.com/coollabsio/coolify-cli/releases/tag/v1.12.0)). **Server requirement:** the new commands call Coolify endpoints that are **not in stable v4.7.12**. Comparing the official OpenAPI specs, the metrics, traffic, `coolify.json` and static archive routes first appear in **v4.8.0-rc.1**, and `POST /api/v1/auth/oidc/token` (trusted publishing) first appears in **v4.8.0-rc.2**. On Coolify v4.7.x, expect these commands to fail. See **CLI v1.12.0 Commands That Need Coolify v4.8.0-rc** below for the exact forms.

- **New:** metrics and traffic — `coolify server metrics <server_uuid>`, `coolify app metrics <uuid>`, `coolify database metrics <uuid>`, `coolify app traffic <uuid>`, `coolify service traffic <uuid>` (Coolify v4.8.0-rc.1+)
- **New:** `coolify.json` config as code — `coolify config export|plan|apply|approve|release|retry|suspend|resume|revisions` and `coolify config link create|get|update|delete` (Coolify v4.8.0-rc.1+). `coolify config` with no subcommand still prints the CLI config file path
- **New:** `coolify deploy [folder]` packs a local folder and deploys it as a static site (Coolify v4.8.0-rc.1+). The existing subcommands keep their forms: `coolify deploy uuid|name|batch|list|get|cancel`
- **New:** CI OIDC trusted publishing — when no `--token` and no context token is set, the CLI exchanges the CI job's OIDC ID token for a short-lived API token (Coolify v4.8.0-rc.2+)
- Also parses the plain-array responses of audit events and backup executions used by the v4.8.0-rc API

### CLI v1.11.0 Highlights

- **New:** `coolify server hostinger catalog|data-centers|templates|ssh-keys|post-install-scripts <cloud_token_uuid>` — inspect plans/prices, data centers, OS templates, SSH keys, and post-install scripts before provisioning (`catalog` alias: `plans`)
- **New:** `coolify server hostinger create` — buys a Hostinger VPS and adds it as a Coolify server. Paid and recurring: see **Server Provisioning on Hostinger** under Servers
- **New:** `coolify cloud-token create --provider hostinger` — Hostinger joins hetzner, digitalocean, and vultr
- **Security:** sensitive fields (tokens, passwords, private keys, secrets, IPs, emails) are now masked as `********` in `json` and `pretty` output too, not only in `table`; `-s` / `--show-sensitive` reveals them in every format. Scripts that read secrets from `--format json` must add `-s`
- **Changed:** `coolify context get` now uses the token-free view — it never prints the saved API token, in any format, even with `--show-sensitive`

### CLI v1.10.0 Highlights

- **New:** `coolify database import start|upload|status` and `coolify service database import ...` — restore backups from a local file, a previous upload, S3, or a server path
- **New:** `coolify audit list` — team audit log (admins/owners)
- **New:** `coolify integration-token create` + `coolify app secret-manager set` — Doppler / Infisical / Vault secret managers
- **New:** `coolify app previews logs`, `coolify teams update --build-server-fallback`, `coolify project environments get`
- **New:** `sqlite` database type (`--sqlite-databases`)
- `coolify service application logs` accepts `-n, --lines`

### CLI v1.9.0 Highlights

- **New:** `coolify app previews list|get|create|update` (preview deployments API, Coolify v4.4.0+)
- **New:** `coolify server registry list|login|check|logout` — Docker registry logins on servers
- **New:** `coolify mcp enable|disable` — toggle the instance MCP endpoint (requires a root team API token)
- **New:** `coolify server remove --force` / `--delete-from-provider`
- **New:** `--server-role deployment|build|both` on `server add` / `server update` (`--is-build-server` deprecated)
- **Changed:** `coolify server get <uuid> --resources` now calls `GET /servers/{uuid}/resources` and prints a flat list (`uuid`, `name`, `type`, `status`) instead of the server details
- GitHub App commands also accept the numeric app ID

### CLI v1.8.0 Highlights

- **New:** Commands for instance-wide SMTP/Resend settings (`coolify settings email get/update`)
- **Security:** API tokens redacted by default in `context list` output (use `--show-sensitive` to reveal); since v1.11.0 every output format masks sensitive fields, see CLI v1.11.0 Highlights
- **Fix:** `is_buildtime` field now correctly sent on app env create/update
- **Breaking:** `--retention-max-storage-locally` and `--retention-max-storage-s3` accept **numeric GB** (e.g., `1`, `10.5`), not unit-suffixed strings

## When to use this skill

- Connect to Coolify instances (via CLI contexts or API)
- Create, list, and manage applications, services, databases, and servers
- Deploy, restart, or stop resources
- View logs and deployment status
- Manage environment variables, shared envs, and storage
- Configure backups for databases
- Operate multiple Coolify instances (contexts)
- Integrate with GitHub / GitLab Apps for private repositories
- Configure notifications and instance email (SMTP/Resend)
- Manage cloud-init scripts and provision servers (Hetzner, DigitalOcean, Vultr, and Hostinger since CLI v1.11.0)
- Restore database backups (database import), read the team audit log, configure external secret managers, and manage Docker registry logins on servers

---

## Recent Changes (v4.6.x – v4.7.x)

Highlights for operators, based on the [v4.6.0](https://github.com/coollabsio/coolify/releases/tag/v4.6.0) and [v4.7.4](https://github.com/coollabsio/coolify/releases/tag/v4.7.4) through [v4.7.10](https://github.com/coollabsio/coolify/releases/tag/v4.7.10) release notes. Comparing the official OpenAPI specs of v4.7.3 and v4.7.10 shows **no added or removed REST operations**; the changes below are parameters, behavior and security fixes.

### API tokens need the `delete` ability (breaking, v4.6.0)

Since v4.6.0, **every delete through the REST API and the MCP server requires a token with the `delete` ability (or `root`)**. A token with `write` alone can no longer delete resources, environment variables, storages, backups, scheduled tasks or tags, or detach a tag. The same release added token access levels that stack from lower to higher: read, read sensitive, deploy, write, delete, root. A token can be limited to selected projects, environments or resources and never gets more access than its owner.

- If a delete that worked before now fails, check the token's abilities first. Edit the token's permissions to add `delete` (its value stays the same), or create a new token. Do not reach for `root` as a shortcut.
- The registry check and registry logout endpoints also require the `deploy` ability since v4.6.0, like the registry login.
- Deleting a server with `force=true` or `delete_from_provider=true` additionally needs the `write` and `deploy` permissions, per the v4.7.10 OpenAPI.
- The CLI uses the same API tokens, so `coolify ... delete` and `server remove` are subject to the same permission.

### Security fixes to know about (v4.7.6, v4.7.7, v4.7.10)

- **v4.7.6** (marked "update immediately" in the release notes): fixes critical CVEs in dependencies of the Coolify image (PHP, nginx and Node.js upstream, not in Coolify itself). It binds PHP-FPM in the `coolify` container to the loopback interface, and uses the nginx defaults of the `serversideup/php` image: PHP-FPM runs only existing PHP scripts outside `/storage`, responses carry `X-Frame-Options`, `X-Content-Type-Options` and `Referrer-Policy`, and requests for dotfiles and for backup, config, log, SQL and shell files return `403`.
- **v4.7.7:** hardens the first SSO sign-in of accounts that a team invitation created (an instance admin can run `php artisan user:allow-sso-link <email>` when email is not set up). It also keeps preview variables out of **public** previews when their value only resolves to the production value, such as `{{team.KEY}}`. A public preview that used such a variable no longer gets it after the upgrade, so give the preview variable its own value. It also hardens input validation for preview deployments (a preview Docker tag must be a valid image tag, and a preview pull request URL must use http or https).
- **v4.7.10:** binds the DNS ports of the `Pi-hole` service template to `127.0.0.1` by default, so a new Pi-hole on a public server is not an open DNS resolver (set `PIHOLE_DNS_BIND_ADDRESS` to a LAN or VPN address to serve a network). It limits the Git credentials of pull request preview deployments to the application's repository, and updates Laravel (GHSA-8h64-cpq2-9h2g, GHSA-c25c-x5r7-2v5m), `serversideup/php`, nginx and cloudflared.
- **v4.7.11** (2026-12-14, large security release): tightens access checks on each page action and API route, also after a team switch, a lower role, or a removal from a team. It hides secrets and locked values in API responses, the generated Docker Compose file, deployment and backup logs, and emails, so scripts must not expect those values back from the API. It tightens preview deployments of fork pull requests, and it adds a `Weak key` warning for RSA keys under 3072 bits and DSA keys, with `Rotate key` to a new Ed25519 key.
- **v4.7.12** (2026-12-17, current stable; marked "Update immediately"): fixes multiple critical CVEs in dependencies of the Coolify image — PHP (`8.4.28` → `8.4.29`), nginx (`1.31.10` → `1.31.11`), Node.js (`24.22.3` → `24.24.0`) and Symfony components — plus the bundled DOMPurify (`3.5.1`). The release notes say these vulnerabilities are in PHP, nginx, Node.js and other upstream dependencies, not in Coolify itself.
- If you stay on an older 4.7 patch, upgrade to v4.7.12 (at least past v4.7.6 and v4.7.11) and confirm the instance version first; the `coolify_version` metadata tracks reviewed release notes, not the state of each instance.

### Behavior changes

- **Preview runtime variables (v4.7.4):** a preview gets the production runtime variables again when the variable has no preview variable, **except when `PR deployment access` is public**. The deployment log lists each variable that a preview does not get. Combined with the v4.7.7 change above, a public preview never receives production values; set preview-specific values instead.
- **Compose volumes with a variable host path (v4.7.8):** after the upgrade to v4.7.7, a short-syntax Compose volume such as `${DATA}/config:/config` whose variable has a host path value could mount an empty host folder instead of the existing Docker volume. v4.7.8 keeps a volume that the resource had before while its entry exists in `Persistent Storage`, and the deployment log shows a warning. To use the host path instead, copy the data and delete the entry. Check this before upgrading a resource that uses such a variable.
- **Deployment responses (v4.7.10):** the deploy, start and restart endpoints return the uuid of the deployment that is **already queued or in progress**. Before, `POST /api/v1/deploy` could return a `deployment_uuid` that did not exist when the commit was already queued, so `GET /api/v1/deployments/{uuid}` answered 404. **Start and restart answer `429` when the deployment queue is full**; wait and retry later instead of looping.
- **`Restart` and rollbacks (v4.7.11):** before v4.7.11, `Restart` deployed the latest commit instead of the running one, so it undid a rollback ([#12780](https://github.com/coollabsio/coolify/issues/12780)). On older 4.7 patches, do not use restart to bring a rolled-back version back up.
- **Other fixes worth knowing:** v4.7.11 also fixes a password change deleting all API tokens ([#12838](https://github.com/coollabsio/coolify/issues/12838)), and many API errors that returned `500` instead of `422`, validation errors as text instead of lists, or wrong status codes. v4.7.10 fixes the image scan failing with `invalid image reference` for Compose images that use more than one variable, `GET /api/v1/services/{uuid}/storages` returning 500 for services with file storages, and cloned services whose bind-mounted config files were created as directories. v4.7.9 fixes Compose services being attached to every top-level network. v4.7.5 fixes SFTP backup storages on an IPv6 address.

### The `deploy` ability for some API changes (v4.7.11)

Since v4.7.11, some API changes require the `deploy` ability **or write access on the whole team**: proxy redirects, inline Compose files, directory storages, new tags, and GitHub App repository lists. A token that is limited to selected projects, environments or resources and lacks `deploy` can fail on these changes even when it has `write`. If one of them starts failing after the upgrade, check the token's abilities and scope before widening it; add `deploy` rather than `root`.

### New API parameters on existing routes (v4.7.7)

No new routes, only parameters (confirmed in the v4.7.10 OpenAPI):

| Route | Parameter | Behavior |
|---|---|---|
| `DELETE /servers/{uuid}` | `remove_resources_from_server` (query, default `true`) | Only with `force=true`: also removes the containers, volumes and files of the resources from the server. Set `false` to delete the resources only from Coolify and leave them running on the server |
| `DELETE /applications/{uuid}`, `/databases/{uuid}`, `/services/{uuid}` | `delete_backups` (query, default `false`) | Also deletes the storage backups (and, for databases and services, the database backups) on the server and on S3. When `false`, the files stay and Coolify no longer manages them |
| `PATCH /servers/{uuid}` | `public_ipv4`, `public_ipv6` (body, nullable) | Public addresses that DNS checks and DNS records use instead of the server IP, for servers that Coolify reaches over a private network. Ignored for localhost; `null` removes them |

`delete_backups` defaults to `false`, so deleting a resource no longer removes its backup files unless you ask. Decide this on purpose before deleting a database. `remove_resources_from_server` defaults to `true`: a `force=true` server delete still wipes the resources from the server unless you turn it off. The CLI v1.12.0 catalog has no flags for these parameters; use the REST API.

### Operational checks after upgrading to v4.7.x

1. Confirm the instance version, and that it includes v4.7.6 or later if it is internet-facing.
2. Re-check API tokens used for cleanup automation: they need `delete` (v4.6.0+), and should not be `root`.
3. Review public previews that relied on production-valued variables or `{{team.KEY}}`.
4. For Compose apps with a variable in a volume host path, read the deployment log warning and the `Persistent Storage` entry before changing anything.
5. In deploy scripts, treat `429` from start/restart as "queue full, retry later", and read the uuid the API returns instead of assuming a new deployment.
6. For a new Pi-hole template on a public server, confirm DNS is bound to `127.0.0.1` unless you set `PIHOLE_DNS_BIND_ADDRESS`.
7. On v4.7.11+, re-check scoped tokens that change proxy redirects, inline Compose files, directory storages, create tags, or list GitHub App repositories: they need the `deploy` ability or team-wide write access.
8. On v4.7.11+, do not rely on secrets or locked values coming back in API responses, Compose output or logs; they are hidden.

---

## Recent Changes (v4.5.x)

Highlights for operators, based on the [v4.5.0](https://github.com/coollabsio/coolify/releases/tag/v4.5.0) through [v4.5.3](https://github.com/coollabsio/coolify/releases/tag/v4.5.3) releases:

- **Security and access:** v4.5.0 encrypts secrets at rest, scopes deployment queries to the caller's team, and enforces instance IP allow-lists on the MCP endpoint. v4.5.1 uses Cloudflare's client IP for API allow-lists and audit logs when requests pass through Cloudflare. Confirm the source IP behavior before tightening allow-lists behind a proxy.
- **Sensitive API data:** v4.5.2 gates application commands/configuration, service configuration, custom database config, and custom Docker options by team role or the API token's `read:sensitive` ability. Grant that ability only when the operator needs those fields; treat returned values as secrets.
- **Service deletion:** v4.5.1 removed “Remove from Coolify only”. The `delete_from_coolify_only` services API option now returns HTTP 422. Do not use it as a way to unregister an unreachable service; ordinary deletion is designed to work when its server cannot be reached.
- **Timeouts and retries:** v4.5.3 stops retrying HTTP requests that timed out after being sent, to avoid duplicate actions. For state-changing API calls, a timeout is an unknown outcome: inspect the resource/deployment state before manually retrying.
- **Deploy/build fixes:** v4.5.3 preserves a Dockerfile `HEALTHCHECK`, fixes Compose builds whose required variable exists only at runtime, and fixes concurrent Railpack builds. If a deployment fails on these paths, first confirm the instance includes this release before changing the app configuration.
- **Preview variables:** v4.5.2 preserves production values when an existing PR preview is redeployed; newly created previews use their own variables. Check preview-specific environment values when diagnosing differences between a new preview and a redeploy.
- **Updates and recovery:** v4.5.0 adds an automatic database backup before Coolify updates. Still confirm backup health and recovery requirements before a maintenance window. v4.5.1 also adds per-server security patching in beta; inspect server scope and policy before enabling it.
- **v4.4 users:** v4.4.7 fixes multiple critical dependency CVEs. Upgrade at least to that patch if staying on the 4.4 line, or follow the appropriate security patch for the installed release line.

### New REST API operations in v4.5.0

Comparing the official OpenAPI specs for v4.4.7 and v4.5.0, these operations were added. The v4.5.0–v4.5.3 specs show no further added or removed REST operations:

| Operation | Purpose |
|---|---|
| `GET /hostinger/data-centers` | List Hostinger VPS data centers |
| `GET /hostinger/catalog` | List Hostinger VPS plans and prices |
| `GET /hostinger/templates` | List Hostinger OS templates |
| `GET /hostinger/ssh-keys` | List SSH keys in the connected Hostinger account |
| `GET /hostinger/post-install-scripts` | List Hostinger post-install scripts |
| `POST /servers/hostinger` | Purchase a Hostinger VPS and create its Coolify server record |
| `POST /servers/{uuid}/migrate` | Start a server migration to another Coolify instance |
| `GET /servers/{uuid}/transfer` | Check transfer progress/status |
| `GET /servers/import/check` | Check whether a transfer bundle can be imported |
| `POST /servers/import` | Import a server transfer bundle |
| `POST /servers/{uuid}/transfer/complete` | Mark a server transfer complete |

Server migrations run in the background. Check transfer status before treating a migration as complete. Hostinger provisioning can incur provider charges, so inspect the selected plan and data center before calling `POST /servers/hostinger`.

**Other v4.5.0 API contract changes (existing routes):** application updates accept `dockerfile` and `github_app_uuid`; database updates apply `redis_password` and `instant_deploy`; service creation accepts `connect_to_docker_network`. The application write API uses `domains` rather than `fqdn`, and `force_domain_override` is honored for `docker_compose_domains` on create.

### Built-in MCP server (v4.5.0+)

Coolify exposes its MCP server at `https://<coolify-host>/mcp` using Streamable HTTP. This is separate from the REST API base `/api/v1`. The instance MCP setting and the token's team MCP setting must both allow access. The endpoint also obeys the instance IP allow-list.

```bash
# Enable or disable the instance MCP endpoint (requires a root team API token)
coolify mcp enable
coolify mcp disable

# REST API equivalents
curl -sS -X POST -H "Authorization: Bearer $COOLIFY_KEY" "$COOLIFY/mcp/enable"
curl -sS -X POST -H "Authorization: Bearer $COOLIFY_KEY" "$COOLIFY/mcp/disable"
```

Create a team-scoped token and configure the MCP client with the instance URL plus `/mcp` and `Authorization: Bearer <token>`. Use `read` for inventory/inspection, add `read:sensitive` only for supported sensitive output, add `deploy` for deploy/start/stop/restart/cancel actions, and add `delete` only when the agent must delete things (v4.6.0+: `write` alone cannot delete through the API or MCP). Avoid `root` for routine MCP use. Resource-management tools include inventory and discovery (`get_infrastructure_overview`, `search_resources`, `list_unhealthy_resources`), plus application, database, service, deployment, log, and lifecycle operations. Ask `coolify_help` or inspect MCP tool capabilities on the connected instance because available tools depend on version and token permissions. MCP responses do not return environment values or file contents; log summaries are limited and best-effort redacted.

The v4.5.0 release also notes that MCP API-token creation works while REST API access is disabled. This does not remove MCP's own instance/team enablement and IP-allow-list checks.

**Coolify application console command:** v4.5.0 adds Laravel Artisan `php artisan app-key:reencrypt` to re-encrypt stored secrets after rotating `APP_KEY`. It is not a `coolify` CLI subcommand; run it only in the Coolify application container as part of a planned key rotation, after reviewing the release instructions and taking a recoverable backup.

**CLI/API coverage:** the pinned coolify-cli v1.12.0 documents `coolify mcp enable|disable`, and since v1.11.0 it also covers Hostinger provisioning (`coolify server hostinger catalog|data-centers|templates|ssh-keys|post-install-scripts` and `coolify server hostinger create`, see **Server Provisioning on Hostinger** under Servers). Server transfer/migration is still not exposed by the CLI. Use the REST API/OpenAPI schema for those request bodies and permissions; do not invent a CLI equivalent.

### Operational checks after upgrading to v4.5.x

1. Verify the deployed Coolify version before relying on new behavior; the `coolify_version` metadata above tracks reviewed release notes, not the state of each instance.
2. For Cloudflare-proxied API access, validate the IP seen by Coolify before changing allow-lists, and confirm the access path still works.
3. Use least-privilege API tokens. Add `read:sensitive` only for operations that require protected configuration or audit details.
4. After a timed-out mutation, query the affected resource or deployment before issuing another request.
5. Review release-specific breaking changes before deleting services or changing preview environment variables.

## Recent Changes (v4.4.x)

### v4.4.0 — Major feature release
Highlights relevant to CLI/API operators (see the [v4.4.0 release](https://github.com/coollabsio/coolify/releases/tag/v4.4.0)):

- **SQLite** as a standalone database type (experimental)
- **Third-party secret managers** (Doppler, Infisical, HashiCorp Vault). `{{vault.KEY}}` references are resolved at deployment/database start and never stored in Coolify
- **Team audit log** (`GET /audit-events`, admins/owners only; events pruned after 90 days)
- **Database import API** for standalone and service databases (upload, server path, or S3). Upload/start need `write`; a server-path import also needs `deploy`
- **Server roles** (`server_role`: deployment / build / both); `is_build_server` is deprecated. Team setting decides whether builds fall back to the deployment server
- **Docker registry logins** per server (`GET/POST /servers/{uuid}/registries`, `.../{registry}/check`, `DELETE .../{registry}`). Coolify runs `docker login` on the server and does not store the token
- **Preview deployments API** (`GET /applications/{uuid}/previews[/{pr_id}]`, `POST /applications/{uuid}/previews` needs `deploy`)
- Delete a server from its cloud provider: `DELETE /servers/{uuid}?delete_from_provider=true`
- Named volumes for new mounts (existing bind mounts keep their paths)

**Behavior changes to watch:**
- Single-database PostgreSQL restores no longer drop existing objects by default — pass `replace_existing` (`--replace-existing`) to get the old `--clean` behavior; owners/privileges are skipped unless `keep_owners` (`--keep-owners`)
- Env var names must match `[A-Za-z_][A-Za-z0-9_.]*` (invalid build-time names stop builds)
- Container labels use UUIDs (`coolify.applicationUuid`, `coolify.serviceUuid`, `coolify.databaseUuid`); generated container names use an ISO 8601 suffix
- Container log and scheduled-task output endpoints require `read:sensitive` in the API
- Multi-server applications: extra servers must use the same proxy and pull the primary server's image; persistent volumes and Docker Compose apps can no longer be combined with multiple servers

### v4.4.1 – v4.4.6
- v4.4.1: volume backup notifications and missing-volume-backup alerts; Sentinel 1.0.2
- v4.4.2: GitHub Actions runners on deployment+build servers; per-server traffic analytics IP storage controls
- v4.4.3: static-site PR previews fixed; nested Base64 custom labels fixed in API updates
- v4.4.4: optional Cloudflare proxy mode for new DNS records; IPv6 fixes; Infisical reference expansion fix
- v4.4.5: removed the 5 GB free-space requirement that blocked updates
- v4.4.6: pinned PHP base image to fix self-hosted startup failures

## Breaking Changes (v4.3.x)

### v4.3.22 — Host Path Removal
**Removed:** `host_path` configuration for persistent volumes. API requests including `host_path` are now rejected.

```bash
# WRONG (no longer works)
coolify app storage create <uuid> \
  --type persistent \
  --mount-path /data \
  --host-path /opt/data  # ❌ Rejected

# CORRECT (use named volumes only)
coolify app storage create <uuid> \
  --type persistent \
  --mount-path /data \
  --name my-volume
```

### v4.3.21 — Restart Limits Now Opt-In
Restart limits are now **opt-in** for applications, preview deployments, and service applications. Existing resources with the previous default limit of 10 restarts were reset to unlimited.

### v4.3.19 — Sentinel Mandatory
**Sentinel is now mandatory** on regular servers. Existing servers were enabled automatically, and the enable/disable setting became read-only. This is required for upcoming features — Sentinel will have increased responsibilities.

- Sentinel upgraded: 0.0.22 → 1.0.1
- Hourly version checks restored for enabled servers

## CLI Installation

```bash
# Linux/macOS (recommended)
curl -fsSL https://raw.githubusercontent.com/coollabsio/coolify-cli/main/scripts/install.sh | bash

# Homebrew (macOS/Linux)
brew install coollabsio/coolify-cli/coolify-cli

# Windows (PowerShell)
irm https://raw.githubusercontent.com/coollabsio/coolify-cli/main/scripts/install.ps1 | iex

# Go install
go install github.com/coollabsio/coolify-cli/coolify@latest
```

Pin a version on Windows with `$env:COOLIFY_VERSION='v1.12.0'` before `irm ... | iex`. User-local install: `$env:COOLIFY_USER_INSTALL=1`.

## Fundamental Concepts

### Authentication

**CLI:**
- Contexts store HOST + TOKEN
- HOST is WITHOUT `/api/v1` (CLI adds it automatically)
- Token obtained at: Coolify Dashboard → Security → API Tokens

**REST API:**
- Base endpoint: `https://YOUR-HOST/api/v1` (always with `/api/v1`)
- Header: `Authorization: Bearer YOUR_TOKEN`

**Token abilities (least privilege):** `read`, `read:sensitive`, `deploy`, `write`, `delete`, `root` (higher levels include the lower ones). Since Coolify v4.6.0 every delete through the API or MCP needs `delete` (or `root`); `write` alone cannot delete. See **Recent Changes (v4.6.x – v4.7.x)**.

### Configuration with pipe in token

Coolify tokens often contain `|` (e.g., `3|abc123...`). Never use `source .env`.

```bash
# Safe .env reading
COOLIFY_KEY=$(sed -n 's/^COOLIFY_KEY=//p' .env)
COOLIFY=$(sed -n 's/^COOLIFY=//p' .env)
```

### Global Flags

All commands support these flags (match coolify-cli v1.12.0):

```bash
--context <name>              # Use specific context instead of default
--token <token>               # Override authentication token
--format table|json|pretty    # Output format (default: table)
-s, --show-sensitive          # Reveal masked fields (tokens, passwords, keys, IPs, emails) in any format — v1.11.0+
--debug                       # Enable debug mode
```

Config file holds plaintext tokens — never commit `~/.config/coolify/config.json` (Windows: `%APPDATA%\coolify\config.json`).

---

## Image Vulnerability Scanning (v4.7.0+)

Coolify v4.7.0 added native container image scanning, with follow-up fixes and controls in v4.7.1–v4.7.3. Syft creates the SBOM and Grype checks it against the vulnerability database on the server. Images and SBOMs are not sent to a third party. Scanning is **off by default**, enabled per server, and covers that server's applications, databases, and services unless an application opts out. If an application builds on a separate build server, enable scanning there too.

Prerequisites and operational impact:

- Server must reach Docker Hub for `anchore/syft`, `anchore/grype`, `regclient/regctl`, and `alpine`, plus `grype.anchore.io` for the vulnerability database.
- A scan can use up to 1 CPU and 1 GB RAM by default (v4.7.3 adds configurable CPU/time limits; v4.7.2 added memory tuning). Scanner data uses about 1.2 GB plus temporary image space.
- Team admin/owner enables scanning on a server. Coolify scans daily and on deploy/start events; users with resource write access can scan an individual resource and set application rules.
- Deploy blocking is application-only and defaults off. `On` blocks new exploited/likely-exploited findings; `Strict` also blocks fixable critical/high and optionally medium findings. Set the behavior for failed scans deliberately.
- Findings, status, recommended versions, and scan timestamps appear in resource Security pages and the team Security page. Notifications can deliver daily summaries and urgent findings.

### API coverage

Coolify v4.7.3 OpenAPI documents the following endpoints. Replace `$COOLIFY` with the API base including `/api/v1`. The server image-scanning GET/PATCH requires team admin/owner; read endpoints need `read`; PATCH needs `write`.

```bash
# Read / change server scanning and scanner limits
curl -sS -H "Authorization: Bearer $COOLIFY_KEY" \
  "$COOLIFY/servers/{server_uuid}/image-scanning"
curl -sS -X PATCH -H "Authorization: Bearer $COOLIFY_KEY" \
  -H 'Content-Type: application/json' \
  -d '{"is_image_scan_enabled":true,"image_scan_memory_mb":2048}' \
  "$COOLIFY/servers/{server_uuid}/image-scanning"

# Team-wide resource statuses; optional comma-separated status filter
curl -sS -H "Authorization: Bearer $COOLIFY_KEY" \
  "$COOLIFY/vulnerabilities?status=update_now,security_update"

# Per-resource findings; supported query filters include state, severity,
# image, search, page, and per_page
curl -sS -H "Authorization: Bearer $COOLIFY_KEY" \
  "$COOLIFY/applications/{app_uuid}/vulnerabilities?severity=critical,high"
curl -sS -H "Authorization: Bearer $COOLIFY_KEY" \
  "$COOLIFY/databases/{database_uuid}/vulnerabilities"
curl -sS -H "Authorization: Bearer $COOLIFY_KEY" \
  "$COOLIFY/services/{service_uuid}/vulnerabilities"
```

`PATCH /servers/{uuid}/image-scanning` supports `is_image_scan_enabled`, `image_scan_memory_mb` (`1024`, `2048`, `4096`, `8192`), `image_scan_syft_timeout`, `image_scan_grype_timeout`, and `image_scan_cpus` in current v4.7.3. Confirm allowed values in that instance's OpenAPI before setting limits. `PATCH /applications/{uuid}` supports the per-app `is_image_scan_enabled` toggle; `PATCH /team` supports `scan_images_on_new_servers`. The API exposes reading results and changing server/app/team settings, but the documented endpoints do not expose a manual “scan now” action, finding ignore management, or deploy-rule management; use UI/MCP for those unless the instance's OpenAPI adds routes.

#### Response shape (`GET /applications/{app_uuid}/vulnerabilities`, verified on v4.7.11)

- `security`: `{ status: "ok", label: "No action needed", problem_count: 0, critical_count, high_count, medium_count, exploited_count, checked_at }`
- `images[]`: `[{ scan_uuid, image_ref: "{app_uuid}:{commit_sha}", scan_status: "completed", scanned_at, security_status }]`
- `findings[]` and `pagination` (`page`, `per_page`, `total`)

Always query `/{applications|databases|services}/{uuid}/vulnerabilities` or `/vulnerabilities` — routes such as `/security/applications/{uuid}`, `/applications/{uuid}/security`, or `/security/scans` return `404`. When scanning is enabled on the server, a new deploy logs `Image scan: passed.` and updates `images[].image_ref` as soon as the deployment status reaches `finished`.

### API-only workflow, no CLI subcommands

The CLI v1.12.0 catalog (`llms-full.txt` on that tag, also `main`) has no vulnerability/image-scanning commands. Use REST for server configuration and reading results. The native Coolify MCP tools `manage_image_scanning` and `get_vulnerabilities` are another supported integration route when MCP is enabled and token permissions allow it.

---

## CLI Operations

### Utility Commands

```bash
# Update CLI to latest version
coolify update

# Show current CLI version
coolify version

# Show configuration file location (no subcommand; since v1.12.0 `config` also has coolify.json subcommands)
coolify config

# Generate shell completion
coolify completion bash   # or: zsh, fish, powershell
```

### Context Management

Since CLI v1.11.0, fields the CLI marks sensitive (tokens, passwords, private keys, secrets, IPs, emails) are masked as `********` by default in every output format — `table`, `json`, and `pretty`. Pass `-s` / `--show-sensitive` to reveal them. `coolify context get` uses the token-free view and never prints the saved API token, even with `--show-sensitive`. The config file still stores plaintext tokens — do not commit it.

```bash
# List all configured contexts (redacted by default — v1.8.0+ security fix)
coolify context list
coolify context list --show-sensitive  # reveal tokens

# Add new context
coolify context add <context_name> <url> <token>
coolify context add -d my-coolify http://192.168.1.100:8000 "$TOKEN"  # -d sets as default
coolify context add -f prod https://prod.coolify.io "$TOKEN"          # -f force overwrite

# For Coolify Cloud
coolify context set-token cloud <token>

# Get context details
coolify context get <context_name>

# Delete context
coolify context delete <context_name>

# Update context token
coolify context set-token <context_name> <new_token>

# Set default context
coolify context set-default <context_name>
coolify context use <context_name>  # alias

# Update context properties
coolify context update <context_name> --name <new_name>
coolify context update <context_name> --url <new_url>
coolify context update <context_name> --token <new_token>

# Verify connection and authentication
coolify context verify

# Get Coolify API version
coolify context version
```

### Projects

Primary form is singular `coolify project` (alias `projects` still works).

```bash
# List all projects
coolify project list

# Get project details / environments
coolify project get <uuid>
coolify project environments list <project_uuid>

# Create new project
coolify project create --name "My Project" --description "Description"

# Get one environment and its applications, databases and services (v1.10.0+, alias: env)
coolify project environments get <project_uuid> <environment_name_or_uuid>
```

### Resources

```bash
# List all resources (apps, databases, services)
coolify resource list
```

### Command aliases (v1.10)

Prefer primary forms from `llms.txt`. These aliases still work:

- `coolify app` | `apps` | `application` | `applications`
- `coolify service` | `services` | `svc`
- `coolify database` | `databases` | `db` | `dbs`
- `coolify project` | `projects`
- `coolify resource` | `resources`
- `coolify server` | `servers`
- `coolify teams` | `team`
- `coolify github` | `gh` (and GitLab: `gitlab` | `gl` | `gitlab-app`)
- `coolify audit` | `audit-events` | `audit-log`
- `coolify integration-token` | `integration-tokens`
- `coolify server registry` | `registries`; `coolify database import` | `imports`

---

## Applications

### List and View

```bash
# List all applications
coolify app list

# Get application details
coolify app get <uuid>
```

### Create Application

#### From Public Git Repository

```bash
coolify app create public \
  --server-uuid <uuid> \
  --project-uuid <uuid> \
  --environment-name production \
  --git-repository "https://github.com/user/repo" \
  --git-branch main \
  --build-pack nixpacks \
  --ports-exposes 3000 \
  --domains "app.example.com" \
  --instant-deploy

# Build packs: nixpacks, static, dockerfile, dockercompose
# Additional flags:
#   --name, --description, --base-directory, --publish-directory
#   --build-command, --start-command, --install-command
#   --health-check-enabled, --health-check-path
#   --limits-memory, --limits-cpus, --ports-mappings
#   --git-commit-sha, --destination-uuid, --dockerfile-target-build
#   --tag, --tags (for tagging)
#   --compose-domain <service>=<url> (for Docker Compose)
```

#### From Private GitHub Repository (via GitHub App)

```bash
coolify app create github \
  --server-uuid <uuid> \
  --project-uuid <uuid> \
  --environment-name production \
  --github-app-uuid <github-app-uuid> \
  --git-repository "owner/repo" \
  --git-branch main \
  --build-pack nixpacks \
  --ports-exposes 3000
```

#### From Private Repository (via Deploy Key)

```bash
coolify app create deploy-key \
  --server-uuid <uuid> \
  --project-uuid <uuid> \
  --environment-name production \
  --private-key-uuid <key-uuid> \
  --git-repository "git@github.com:owner/repo.git" \
  --git-branch main \
  --build-pack nixpacks \
  --ports-exposes 3000
```

#### From Dockerfile

```bash
coolify app create dockerfile \
  --server-uuid <uuid> \
  --project-uuid <uuid> \
  --environment-name production \
  --dockerfile "FROM node:20\nCOPY . .\nRUN npm install\nCMD [\"npm\", \"start\"]"
```

#### From Docker Image

```bash
coolify app create dockerimage \
  --server-uuid <uuid> \
  --project-uuid <uuid> \
  --environment-name production \
  --docker-registry-image-name nginx \
  --docker-registry-image-tag latest \
  --ports-exposes 80
```

### Update Application

```bash
coolify app update <uuid> \
  --name "New Name" \
  --description "New description" \
  --git-branch develop \
  --git-repository "https://github.com/user/repo" \
  --domains "app.example.com,www.example.com" \
  --compose-domain web=https://web.example.com \
  --build-command "npm run build" \
  --start-command "npm start" \
  --install-command "npm install" \
  --base-directory "/app" \
  --publish-directory "/app/dist" \
  --dockerfile "FROM node:20..." \
  --docker-image nginx \
  --docker-tag latest \
  --ports-exposes "3000,8080" \
  --ports-mappings "3000:3000" \
  --health-check-enabled \
  --health-check-path "/health"
```

### Per-Domain Internal Port Overrides (v4.3.15+)

Applications, Docker Compose services, and preview deployments now support internal port overrides per domain. Public URLs remain portless while internal routing uses the specified port.

```bash
# Via API: PATCH /api/v1/applications/{uuid}
# Use domains array with port_override field
curl -sS -X PATCH -H "Authorization: Bearer $COOLIFY_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "domains": [
      {"fqdn": "app.example.com", "port_override": 3000},
      {"fqdn": "api.example.com", "port_override": 8080}
    ]
  }' \
  "$COOLIFY/applications/{uuid}"

# Note: The UI shows effective ports and warns about unrecognized ports
# Works with both Traefik and Caddy proxies
```

### Lifecycle Management

```bash
# Start application
coolify app start <uuid>

# Stop application
coolify app stop <uuid>

# Restart application
coolify app restart <uuid>

# Delete application (token needs the `delete` ability or `root` since Coolify v4.6.0)
coolify app delete <uuid>
coolify app delete <uuid> -f  # skip confirmation

# Move to another environment
coolify app move <uuid> --environment-uuid <env-uuid>
```

### Application Logs

```bash
# Get logs
coolify app logs <uuid>

# Follow logs (like tail -f)
coolify app logs <uuid> -f

# Limit lines (or use 'all' / -1 for unlimited — v4.3.20+)
coolify app logs <uuid> -n 50
coolify app logs <uuid> -n all

# Show timestamps
coolify app logs <uuid> --show-timestamps

# Logs for specific Docker Compose service
coolify app logs <uuid> --service web
```

### Application Tags

```bash
# List tags
coolify app tag list <uuid>

# Add tag
coolify app tag add <uuid> <tag-name>

# Remove tag
coolify app tag remove <uuid> <tag-name>
```

### Application Environment Variables

```bash
# List all env vars
coolify app env list <uuid>

# Get specific env var
coolify app env get <uuid> <env_uuid_or_key>

# Create env var
coolify app env create <uuid> \
  --key API_KEY \
  --value secret123 \
  --preview \
  --build-time \
  --runtime \
  --comment "API key for external service" \
  --is-literal \
  --is-multiline

# Update env var
coolify app env update <uuid> <env_uuid_or_key> \
  --value new-value \
  --key NEW_KEY  # optional, for renaming

# Delete env var
coolify app env delete <uuid> <env_uuid>
coolify app env delete <uuid> <env_uuid> --force

# Sync from .env file (updates existing, creates new, keeps others)
coolify app env sync <uuid> --file .env
coolify app env sync <uuid> --file .env.production --build-time --runtime --preview --is-literal
# short form also valid: -f .env
```

### Application Storage

```bash
# List storages
coolify app storage list <uuid>

# Create persistent volume (named volume only — host_path removed in v4.3.22)
coolify app storage create <uuid> \
  --type persistent \
  --mount-path /data \
  --name my-volume

# Create file mount
coolify app storage create <uuid> \
  --type file \
  --mount-path /app/config.json \
  --content '{"key": "value"}'

# Create directory mount
coolify app storage create <uuid> \
  --type file \
  --mount-path /app/config \
  --is-directory \
  --fs-path /opt/config

# Update storage
coolify app storage update <uuid> \
  --uuid <storage-uuid> \
  --type persistent \
  --is-preview-suffix-enabled

# Delete storage
coolify app storage delete <uuid> <storage-uuid>
```

### Application Deployments

```bash
# List deployments
coolify app deployments list <uuid>

# Get deployment logs (latest)
coolify app deployments logs <uuid>

# Get specific deployment logs
coolify app deployments logs <uuid> <deployment-uuid>

# Follow deployment logs
coolify app deployments logs <uuid> -f

# Limit lines
coolify app deployments logs <uuid> -n 50

# Show debug logs
coolify app deployments logs <uuid> --debuglogs
```

### Application Previews

Full CRUD since CLI v1.9.0 (logs since v1.10.0). Requires Coolify v4.4.0+ for list/get/create (`create` needs a token with `deploy`).

```bash
# List / get preview deployments
coolify app previews list <app_uuid>
coolify app previews get <app_uuid> <pr_id>

# Open (or redeploy) a preview and queue its deployment (aliases: open, deploy)
coolify app previews create <app_uuid> 42 --git-type github
coolify app previews create <app_uuid> 42 --git-type bitbucket --commit 1a2b3c4d
coolify app previews create <app_uuid> 42 --docker-tag pr-42     # Docker Image apps
coolify app previews create <app_uuid> 42 --git-type gitlab --no-deploy
# --git-type github|gitlab|gitea|bitbucket (not needed for GitHub App / GitLab App sources)
# --url <pr-url>, --force (rebuild without cache)

# Replace the domains of a preview (--domains and --compose-domain are mutually exclusive)
coolify app previews update <app_uuid> 42 --domains "pr-42.example.com"
coolify app previews update <app_uuid> 42 --compose-domain web=https://pr-42.example.com
coolify app previews update <app_uuid> 42 --domains "pr-42.example.com" --force-domain-override

# Runtime logs of a preview (v1.10.0+)
coolify app previews logs <app_uuid> 42
coolify app previews logs <app_uuid> 42 -n -1 --show-timestamps   # -1 = all lines
coolify app previews logs <app_uuid> 42 -f --service web

# Delete preview deployment
coolify app previews delete <app_uuid> <pr_id>
coolify app previews delete <app_uuid> <pr_id> --force

# API equivalent for logs (v4.3.23+; token needs read:sensitive since v4.4.0): lines (int or "all"), timestamps (bool)
curl -sS -H "Authorization: Bearer $COOLIFY_KEY" \
  "$COOLIFY/applications/{uuid}/previews/{pr_id}/logs?lines=100&timestamps=true"
```

### Application Secret Manager (v1.10.0+)

Point an application at an external secret manager (Doppler, Infisical, HashiCorp Vault). Create the integration token first (see [Secret Manager Integration Tokens](#secret-manager-integration-tokens)), then reference secrets as `{{vault.KEY}}` in env values. Values are resolved at deployment and never stored in Coolify.

```bash
coolify app secret-manager set <app_uuid> --integration-token <token_uuid>
coolify app secret-manager set <app_uuid> --integration-token <token_uuid> \
  --settings '{"mount":"secret","path":"apps/web"}'

# --settings per provider (JSON object):
#   doppler    {"project":"...","config":"..."}   (required for service account tokens)
#   infisical  {"project_id":"...","environment":"...","secret_path":"/"}
#   vault      {"mount":"...","path":"..."}
```

---

## Databases

### List and View

```bash
# List all databases
coolify database list

# Get database details
coolify database get <uuid>
```

### Create Database

```bash
# Supported types: postgresql, mysql, mariadb, mongodb, redis, keydb, clickhouse, dragonfly, sqlite (v1.10.0+)

coolify database create postgresql \
  --server-uuid <uuid> \
  --project-uuid <uuid> \
  --environment-name production \
  --name mydb \
  --description "Production database" \
  --image postgres:16 \
  --instant-deploy \
  --is-public \
  --public-port 5432 \
  --limits-memory 2g \
  --limits-cpus 2

# Database-specific flags available (postgres-user, mysql-root-password, etc.)
# Supports --tag and --tags for tagging

# SQLite (Coolify v4.4.0+, experimental) — no --is-public / --public-port
coolify database create sqlite \
  --server-uuid <uuid> \
  --project-uuid <uuid> \
  --environment-name production \
  --sqlite-databases app.db,cache.db
```

### Update and Delete

```bash
# Update database configuration
coolify database update <uuid> --name "New Name"
coolify database update <uuid> --sqlite-databases app.db,cache.db  # SQLite only

# Delete database
coolify database delete <uuid> \
  --delete-configurations \
  --delete-volumes \
  --docker-cleanup \
  --delete-connected-networks
```

### Lifecycle Management

```bash
coolify database start <uuid>
coolify database stop <uuid>
coolify database restart <uuid>
coolify database logs <uuid>
coolify database move <uuid> --environment-uuid <env-uuid>
```

### Database Tags

```bash
coolify database tag list <uuid>
coolify database tag add <uuid> <tag-name>
coolify database tag remove <uuid> <tag-name>
```

### Database Environment Variables

```bash
# Same structure as app env commands
coolify database env list <uuid>
coolify database env get <uuid> <env_uuid_or_key>
coolify database env create <uuid> --key DB_DEBUG --value true
coolify database env update <uuid> <env_uuid_or_key> --value new-value
coolify database env delete <uuid> <env_uuid> --force
coolify database env sync <uuid> --file .env
```

### Database Storage

```bash
# Same structure as app storage commands
coolify database storage list <uuid>
coolify database storage create <uuid> --type persistent --mount-path /data
coolify database storage update <uuid> --uuid <storage-uuid> --type persistent
coolify database storage delete <uuid> <storage-uuid>
```

### Database Backups

> **Retention storage units:** `--retention-max-storage-locally` / `--retention-max-storage-s3` are **float64 GB** (e.g. `1` or `10`). Do **not** pass suffixes like `1GB` / `10GB`.
>
> **v4.3.18+**: S3-only volume archives stream directly to S3 (no temporary local disk required).
>
> **v4.3.18+**: Configurable alerts when scheduled backups miss X days (see `--alert-after-missing-days`).

```bash
# List backup configurations
coolify database backup list <uuid>

# Create backup configuration
coolify database backup create <uuid> \
  --frequency "0 2 * * *" \
  --enabled \
  --save-s3 \
  --s3-storage-uuid <uuid> \
  --databases-to-backup "db1,db2" \
  --dump-all \
  --retention-amount-locally 10 \
  --retention-days-locally 7 \
  --retention-max-storage-locally 1 \
  --retention-amount-s3 30 \
  --retention-days-s3 30 \
  --retention-max-storage-s3 10 \
  --timeout 3600 \
  --disable-local-backup

# Update backup configuration
coolify database backup update <uuid> <backup-uuid> --frequency "0 3 * * *"

# Delete backup configuration
coolify database backup delete <uuid> <backup-uuid>

# Trigger immediate backup
coolify database backup trigger <uuid> <backup-uuid>

# List backup executions
coolify database backup executions <uuid> <backup-uuid>

# Delete backup execution
coolify database backup delete-execution <uuid> <backup-uuid> <execution-uuid>
```

### Database Import (Restore) — v1.10.0+

Requires Coolify v4.4.0+. Give `start` **exactly one** source: `--file`, `--upload-id`, `--s3-storage-uuid` + `--s3-path`, or `--server-path`. Uploading and starting need a token with `write`; `--server-path` also needs `deploy`. Local files max 10 GiB (uploaded in 10 MB chunks).

```bash
# Upload a local dump and import it, waiting for the result (non-zero exit on failure)
coolify database import start <database_uuid> --file ./dump.sql.gz --wait

# Two-step: upload first (prints an upload ID), then import
coolify database import upload <database_uuid> ./dump.sql.gz
coolify database import start <database_uuid> --upload-id <upload_id>

# From S3 storage or from a file already on the database's server
coolify database import start <database_uuid> --s3-storage-uuid <s3-uuid> --s3-path /backups/db.dump
coolify database import start <database_uuid> --server-path /path/on/server/db.dump

# Check status (activity ID is printed by start); --wait to follow, --poll-interval (default 3s)
coolify database import status <database_uuid> <activity_id> --wait

# Restore options
#   --dump-all              backup contains all databases
#   --replace-existing      PostgreSQL: drop matching objects first (old --clean behavior; off by default since v4.4.0)
#   --keep-owners           PostgreSQL: restore owners and privileges
#   --restore-mysql-users   MySQL/MariaDB all-databases: also restore users/passwords/privileges
#   --sqlite-database app.db  SQLite: target database file
```

---

## Services (One-Click)

### List and View

```bash
# List all services
coolify service list

# Get service details
coolify service get <uuid>

# List available service types
coolify service create --list-types
```

### Create Service

```bash
# Examples: wordpress-with-mysql, ghost, n8n, etc.
coolify service create wordpress-with-mysql \
  --server-uuid <uuid> \
  --project-uuid <uuid> \
  --environment-name production \
  --name "My WordPress" \
  --description "Company blog" \
  --docker-compose "custom compose content" \
  --destination-uuid <uuid> \
  --instant-deploy \
  --tag production \
  --tags "blog,cms"
```

### Lifecycle Management

```bash
coolify service start <uuid>
coolify service stop <uuid>
coolify service restart <uuid>
coolify service delete <uuid>
coolify service move <uuid> --environment-uuid <env-uuid>

# Get logs (requires sub-service name)
coolify service logs <uuid> --sub-service-name wordpress
```

### Service Tags

```bash
coolify service tag list <uuid>
coolify service tag add <uuid> <tag-name>
coolify service tag remove <uuid> <tag-name>
```

### Service Applications (sub-resources)

```bash
# List applications in service
coolify service application list <service-uuid>

# Get application details
coolify service application get <service-uuid> <app-uuid>

# Update application
coolify service application update <service-uuid> <app-uuid>

# Get logs (-n/--lines, default 100 — v1.10.0+)
coolify service application logs <service-uuid> <app-uuid>
coolify service application logs <service-uuid> <app-uuid> -n 500

# Lifecycle
coolify service application start <service-uuid> <app-uuid>
coolify service application restart <service-uuid> <app-uuid>
coolify service application stop <service-uuid> <app-uuid>
```

### Service Databases (sub-resources)

```bash
# List databases in service
coolify service database list <service-uuid>

# Get database details
coolify service database get <service-uuid> <db-uuid>

# Update database (image, log drain, public access)
coolify service database update <service-uuid> <db-uuid>

# Get logs
coolify service database logs <service-uuid> <db-uuid>

# Lifecycle
coolify service database start <service-uuid> <db-uuid>
coolify service database restart <service-uuid> <db-uuid>
coolify service database stop <service-uuid> <db-uuid>

# Import a backup into a service database (v1.10.0+, same source/option flags as `database import start`)
coolify service database import start <service-uuid> <db-uuid> \
  --s3-storage-uuid <s3-uuid> --s3-path /backups/db.dump
coolify service database import upload <service-uuid> <db-uuid> ./dump.sql.gz
coolify service database import status <service-uuid> <db-uuid> <activity_id> --wait
```

### Service Environment Variables

```bash
# Same structure as app env (without --preview)
coolify service env list <uuid>
coolify service env get <uuid> <env_uuid_or_key>
coolify service env create <uuid> --key KEY --value value --build-time --runtime
coolify service env update <uuid> <env_uuid_or_key> --value new-value
coolify service env delete <uuid> <env_uuid> --force
coolify service env sync <uuid> --file .env --build-time --runtime
```

### Service Storage

```bash
coolify service storage list <uuid>

# Requires --resource-uuid (app or db that owns the storage)
coolify service storage create <uuid> \
  --resource-uuid <app-or-db-uuid> \
  --type persistent \
  --mount-path /data

coolify service storage update <uuid> --uuid <storage-uuid> --type persistent
coolify service storage delete <uuid> <storage-uuid>
```

---

## CLI v1.12.0 Commands That Need Coolify v4.8.0-rc

These commands are in the tagged CLI v1.12.0 catalog, but their server endpoints are only in the Coolify v4.8.0-rc line: metrics, traffic, `coolify.json` and static archive routes since **v4.8.0-rc.1**; trusted publishing (`POST /api/v1/auth/oidc/token`) since **v4.8.0-rc.2**. None of them is in the v4.7.12 OpenAPI. Check the instance version (`coolify context version`) before using them, and do not assume they work on Coolify v4.7.x. The v4.8.0-rc line itself is pre-release; see [references/pre-release.md](references/pre-release.md).

### Metrics and Traffic (Coolify v4.8.0-rc.1+)

```bash
# Server metrics: --types is comma-separated (cpu, memory, disk, network, load; API default: cpu,memory)
coolify server metrics <server_uuid>
coolify server metrics <server_uuid> --types cpu,memory,disk --minutes 60

# Application and database CPU and memory metrics
coolify app metrics <uuid>
coolify database metrics <uuid> --from 2026-12-18T08:00:00Z --to 2026-12-18T12:00:00Z

# --minutes: minutes of history before now (API default: 10); cannot be used with --from or --to
# --from / --to: ISO 8601; --to defaults to now and needs --from

# Traffic analytics: --range 24h, 7d or 30d (default 24h)
coolify app traffic <uuid> --range 7d
coolify service traffic <uuid>
```

### `coolify.json` Config as Code (Coolify v4.8.0-rc.1+)

`coolify.json` is a versioned file that defines the resources of a project environment. Without a subcommand, `coolify config` still prints the CLI configuration file path.

```bash
coolify config export <environment_uuid> -o coolify.json   # export has no secret values; needs read:sensitive
coolify config plan <environment_uuid> -f coolify.json     # compare the file with the environment (- reads stdin)
coolify config apply <link_uuid> -f coolify.json           # plan and apply (-f: file for an api link, - reads stdin)

coolify config link create --project <project> --environment <environment> --mode api
# --mode api|git (default api); git mode: --branch, --repository, --server-uuid, --destination-uuid,
#   --file-path (default coolify.json), --source-type public|github_app|gitea_app|deploy_key, --source-uuid
# --auto-apply applies safe changes automatically
coolify config link get <link_uuid>
coolify config link update <link_uuid> --auto-apply --server-uuid <server_uuid>
coolify config link delete <link_uuid> -f                  # disconnect; the resources stay
coolify config revisions <link_uuid>                      # newest first

coolify config approve <revision_uuid>                    # approve a revision that waits for approval
coolify config approve <revision_uuid> --delete-data <key> -f   # also delete data of a removed resource (repeatable)
coolify config retry <revision_uuid>                      # plan the file of a revision again
coolify config release <revision_uuid>                    # release a stuck apply (team admin)
coolify config suspend <link_uuid>                        # pause sync; paused resources can be edited in Coolify again (team admin)
coolify config resume <link_uuid> --confirm               # resume and apply the file
```

`approve --delete-data` deletes the data of removed resources, and `apply` can change or remove resources: run `plan` first and review it.

### Static Folder Deploy (Coolify v4.8.0-rc.1+)

```bash
coolify deploy ./dist                                     # pack the folder and deploy it as a static site
coolify deploy ./dist --project <project-uuid> --server <server-uuid> --domain https://site.example.com
coolify deploy ./dist --app <app_uuid>                    # deploy to this static site instead of the linked one
coolify deploy ./dist --spa --name my-site --environment production --no-link
```

- Without a folder argument, `coolify deploy` packs the **current folder**. An argument that is not a folder fails with `"..." is not a folder`.
- The folder is uploaded as a `.tar.gz`. `node_modules` and hidden files and folders (`.env`, `.git`, ...) are skipped, except `.well-known`. Symlinks are not allowed. Put `index.html` at the root.
- The first deploy creates a static site application and writes `.coolify.json` in the current working directory (context name and application UUID), so later deploys from there update the same application. In another context a new application is created. `--no-link` skips writing it.
- `--domain`, `--environment`, `--name`, `--project`, `--server` and `--spa` only apply to a new application; they are ignored when deploying to an existing one.
- Because the folder is uploaded and published, review its content before deploying, including files that are not hidden.

### CI OIDC Trusted Publishing (Coolify v4.8.0-rc.2+)

From the v1.12.0 `llms.txt`: set `COOLIFY_URL=<instance_url>` and leave the token empty. When no `--token` and no context token is set, the CLI exchanges the OIDC ID token of the CI job for a short-lived API token (kept in memory only):

- GitHub Actions: add `permissions: id-token: write` to the job
- GitLab CI and others: put the ID token in `COOLIFY_ID_TOKEN` (GitLab `id_tokens:`)
- The audience defaults to the instance URL (its origin); override it with `COOLIFY_OIDC_AUDIENCE`
- Add the trusted publisher in Coolify at `Security` > `API Tokens` > `Trusted publishers` (the v4.8.0-rc.2 release notes call the menu `Keys & Tokens`); check it with `coolify context verify`
- The v4.8.0-rc.2 notes say the exchanged token expires after 15 minutes by default

On an instance without trusted publishing, the exchange fails with HTTP 404 (`this Coolify instance does not support trusted publishing`); upgrade Coolify or configure an API token. A `--context` flag or a configured token takes precedence over this flow.

---

## Deployments

### Deploy Resources

```bash
# Deploy by UUID
coolify deploy uuid <uuid>
coolify deploy uuid <uuid> --force
coolify deploy uuid <uuid> --pull-request-id 123
coolify deploy uuid <uuid> --docker-tag 1.2.3  # requires Coolify 4.0.0-beta.471+

# Deploy by name (easier)
coolify deploy name my-application
coolify deploy name my-application --force

# Deploy multiple at once
coolify deploy batch api,worker,frontend
coolify deploy batch api,worker --force
```

### Monitor Deployments

```bash
# List all deployments
coolify deploy list

# Get deployment details
coolify deploy get <deployment-uuid>

# Cancel deployment
coolify deploy cancel <deployment-uuid>
coolify deploy cancel <deployment-uuid> -f
```

---

## Servers

### List and View

```bash
# List all servers
coolify server list
coolify servers list  # alias

# Get server details
coolify server get <uuid>

# List resources deployed on the server (v1.9.0+ shape)
coolify server get <uuid> --resources
coolify server get <uuid> --resources --format json | jq -r '.[] | "\(.type)\t\(.name)\t\(.status)"'
# Since CLI v1.9.0 this calls GET /servers/{uuid}/resources and returns a flat JSON array of
# {id, uuid, name, type, status, created_at, updated_at} — it no longer prints the server
# details, and there is no top-level `resources` key (old: GET /servers/{uuid}?resources=true).

# Get server domains
coolify server domains <uuid>
```

### Add and Remove

```bash
# Add new server
coolify server add <name> <ip> <private_key_uuid>
coolify server add myserver 192.168.1.100 <key-uuid> -p 22 -u root --validate
coolify server add builder 192.168.1.101 <key-uuid> --server-role build   # v1.9.0+

# Update a server (only the given flags change)
coolify server update <uuid> --server-role deployment   # deployment|build|both
# 'deployment' requires another usable build server in the team.
# --is-build-server is deprecated (true → build, false → both) and cannot be combined with --server-role.
# Other flags: --name, --description, --ip, --port, --user, --private-key-uuid, --proxy-type, ...

# Remove server
coolify server remove <uuid>
coolify server remove <uuid> --force                          # also delete all resources on it (v1.9.0+)
coolify server remove <uuid> --force --delete-from-provider   # also delete the VM at Hetzner/Vultr/DigitalOcean — irreversible

# Validate server connection
coolify server validate <uuid>
```

### Server Docker Registries (v1.9.0+)

Requires Coolify v4.4.0+. Coolify runs `docker login` on the server and does not store the password. There is **no password flag** — pipe it with `--password-stdin` or enter it at the no-echo prompt.

```bash
# List registry logins and which resources use them (token needs read:sensitive; -s shows usernames)
coolify server registry list <server_uuid>

# Log in on one or more servers
echo "$GHCR_TOKEN" | coolify server registry login <server_uuid> \
  --registry ghcr.io --username octocat --password-stdin
coolify server registry login <uuid_1> <uuid_2> --registry registry.example.com:5000 -u deploy

# Check that a saved login still works / log out
coolify server registry check <server_uuid> ghcr.io
coolify server registry logout <server_uuid> ghcr.io -f
```

### Server Destinations

```bash
# List destinations
coolify server destinations list <server-uuid>

# Create destination
coolify server destinations create <server-uuid>
```

### Cloud Providers

```bash
# List provider options and provision servers
coolify server hetzner
coolify server digitalocean
coolify server vultr

# Optional: pass --cloud-init '<yaml>' on create (see Cloud-init Scripts)
```

### Server Provisioning on Hostinger (CLI v1.11.0+)

The CLI can now buy a Hostinger VPS and register it in Coolify. This needs a Hostinger cloud token stored in Coolify (`coolify cloud-token create --provider hostinger`) and a Coolify instance with the v4.5.0 Hostinger routes (`/hostinger/*`, `POST /servers/hostinger`).

> **Paid, recurring purchase.** `coolify server hostinger create` buys a VPS that renews until cancelled in Hostinger. Confirm the plan, billing period, data center, and price with the operator before running it, and **do not pass `--force` / `-f`** — that flag skips the purchase confirmation. Declining the prompt, an empty answer, or EOF sends no request.

```bash
# 1. Inspect what you are about to buy (every listing takes the cloud token UUID)
coolify cloud-token list
coolify server hostinger catalog <cloud_token_uuid>            # alias: plans — item_id is the value for --item-id
coolify server hostinger data-centers <cloud_token_uuid>
coolify server hostinger templates <cloud_token_uuid>          # OS images
coolify server hostinger ssh-keys <cloud_token_uuid>           # key contents hidden unless --show-sensitive
coolify server hostinger post-install-scripts <cloud_token_uuid>

# 2. Buy the VPS and add it as a server (paid, recurring)
coolify server hostinger create \
  --cloud-token <cloud_token_uuid> \
  --item-id hostingercom-vps-kvm1-usd-1m \
  --data-center-id <id> \
  --template-id <id> \
  --private-key <coolify_private_key_uuid> \
  --name my-hostinger-vps \
  --validate
```

`catalog` prints one row per plan and billing period; prices are in cents and include the first period. `--item-id` takes the `item_id` from that listing (plan + billing period), `--data-center-id` and `--template-id` take the numeric IDs from the listings above, and `--private-key` is the **Coolify** private key UUID, not a Hostinger key. Optional flags: `--name`, `--ssh-key-ids` (Hostinger SSH key IDs), `--post-install-script-id`, `--enable-backups` (weekly Hostinger backups, **extra cost**, off by default), `--validate`. There is no `--cloud-init` flag on this provider; use `post-install-scripts` instead.

The CLI sends the purchase request exactly once and does not retry on 5xx/429, so a manual retry after an ambiguous error can buy a second VPS:

- **HTTP 202** — Hostinger is still processing the payment and no server exists yet. Check the Hostinger account before retrying.
- **5xx including `hostinger_virtual_machine_id`** — the VM may already have been bought.
- **422** — per-field validation details; **429** — retry after the `Retry-After` value.

---

## GitHub Apps

```bash
# List all GitHub Apps
coolify github list

# Get GitHub App details
coolify github get <app-uuid>

# Create GitHub App integration
coolify github create \
  --name "My GitHub App" \
  --api-url "https://api.github.com" \
  --html-url "https://github.com" \
  --app-id 123456 \
  --installation-id 789012 \
  --client-id "Iv1.abc123" \
  --client-secret "secret" \
  --private-key-uuid <key-uuid> \
  --organization "my-org" \
  --custom-user git \
  --custom-port 22 \
  --webhook-secret "webhook-secret" \
  --system-wide  # cloud only

# Update GitHub App
coolify github update <app-uuid>

# Delete GitHub App
coolify github delete <app-uuid>
coolify github delete <app-uuid> -f

# List accessible repositories
coolify github repos <app-uuid>

# List branches for a repository
coolify github branches <app-uuid> owner/repo
```

---

## GitLab Apps

GitLab App integration (aliases: `gl`, `gitlab-app`, `gitlab-apps`).

```bash
# List / get
coolify gitlab list
coolify gitlab get <app_id_or_uuid>

# Create
coolify gitlab create \
  --name "My GitLab App" \
  --html-url "https://gitlab.com" \
  --client-id "<oauth-app-id>" \
  --client-secret "<oauth-secret>" \
  --redirect-uri "https://<coolify-host>/webhooks/source/gitlab/events/app" \
  --api-url "https://gitlab.com/api/v4" \
  --custom-user git \
  --custom-port 22 \
  --group-name "my-group" \
  --webhook-token "<optional-secret>"

# Update / delete (must not be used by any applications)
coolify gitlab update <app_id_or_uuid> --name "Renamed"
coolify gitlab delete <app_id_or_uuid>
coolify gitlab delete <app_id_or_uuid> -f
```

### Creating an Application from a GitLab App

In Coolify `4.7.5`, `POST /applications/private-gitlab-app` is absent, but an application already linked to the desired GitLab App can be cloned and repurposed entirely through the API. This was verified on 2026-11-13. Creating via the UI remains an alternative when there is no suitable existing application to clone.

`POST /api/v1/gitlab-apps` only stores the source (`name`, `html_url`, credentials). There is no `POST /api/v1/applications/private-gitlab-app` — this route returns 404. Other application create endpoints include:

- `POST /api/v1/applications/public`
- `POST /api/v1/applications/private-github-app` (`github_app_uuid`)
- `POST /api/v1/applications/private-gitea-app` (`gitea_app_uuid`)
- `POST /api/v1/applications/private-deploy-key` (`private_key_uuid`)
- `POST /api/v1/applications/dockerfile`
- `POST /api/v1/applications/dockerimage`

After creation, `source_type` becomes `App\Models\GitlabApp` and `source_id` is the numeric ID of the source. From there, the API can edit normally: `PATCH /api/v1/applications/{uuid}`, envs, and storages.

### API: clonar aplicação vinculada a GitLab App (4.7.5)

1. Na **mesma instância e equipe**, identifique uma aplicação vinculada à GitLab App desejada (`source_type` e `source_id`). Não é possível clonar por essa API entre instalações Coolify diferentes. Confira projeto/ambiente, destino, configurações, domínios, envs, secrets, storage e tarefas. Prefira uma aplicação modelo mínima e um ambiente apropriado.
2. Execute `POST /api/v1/applications/{source_uuid}/clone` com `{"destination_uuid":"<uuid_destino_docker>","name":"<nome>","clone_volumes":false}`. O `destination_uuid` é da rede Docker, não do servidor ou projeto. A resposta 201 retorna o UUID da nova aplicação, inicialmente parada; ela preserva o ambiente e a associação GitLab App. `clone_volumes: false` não impede a cópia das definições de storage ou das demais configurações.
3. **Antes de qualquer deploy**, revise envs de produção e preview, flags, secrets e vínculos ao secret manager, webhook secrets, definições de volumes e arquivos, tarefas, tags, labels, rede, comandos e domínios. O clone pode copiar o FQDN ou gerar outro e enfileirar DNS automático: confira a integração DNS e seus efeitos antes de clonar. `clone_volumes: true` pode parar e iniciar a origem. Remova ou substitua os dados herdados que não pertencem ao novo projeto e nunca exponha segredos.
4. Faça `PATCH /api/v1/applications/{new_uuid}` com `git_repository` no formato GitLab App `namespace/repo`, branch, `build_pack`, `dockerfile_location`, `base_directory` e `ports_exposes`; use `instant_deploy: false`. Relia `source_type`, `source_id` e a configuração. Recrie as envs da origem: criar uma env de produção pode gerar também uma entrada preview, portanto relacione antes de criar outra e compare valores somente em memória.
5. Faça deploy e confira status, logs e commit. Teste endereço temporário ou IP de origem com Host/SNI antes de alterar DNS; `curl -k` comprova roteamento, não validade TLS. Configure domínios finais e teste webhook e deploy antes da virada.

Este é um procedimento alternativo validado, não um endpoint dedicado para criação com GitLab App. A rota `private-gitlab-app` retornou 404 na instância verificada; consulte as rotas da versão instalada antes de concluir que a API não atende.

### Webhook GitLab e TLS na migração

Uma GitLab App e um build bem-sucedido não comprovam que os pushes chegam ao destino. Confira URL do hook, filtro de branch e secret; teste evento de push e confirme que um **novo deploy** iniciou e terminou. Um token pode permitir leitura e retornar 403 ao criar ou testar hooks. Quando disponível, use uma credencial da integração já autorizada no projeto, com o menor privilégio, sem imprimir, persistir em histórico ou incluir na URL. Na rota manual, gere um `manual_webhook_secret_gitlab` novo por aplicação e crie hook para `/webhooks/source/gitlab/events/manual`. Só desative o push no hook antigo depois da validação e preserve o rollback.

Em uma migração, DNS proxied do Cloudflare produziu falha no desafio HTTP-01 (404/526). Funcionou colocar temporariamente apenas os dois registros A da aplicação em DNS-only, reiniciar o proxy geral do Coolify no destino, validar os certificados de origem dos dois hosts, restaurar o proxy Cloudflare e testar externamente. É um procedimento observado, não uma afirmação de que o proxy sempre impede ACME. Preserve estado e rollback do DNS; reiniciar o proxy afeta outros serviços. Evite alterar um curinga quando um registro `www` específico for suficiente.

While `build_pack` is `dockercompose`, `domains` is rejected with "The domains field cannot be used for dockercompose applications". Change the pack first (`build_pack: dockerfile`, `dockerfile_location`, `ports_exposes`), then send `domains`. Define `ports_exposes` before the first deploy that generates `custom_labels`; changing the port afterward won't regenerate Traefik labels.

A integração GitLab não garante, por si só, que o hook de projeto esteja criado. Há diferentes rotas e secrets para eventos da source e webhook manual: confira a configuração efetiva e teste a entrega e o deploy. O hook manual `/webhooks/source/gitlab/events/manual` foi validado com `manual_webhook_secret_gitlab`; não confunda esse secret com o token de webhook da source (ver issue `coollabsio/coolify#11602`).

---

## Notifications

Channels: `email`, `discord`, `slack`, `telegram`, `pushover`, `webhook`. Configure via get/update + `--json`.

```bash
coolify notification get webhook
coolify notification update webhook --json '{"webhook_enabled":true}'

coolify notification get discord
coolify notification update slack --json '{"slack_enabled":true}'
```

---

## Shared Environment Variables

Shared envs at **environment**, **project**, **server**, or **team** scope (`shared-envs` / `sharedenv` aliases).

```bash
# Environment scope
coolify shared-env environment list <project_uuid> <environment>
coolify shared-env environment create <project_uuid> production \
  --key SHARED_API_URL --value "https://api.example.com"
coolify shared-env environment update <project_uuid> production <id> --value "https://api.new.example.com"
coolify shared-env environment delete <project_uuid> production <id>

# Project scope
coolify shared-env project list <project_uuid>
coolify shared-env project create <project_uuid> --key PROJECT_FLAG --value "1"
coolify shared-env project update <project_uuid> <id> --value "0"
coolify shared-env project delete <project_uuid> <id>

# Server scope
coolify shared-env server list <server_uuid>
coolify shared-env server create <server_uuid> --key NODE_ROLE --value "worker"
coolify shared-env server update <server_uuid> <id> --value "api"
coolify shared-env server delete <server_uuid> <id>

# Team scope
coolify shared-env team list
coolify shared-env team create --key ORG_NAME --value "acme"
coolify shared-env team update <id> --value "acme-corp"
coolify shared-env team delete <id>
```

Optional flags on create/update: `--comment`, `--literal`, `--multiline`, `--shown-once`.

---

## Cloud-init Scripts

CRUD for reusable cloud-init scripts. Server create on Hetzner / DigitalOcean / Vultr accepts `--cloud-init` (inline YAML).

```bash
coolify cloud-init list
coolify cloud-init get <uuid>

coolify cloud-init create --name bootstrap --script-file ./cloud-init.yaml
# or: --script "#!/bin/bash\necho hi"

coolify cloud-init update <uuid> --name bootstrap-v2 --script-file ./cloud-init-v2.yaml
coolify cloud-init delete <uuid>

# Attach when provisioning (example)
coolify server hetzner create \
  --cloud-token <cloud-token-uuid> \
  --location <location> \
  --server-type <type> \
  --image <id> \
  --cloud-init "$(cat ./cloud-init.yaml)"
```

Aliases: `cloudinit`, `cloud-init-script`.

---

## Settings (email)

Instance-wide SMTP / Resend settings. **Requires** a root-team admin/owner token with `write:sensitive`.

```bash
coolify settings email get

# Update fields via JSON
coolify settings email update --json '{"smtp_ehlo_domain":"coolify.example.com"}'

# Reset EHLO domain to system default
coolify settings email update --json '{"smtp_ehlo_domain":null}'
```

---

## Secret Manager Integration Tokens

v1.10.0+ / Coolify v4.4.0+. Providers: `doppler`, `infisical`, `vault`. There is **no flag for the provider token** and it is never printed: pipe it with `--provider-token-stdin`, set `COOLIFY_INTEGRATION_TOKEN`, or enter it at the no-echo prompt.

```bash
echo "$DOPPLER_TOKEN" | coolify integration-token create \
  --provider doppler --name prod --provider-token-stdin

# Infisical / Vault need --metadata
#   infisical {"base_url":"...","client_id":"..."}
#   vault     {"base_url":"...","namespace":"..."}   (namespace optional)
echo "$VAULT_TOKEN" | coolify integration-token create \
  --provider vault --name vault --provider-token-stdin \
  --metadata '{"base_url":"https://vault.example.com"}'
```

Then attach it to an app with `coolify app secret-manager set` (see Applications).

---

## Audit Log

v1.10.0+ / Coolify v4.4.0+. Only team admins and owners can read audit events (newest first).

```bash
coolify audit list
coolify audit list --source api --per-page 50
coolify audit list --action deleted --search my-app --page 2
coolify audit list --format json

# --per-page 1-100 (default 25), --page (default 1), --search <text>
# --action created|updated|deleted|... (all = every action)
# --source all|ui|api|mcp|webhook|system|scheduler
# Actor e-mail, token, metadata, changes, IP and user agent are returned only for
# tokens with read:sensitive — use --format json to see them.
```

---

## Tags

```bash
# List all tags for current team
coolify tag list
```

---

## Destinations

```bash
# List Docker network destinations
coolify destination list
coolify destination list --server <server-uuid>

# Get destination
coolify destination get <uuid>

# Create destination
coolify destination create --server <uuid> --network my-network --type standalone
# Types: standalone, swarm

# Delete unused destination
coolify destination delete <uuid>
```

---

## Cloud Provider Tokens

```bash
# Manage Hetzner, DigitalOcean, Vultr, and Hostinger API tokens (hostinger since v1.11.0)
coolify cloud-token list
coolify cloud-token get <uuid>
coolify cloud-token create
coolify cloud-token update <uuid>
coolify cloud-token delete <uuid>
coolify cloud-token validate <uuid>

# Note: Token values redacted by default. Use --show-sensitive with sensitive-data permission
```

---

## Teams

```bash
# List all teams
coolify team list

# Get team details
coolify team get <team_id>

# Get current team
coolify team current

# Allow/deny build fallback to the deployment server when no build server is usable (v1.10.0+)
coolify teams update --build-server-fallback
coolify teams update --build-server-fallback=false

# List team members
coolify team members list
coolify team members list <team_id>
```

---

## Private Keys

```bash
# Commands: private-key, private-keys, key, keys (aliases)

# List all private keys
coolify private-key list

# Add new private key (content or file path)
coolify private-key add <key_name> <private_key_or_file>
coolify private-key add mykey ~/.ssh/id_rsa
coolify private-key add mykey "-----BEGIN OPENSSH PRIVATE KEY-----..."

# Remove private key
coolify private-key remove <uuid>
```

---

## REST API Operations

For direct API access when CLI is not available:

### Authentication

```bash
COOLIFY_KEY=$(sed -n 's/^COOLIFY_KEY=//p' .env)
COOLIFY=$(sed -n 's/^COOLIFY=//p' .env)  # includes /api/v1

# Test connection
curl -sS -H "Authorization: Bearer $COOLIFY_KEY" "$COOLIFY/version"
```

### Applications (API)

```bash
# List
curl -sS -H "Authorization: Bearer $COOLIFY_KEY" "$COOLIFY/applications"

# Get details
curl -sS -H "Authorization: Bearer $COOLIFY_KEY" "$COOLIFY/applications/{uuid}"

# Start (POST required since v4.2.0)
curl -sS -X POST -H "Authorization: Bearer $COOLIFY_KEY" "$COOLIFY/applications/{uuid}/start"
curl -sS -X POST -H "Authorization: Bearer $COOLIFY_KEY" "$COOLIFY/applications/{uuid}/start?force=true"

# Stop
curl -sS -X POST -H "Authorization: Bearer $COOLIFY_KEY" "$COOLIFY/applications/{uuid}/stop"

# Restart
curl -sS -X POST -H "Authorization: Bearer $COOLIFY_KEY" "$COOLIFY/applications/{uuid}/restart"

# Vulnerabilities (v4.7.0+)
curl -sS -H "Authorization: Bearer $COOLIFY_KEY" "$COOLIFY/applications/{uuid}/vulnerabilities"
```

### Databases (API)

```bash
curl -sS -H "Authorization: Bearer $COOLIFY_KEY" "$COOLIFY/databases"
curl -sS -X POST -H "Authorization: Bearer $COOLIFY_KEY" "$COOLIFY/databases/{uuid}/start"
curl -sS -X POST -H "Authorization: Bearer $COOLIFY_KEY" "$COOLIFY/databases/{uuid}/stop"
curl -sS -X POST -H "Authorization: Bearer $COOLIFY_KEY" "$COOLIFY/databases/{uuid}/restart"
curl -sS -H "Authorization: Bearer $COOLIFY_KEY" "$COOLIFY/databases/{uuid}/vulnerabilities"
```

### Services (API)

```bash
curl -sS -X POST -H "Authorization: Bearer $COOLIFY_KEY" "$COOLIFY/services/{uuid}/restart"
curl -sS -X POST -H "Authorization: Bearer $COOLIFY_KEY" "$COOLIFY/services/{uuid}/restart?latest=true"
curl -sS -H "Authorization: Bearer $COOLIFY_KEY" "$COOLIFY/services/{uuid}/vulnerabilities"
```

### Deployments (API)

```bash
# List all ongoing
curl -sS -H "Authorization: Bearer $COOLIFY_KEY" "$COOLIFY/deployments"

# List for application
curl -sS -H "Authorization: Bearer $COOLIFY_KEY" "$COOLIFY/deployments/applications/{uuid}?skip=0&take=10"
```

### Servers (API)

```bash
curl -sS -H "Authorization: Bearer $COOLIFY_KEY" "$COOLIFY/servers"
curl -sS -H "Authorization: Bearer $COOLIFY_KEY" "$COOLIFY/servers/{uuid}"

# Resources deployed on a server (flat array)
curl -sS -H "Authorization: Bearer $COOLIFY_KEY" "$COOLIFY/servers/{uuid}/resources"

# Registry logins (v4.4.0+)
curl -sS -H "Authorization: Bearer $COOLIFY_KEY" "$COOLIFY/servers/{uuid}/registries"

# Image scanning config (v4.7.0+, admin/owner)
curl -sS -H "Authorization: Bearer $COOLIFY_KEY" "$COOLIFY/servers/{uuid}/image-scanning"
```

#### Deletes and public IPs (v4.7.7+; deletes also need the `delete` ability, v4.6.0+)

```bash
# Delete a resource but keep its backup files (default) — or remove them too
curl -sS -X DELETE -H "Authorization: Bearer $COOLIFY_KEY" "$COOLIFY/databases/{uuid}?delete_backups=false"
curl -sS -X DELETE -H "Authorization: Bearer $COOLIFY_KEY" "$COOLIFY/databases/{uuid}?delete_backups=true"   # also deletes backups on the server and S3 — irreversible

# Delete a server and its resources from Coolify only, leaving them running on the server
curl -sS -X DELETE -H "Authorization: Bearer $COOLIFY_KEY" "$COOLIFY/servers/{uuid}?force=true&remove_resources_from_server=false"

# Public addresses used by DNS checks/records (null removes). 192.0.2.10 is a documentation address.
curl -sS -X PATCH -H "Authorization: Bearer $COOLIFY_KEY" -H 'Content-Type: application/json' \
  -d '{"public_ipv4":"192.0.2.10"}' "$COOLIFY/servers/{uuid}"
```

`force=true` deletes every resource whose main destination is on the server and needs the `deploy` permission. Confirm the UUIDs and the active context before running any of these.

#### Hostinger provisioning and server transfer (v4.5.0+)

```bash
# Inspect provider catalog before provisioning
curl -sS -H "Authorization: Bearer $COOLIFY_KEY" "$COOLIFY/hostinger/data-centers"
curl -sS -H "Authorization: Bearer $COOLIFY_KEY" "$COOLIFY/hostinger/catalog"
curl -sS -H "Authorization: Bearer $COOLIFY_KEY" "$COOLIFY/hostinger/templates"
curl -sS -H "Authorization: Bearer $COOLIFY_KEY" "$COOLIFY/hostinger/ssh-keys"
curl -sS -H "Authorization: Bearer $COOLIFY_KEY" "$COOLIFY/hostinger/post-install-scripts"

# Transfer lifecycle; POST bodies follow the instance's OpenAPI schema
curl -sS -X POST -H "Authorization: Bearer $COOLIFY_KEY" "$COOLIFY/servers/{uuid}/migrate"
curl -sS -H "Authorization: Bearer $COOLIFY_KEY" "$COOLIFY/servers/{uuid}/transfer"
curl -sS -H "Authorization: Bearer $COOLIFY_KEY" "$COOLIFY/servers/import/check"
curl -sS -X POST -H "Authorization: Bearer $COOLIFY_KEY" "$COOLIFY/servers/import"
curl -sS -X POST -H "Authorization: Bearer $COOLIFY_KEY" "$COOLIFY/servers/{uuid}/transfer/complete"
```

These are route sketches, not complete request examples. POST bodies are required where defined by the instance's OpenAPI schema; do not send empty bodies copied from these sketches. Hostinger provisioning is a separate paid operation; inspect plan and data center before purchase.

### Previews, Imports, Audit (API, v4.4.0+)

```bash
curl -sS -H "Authorization: Bearer $COOLIFY_KEY" "$COOLIFY/applications/{uuid}/previews"
curl -sS -H "Authorization: Bearer $COOLIFY_KEY" "$COOLIFY/applications/{uuid}/previews/{pr_id}"
curl -sS -H "Authorization: Bearer $COOLIFY_KEY" "$COOLIFY/databases/{uuid}/imports/{activity_id}"
curl -sS -H "Authorization: Bearer $COOLIFY_KEY" "$COOLIFY/audit-events"
# Service databases: /services/{uuid}/databases/{database_uuid}/imports
```

---

## Multi-Instance Environments

When operating multiple Coolify instances (e.g., production, staging, development on separate servers), follow these conventions to avoid confusion.

### Environment Variable Naming

Use suffixed variable names to distinguish instances:

```bash
# .env structure for multi-instance
COOLIFY_KEY_PROD=3|abc...      # Production instance token
COOLIFY_PROD=https://cool.prod.example.com/api/v1

COOLIFY_KEY_STAGING=5|def...   # Staging instance token  
COOLIFY_STAGING=https://cool.staging.example.com/api/v1

COOLIFY_KEY_DEV=2|ghi...       # Dev instance token
COOLIFY_DEV=https://cool.dev.example.com/api/v1
```

### CLI Context Setup for Multi-Instance

```bash
# Add all instances as named contexts
coolify context add prod https://cool.prod.example.com "$COOLIFY_KEY_PROD"
coolify context add staging https://cool.staging.example.com "$COOLIFY_KEY_STAGING"
coolify context add dev https://cool.dev.example.com "$COOLIFY_KEY_DEV"

# Set default (usually prod)
coolify context set-default prod

# Always verify which context is active before operations
coolify context list
```

### Finding Which Instance Hosts an App

When you don't know which instance hosts a specific application:

```bash
# Search across all contexts
for ctx in prod staging dev; do
  echo "=== $ctx ==="
  coolify --context=$ctx app list --format json 2>/dev/null | \
    jq -r '.[] | "\(.name) | \(.fqdn // "no-fqdn")"' | \
    grep -i "your-app-name" || echo "(not found)"
done
```

---

## Diagnosing Failed Deployments

### Quick Diagnosis Workflow

```bash
# 1. List recent deployments for the app
coolify app deployments list <app-uuid> --format json | jq '.[0:3]'

# 2. Check status of latest deployment
coolify app deployments list <app-uuid> --format json | jq '.[0] | {status, commit, finished_at}'

# 3. Get deployment logs (latest)
coolify app deployments logs <app-uuid>

# 4. Get detailed debug logs (shows Docker build output)
coolify app deployments logs <app-uuid> --debuglogs

# 5. Get logs for specific deployment
coolify app deployments logs <app-uuid> <deployment-uuid> --debuglogs
```

### Common Build Failures

#### YAML Frontmatter Parsing Error (Astro/MDX sites)

```
incomplete explicit mapping pair; a key node is missed
```

**Cause:** Unquoted colons (`:`) in YAML frontmatter values.

```yaml
# WRONG - colon breaks YAML parser
description: Install this tool: it's great

# CORRECT - quote the value
description: "Install this tool: it's great"
```

#### npm ci / npm install Failures

```
npm ERR! Could not resolve dependency
```

**Cause:** Lock file mismatch or missing dependencies.

```bash
# Fix locally, then push
rm -rf node_modules package-lock.json
npm install
git add package-lock.json
git commit -m "fix: regenerate lock file"
git push
```

#### Dockerfile Build Failures

```
ERROR: failed to solve: process "/bin/sh -c npm run build" did not complete successfully
```

**Cause:** Build command fails inside container. Check the lines above the error for the actual failure (often a code/config issue, not Docker).

#### Health Check Timeout

```
Healthcheck failed after X attempts
```

**Cause:** App didn't respond on the configured health check path/port in time.

```bash
# Check health check config
coolify app get <uuid> --format json | jq '{health_check_enabled, health_check_path, health_check_port}'

# Common fixes:
# - Increase start period in Coolify UI
# - Verify the health check path returns 200
# - Check if app binds to 0.0.0.0, not 127.0.0.1
```

### Interpreting Deployment Logs JSON

The `logs` field in deployment JSON contains an array of log entries:

```bash
# Extract just error messages
coolify app deployments list <uuid> --format json | \
  jq -r '.[0].logs' | jq -r '.[] | select(.type == "stderr") | .output'

# Find the actual failure point
coolify app deployments list <uuid> --format json | \
  jq -r '.[0].logs' | jq -r '.[] | select(.output | test("error|ERROR|failed|FAILED"; "i")) | .output'
```

---

## Troubleshooting

### Error: 405 Method Not Allowed (v4.2.0+)

State-changing endpoints require POST method:

```bash
# WRONG
curl -sS "$COOLIFY/applications/{uuid}/start"

# CORRECT
curl -sS -X POST "$COOLIFY/applications/{uuid}/start"
```

Affected endpoints: `/start`, `/stop`, `/restart`, `/enable`, `/disable`

### Error: 403 "You are not allowed to access the API"

1. Verify API is enabled at `<INSTANCE_URL>/settings/advanced`
2. Check IP allowlist
3. **Member role is read-only (v4.2.0+)** - promote to higher role for write access
4. Regenerate token at Dashboard → Security → API Tokens
5. **Delete fails with a token that can otherwise write (v4.6.0+)** - the token needs the `delete` ability (or `root`); `write` alone cannot delete. Edit the token's permissions or create a new token. Server deletes with `force` or `delete_from_provider` also need `deploy`.

### Error: 401 "Unauthenticated"

```bash
# Verify Bearer prefix
Authorization: Bearer YOUR_TOKEN

# CLI: verify context
coolify context verify
```

### Error: 400 on Persistent Storage with host_path (v4.3.22+)

`host_path` was removed from persistent volumes. API rejects requests including it.

```bash
# WRONG (v4.3.22+)
--host-path /opt/data  # ❌ Rejected

# CORRECT: use named volumes only
--name my-volume
```

### Error: Invalid Environment Variable Name (v4.3.15+)

Build-time env var names are now validated before builds start. Invalid names are rejected with specific error messages.

```bash
# WRONG
MY-VAR=value      # Hyphens not allowed
2NDVAR=value      # Cannot start with number

# CORRECT
MY_VAR=value
SECOND_VAR=value
```

### Restart Limit Reached — Container Invisible (fixed v4.3.15)

Fixed: Stopped containers are now visible after reaching restart limit. Actions available: Retry deployment, Remove container.

### GitLab App Does Not Create Application via API

`POST /applications/private-gitlab-app` returns 404 in the verified versions. In 4.7.5, clone a suitable application already linked to the same GitLab App through `POST /applications/{uuid}/clone`, then reconcile inherited resources and edit via `PATCH /applications/{uuid}`. UI creation is an alternative if no suitable clone source exists. With `build_pack=dockercompose`, use `docker_compose_domains`, not `domains`. See the "GitLab Apps" section for details.

### Error: 404 on context verify

```bash
# CLI context: URL WITHOUT /api/v1
coolify context add my-coolify http://192.168.1.100:8000 "$TOKEN"

# Direct API: URL WITH /api/v1
COOLIFY=http://192.168.1.100:8000/api/v1
```

### Token with pipe (|) breaks shell

```bash
# WRONG
source .env

# CORRECT
COOLIFY_KEY=$(sed -n 's/^COOLIFY_KEY=//p' .env)
```

### DNS Resolution Failures (v4.3.22+ fallback)

If configured DNS resolvers return no address records, Coolify now falls back to the system DNS resolver automatically.

### HTTP 400 with Large Cookie Headers (fixed v4.3.18)

nginx request header buffers were increased. If you're on an older version, large Cookie headers may return HTTP 400 before reaching Coolify.

---

## Common Workflows

### Deploy New Application

```bash
# 1. Setup context
coolify context add prod https://coolify.example.com "$TOKEN" --default
coolify context verify

# 2. List servers
coolify server list

# 3. Create application
coolify app create public \
  --server-uuid <server-uuid> \
  --project-uuid <project-uuid> \
  --environment-name production \
  --git-repository "https://github.com/user/repo" \
  --git-branch main \
  --build-pack nixpacks \
  --ports-exposes 3000 \
  --instant-deploy

# 4. Monitor deployment
coolify app deployments logs <uuid> -f
```

### Multi-Environment Setup

```bash
# Add contexts
coolify context add prod https://prod.coolify.io "$PROD_TOKEN" --default
coolify context add staging https://staging.coolify.io "$STAGING_TOKEN"
coolify context add dev https://dev.coolify.io "$DEV_TOKEN"

# Use different contexts
coolify --context=prod app list
coolify --context=staging deploy name api
coolify --context=dev resource list
```

### Batch Deploy

```bash
# Deploy multiple services at once
coolify deploy batch api,worker,frontend --force

# Monitor
coolify deploy list
```

### Database with Scheduled Backups

```bash
# Create database
coolify database create postgresql \
  --server-uuid <uuid> \
  --project-uuid <uuid> \
  --environment-name production \
  --name mydb \
  --instant-deploy

# Configure backup
coolify database backup create <db-uuid> \
  --frequency "0 2 * * *" \
  --enabled \
  --retention-days-locally 7 \
  --save-s3 \
  --s3-storage-uuid <s3-uuid>
```

### Environment Variables from File

```bash
# Sync .env file (updates existing, creates new, keeps others)
coolify app env sync <uuid> --file .env.production --build-time --runtime

# Restart to apply
coolify app restart <uuid>
```

---

## Pre-release upstream (not the default)

Coolify **v4.8.0-rc.2** (published 2026-12-17, after v4.8.0-rc.1 on 2026-11-29) is a release candidate. This skill keeps targeting the stable pins: Coolify v4.7.12 and coolify-cli v1.12.0. The CLI v1.12.0 commands that need v4.8.0-rc endpoints are documented above with that requirement. Do not suggest other pre-release endpoints or settings unless the user asks or runs that version, and confirm against the instance's OpenAPI and `coolify --help`. Details, including the v4.8.0-rc breaking API response change, are in [references/pre-release.md](references/pre-release.md).

---

## LLM / AI Agent Integration

For AI agents using Coolify CLI (prefer the **v1.12.0** pin this skill targets):
- Quick instructions (tag): https://raw.githubusercontent.com/coollabsio/coolify-cli/v1.12.0/llms.txt
- Full command catalog (tag): https://raw.githubusercontent.com/coollabsio/coolify-cli/v1.12.0/llms-full.txt
- Latest on main: https://raw.githubusercontent.com/coollabsio/coolify-cli/main/llms.txt and `llms-full.txt`

---

## References

- **CLI GitHub**: https://github.com/coollabsio/coolify-cli
- **CLI Releases**: https://github.com/coollabsio/coolify-cli/releases
- **CLI v1.12.0 tag**: https://github.com/coollabsio/coolify-cli/tree/v1.12.0 (`27ec179575dbe1c68385ed0bd3c2596008316d58`)
- **CLI v1.12.0 release notes**: https://github.com/coollabsio/coolify-cli/releases/tag/v1.12.0
- **Coolify v4.7.12 OpenAPI schema**: https://raw.githubusercontent.com/coollabsio/coolify/v4.7.12/openapi.json
- **Coolify v4.6.0 release notes** (`delete` token ability): https://github.com/coollabsio/coolify/releases/tag/v4.6.0
- **Coolify v4.7.10 release notes**: https://github.com/coollabsio/coolify/releases/tag/v4.7.10
- **Coolify v4.7.11 release notes**: https://github.com/coollabsio/coolify/releases/tag/v4.7.11
- **Coolify v4.7.12 release notes**: https://github.com/coollabsio/coolify/releases/tag/v4.7.12
- **Pre-release notes (v4.8.0-rc.2)**: [references/pre-release.md](references/pre-release.md)
- **Coolify MCP docs**: https://coolify.io/docs/mcp/overview
- **Coolify v4.4.0 release notes**: https://github.com/coollabsio/coolify/releases/tag/v4.4.0
- **Coolify Releases**: https://github.com/coollabsio/coolify/releases
- **Official Docs**: https://coolify.io/docs
- **API Reference**: https://coolify.io/docs/api-reference
- **Coolify Core**: https://github.com/coollabsio/coolify

---

## Changelog

### v3.8 (2026-12-18)
- Pinned coolify-cli v1.12.0 (`27ec179575dbe1c68385ed0bd3c2596008316d58`, released 2026-12-14, same commit as `main`); `coolify_version` metadata is now 4.7.12
- Promoted the tagged v1.12.0 commands into the main body: metrics and traffic, `coolify.json` config as code, static folder deploy (`coolify deploy [folder]`), and CI OIDC trusted publishing, each marked with the Coolify version that has the server endpoints (v4.8.0-rc.1, or v4.8.0-rc.2 for trusted publishing; none in v4.7.12)
- Reviewed Coolify v4.7.11 and v4.7.12: access checks, hidden secrets and locked values, the `deploy` ability or team-wide write access for some API changes, fork PR preview tightening, the `Restart` rollback fix, the `Weak key` warning, and the v4.7.12 critical dependency CVEs
- `references/pre-release.md` now covers v4.8.0-rc.2; removed the untagged coolify-cli `main` section because v1.12.0 is tagged
- Added eval #15 (`cli-metrics-needs-v48-server`)

### v3.7 (2026-12-16)
- Added `check coolify vulnerabilities/image scan` trigger to the frontmatter description for more reliable activation
- Documented the `GET /applications/{app_uuid}/vulnerabilities` response shape verified on Coolify v4.7.11 (`security.status`, `security.label`, `security.problem_count`, `images[].scan_uuid`, `images[].image_ref`, `findings`) and warned that `/security/applications/...` and `/security/scans` return `404`
- Co-located `vulnerabilities` and `image-scanning` endpoints directly under `## REST API Operations` (`Applications`, `Databases`, `Services`, `Servers`)
- Added eval #14 (`check-app-vulnerabilities-api`) in `evals/evals.json`

### v3.6 (2026-12-08)
- Reviewed Coolify v4.6.0 and v4.7.4–v4.7.10; `coolify_version` metadata is now 4.7.10. CLI pin unchanged (v1.11.0, `3738289`, still the latest tag)
- Documented the v4.6.0 breaking change: every API/MCP delete needs the `delete` ability (or `root`); `write` alone cannot delete. Added to authentication, MCP token guidance, 403 troubleshooting and the delete commands
- Added security notes (v4.7.6 PHP-FPM loopback and nginx 403 rules, v4.7.7 SSO and public-preview variable hardening, v4.7.10 Pi-hole DNS bind, PR preview Git credentials and Laravel advisories)
- Added behavior notes: preview runtime variables (v4.7.4), Compose volumes with variable host paths (v4.7.8), deploy/start/restart returning the already-queued deployment and `429` on a full queue (v4.7.10)
- Added API parameters: `remove_resources_from_server`, `delete_backups`, `public_ipv4`/`public_ipv6` (no new routes since v4.7.3)
- New `references/pre-release.md` for Coolify v4.8.0-rc.1 and the untagged coolify-cli `main` (metrics/traffic, `coolify.json`, static folder deploy), clearly marked as not the default path

### v3.5 (2026-11-12)
- Updated reviewed Coolify version through v4.7.3; documented native image vulnerability scanning, prerequisites, cadence, deploy gates, and permissions
- Added v4.7.3 REST API examples and confirmed current CLI catalog has no scan commands; noted MCP tools as an alternative

### v3.4 (2026-10-29)
- Pinned coolify-cli v1.11.0 (`3738289`) — Coolify surface unchanged, still v4.5.3
- Added `server hostinger catalog|data-centers|templates|ssh-keys|post-install-scripts` and `server hostinger create` (paid VPS purchase)
- Added a Hostinger provisioning section: inspect first, no `--force`, `--enable-backups` extra cost, and 202/5xx/429 purchase safety
- Corrected the CLI/API coverage note — Hostinger is in the CLI now, server transfer/migration is still API-only
- Documented sensitive-field masking in `table`, `json`, and `pretty` since v1.11.0, and that `context get` never prints the token
- Added `--provider hostinger` to cloud token docs

### v3.3 (2026-10-28)
- Reviewed Coolify releases through v4.5.3 and updated the version metadata without implying all instances are upgraded
- Documented v4.5 sensitive-data permissions, Cloudflare client IP allow-lists, service deletion change, and timeout retry behavior
- Added operational notes for preview variables, build fixes, update backups, server patching beta, and the v4.4.7 security update
- Added CLI `mcp enable|disable`, MCP endpoint setup/permissions and v4.5 resource-management capabilities
- Compared v4.4.7 and v4.5.0–v4.5.3 OpenAPI specs; documented new Hostinger/server-transfer routes and v4.5 request contract changes

### v3.2 (2026-10-19)
- Pinned coolify-cli v1.10.0 (`e1d6094`) and Coolify v4.4.6
- Added `app previews list/get/create/update/logs` (full preview CRUD + runtime logs)
- Added `database import start/upload/status` and `service database import ...` (restore from file, upload, S3, server path)
- Added `audit list`, `integration-token create`, `app secret-manager set` (Doppler/Infisical/Vault)
- Added `server registry list/login/check/logout`, `server remove --force/--delete-from-provider`, `--server-role` on `server add/update`
- Documented the new `server get --resources` shape (flat array from `GET /servers/{uuid}/resources`)
- Added `sqlite` database type, `teams update --build-server-fallback`, `project environments get`, `service application logs -n`
- Added Coolify v4.4.x changes (secret managers, audit log, server roles, restore defaults, registry logins)

### v3.1 (2026-09-22)
- Updated for Coolify v4.3.23
- Documented breaking changes: `host_path` removal (v4.3.22), Sentinel mandatory (v4.3.19), restart limits opt-in (v4.3.21)
- Added per-domain internal port overrides (v4.3.15+)
- Added preview deployment runtime logs endpoint (v4.3.23)
- Added `lines=all` parameter for log APIs (v4.3.20)
- Updated backup docs: S3 streaming, missing backup alerts (v4.3.18)
- Added new troubleshooting entries: host_path rejection, env var validation, DNS fallback
- CLI v1.8.0 highlights: token redaction, SMTP/Resend settings, retention storage numeric values

### v3.0 (2026-09-19)
- Initial v3 release with CLI v1.8.0 pin
