---
name: agent-ready-scan-site
description: >
  Sub-skill: Scan any URL for agent readiness. Checks 24 standards across 5 categories,
  returns readiness level (0-5), status of all checks, and fix instructions.
---
# Skill: Scan Site for Agent Readiness

## What This Skill Does

Scans any website URL and checks whether it implements the standards and protocols that make it accessible to AI agents. Checks 24 standards across 5 categories: discoverability, content accessibility, bot access control, API/auth/MCP discovery, and commerce. Returns a readiness level (0-5), the status of all 24 checks, and fix instructions for failing scored checks. Informational checks retain their results without fix instructions.

## When to Use It

- Checking whether a site supports agent protocols (MCP, robots.txt, Link headers, etc.)
- Debugging why a site is missing specific agent-readiness checks
- Getting actionable fix instructions to improve a site's agent readiness
- Comparing agent readiness across multiple sites

## How to Call It

Send a POST request to the scan API:

```
POST https://isitagentready.com/api/scan
Content-Type: application/json

{"url": "https://example.com", "format": "agent"}
```

### Parameters

- `url` (required): The URL to scan. Must be a valid HTTP or HTTPS URL.
- `format` (optional): Set to `"agent"` for a markdown response with fix instructions, or `"json"` (default) for structured data.

### Using the MCP Server

Alternatively, connect to the MCP server at:

```
https://isitagentready.com/mcp
```

Call the `scan_site` tool with a `url` parameter.

## How to Interpret Results

### JSON Format

The response includes:

- `level`: Integer 0-5 indicating overall readiness
- `levelName`: Human-readable level name (e.g., "Agent-Readable")
- `checks`: Object with 5 categories, each containing individual check results
- `nextLevel`: What's needed to reach the next level
- Each check has `status` ("pass", "fail", "neutral", or "unableToCheck") and a `message`

### Agent Format

Returns a markdown document with:
- The site's readiness score (e.g., "Score: 3/5 (Agent-Readable)")
- Each failing scored check with its fix instructions and implementation guide
- When no scored check fails: "All checks passed!" at Level 5, otherwise the score
  and a note that optional checks and next-level requirements are in the JSON response

Informational checks (OAuth discovery, OAuth Protected Resource, Auth.md, Poppy and
Search for Agents) are not listed. Use the JSON format for their results.

### Level Scale

| Level | Name | Key Requirements |
|-------|------|-----------------|
| 0 | Not Ready | Fewer than 2 of: robots.txt, sitemap, Link headers |
| 1 | Basic Web Presence | 2 of 3: robots.txt, sitemap, Link headers |
| 2 | Bot-Aware | Level 1 + both: AI bot rules in robots.txt, Content Signals |
| 3 | Agent-Readable | Level 2 + markdown content negotiation |
| 4 | Agent-Integrated | Level 3 + 1 of 4: MCP Server Card, A2A Agent Card, agent skills, API catalog |
| 5 | Agent-Native | Level 4 + 2 of 3: Web Bot Auth, all integrations, auth metadata (OAuth or Auth.md) |

Personal Agent Protocol (Poppy) discovery, for version 1.0 and draft 0.1, is included in all/API scans as
`personalAgentProtocol`. It validates public metadata and issuer binding, and is
informational: it does not affect readiness levels or percentage scores.

Search for Agents is included as `searchForAgents` under content accessibility.
It is also informational and does not affect readiness levels or percentage scores.
