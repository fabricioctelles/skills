---
name: agent-ready-personal-agent-protocol
description: >
  Sub-skill: Implement Personal Agent Protocol (Poppy) discovery. Publish
  /.well-known/poppy.json (protocol 1.0; draft 0.1 still accepted) and validate its OAuth issuer binding.
  Informational check; does not affect level or score.
---
# Implement Personal Agent Protocol (Poppy) discovery

Publish public discovery metadata for [Personal Agent Protocol
1.0](https://personalagentprotocol.org/docs/1.0/spec#discovery). This check is
informational and does not affect readiness levels or percentage scores.

## Website-only discovery

Serve JSON at `https://YOUR-DOMAIN/.well-known/poppy.json`:

```json
{
  "protocol_version": "1.0",
  "organization": { "name": "Example Company", "domain": "example.com" },
  "web": {}
}
```

Replace the example organization with your actual name and domain.
`organization.domain` must be the host that serves the file after any
redirects: if `example.com` redirects to `www.example.com`, use
`www.example.com`. Redirects must use HTTPS and end at
`/.well-known/poppy.json` with no query. Return JSON, not your SPA's HTML
fallback. Unknown fields are allowed.

Without sign-in, return HTTP 404 for
`https://YOUR-DOMAIN/.well-known/oauth-protected-resource`. Personal agents
read it to find your OAuth issuer, and an HTML page or error status there makes
the manifest unusable.

## Interfaces

Declare only the interfaces you actually implement:

- `agent.protocols`: entries with `type`, HTTPS `endpoint`, and a
  `description` of what the agent there can help with.
- `apis`: entries with `type`, HTTPS `url`, and `description`.
- `web`: optional `browser_session_endpoint` (HTTPS), `disabled` (needs
  `agent` or `apis` and no browser endpoint) and `unscoped` (needs a browser
  endpoint).
- `tasks.endpoint` (HTTPS) and `extensions`, keyed by name, each a list of
  entries with a major `version` string.

Signed-out APIs, conversations, and browsing need no OAuth server.

## Sign-in

To offer sign-in, publish protected resource metadata at
`https://YOUR-DOMAIN/.well-known/oauth-protected-resource`:

```json
{ "resource": "https://example.com", "authorization_servers": ["https://auth.example.com"] }
```

When it lists more than one authorization server, name the one personal agents
use in `auth.issuer` in `poppy.json`. The issuer must publish RFC 8414 metadata
with:

- `issuer` exactly matching the selected issuer;
- `protected_resources` containing `https://YOUR-DOMAIN`;
- HTTPS `token_endpoint` and `revocation_endpoint`;
- `grant_types_supported` including `refresh_token`, plus `authorization_code`
  with an `authorization_endpoint` for Direct Sign-In, and the device code
  grant with a `device_authorization_endpoint` for Device Sign-In.

For issuer `https://auth.example.com/tenant`, publish metadata at
`https://auth.example.com/.well-known/oauth-authorization-server/tenant`.
`agent.protocols` entries with `access: "signed_in"` and the
`mediated-sign-in` extension require an issuer and can't be combined with
`auth.disabled`. Never put credentials or secrets in discovery metadata.

Publish only capabilities backed by working implementations. Passing this check
confirms public discovery and issuer binding, not functioning sessions, sign-in,
API authorization, or conversations.

## Verify

Scan your site and inspect `checks.discovery.personalAgentProtocol`. Its
`details.issuerValidation` reports `verified`, `notRequired`, `unverified`,
`invalid`, or `notChecked`. Use the audit evidence to diagnose invalid fields,
redirects, and issuer/domain mismatches. Draft 0.1 manifests are still checked
against the 0.1 rules. Network failures and unsupported versions, including
drafts 0.2 to 0.4, return `unableToCheck` while retaining available discovery evidence.
