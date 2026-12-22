🇧🇷 [Versao em Portugues do Brasil](README-PT-BR.md)

[![skills.sh](https://www.skills.sh/b/fabricioctelles/skills)](https://www.skills.sh/fabricioctelles/skills)
[![agentskill.sh](https://img.shields.io/badge/agentskill.sh-%40fabricioctelles-7C3AED)](https://agentskill.sh/@fabricioctelles)
![Cloudflare](https://img.shields.io/badge/Cloudflare-F38020?logo=cloudflare&logoColor=white)
![Astro](https://img.shields.io/badge/Astro-BC52EE?logo=astro&logoColor=white)
![Coolify](https://img.shields.io/badge/Coolify-6B16ED?logo=data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHZpZXdCb3g9IjAgMCAyNCAyNCI+PHBhdGggZmlsbD0id2hpdGUiIGQ9Ik0xMiAyQTEwIDEwIDAgMCAwIDIgMTJhMTAgMTAgMCAwIDAgMTAgMTAgMTAgMTAgMCAwIDAgMTAtMTBBMTAgMTAgMCAwIDAgMTIgMnoiLz48L3N2Zz4=&logoColor=white)
![Google Analytics](https://img.shields.io/badge/Google%20Analytics-E37400?logo=googleanalytics&logoColor=white)
![Google Search Console](https://img.shields.io/badge/Search%20Console-458CF5?logo=google&logoColor=white)
![Substack](https://img.shields.io/badge/Substack-FF6719?logo=substack&logoColor=white)
![SEO](https://img.shields.io/badge/SEO%20%2F%20GEO-4285F4?logo=google&logoColor=white)
![AI Agents](https://img.shields.io/badge/AI%20Agents-8B5CF6?logo=openai&logoColor=white)
![TypeSafe Jev](https://img.shields.io/badge/TypeSafe%20Jev-10B981?logo=data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHZpZXdCb3g9IjAgMCAyNCAyNCI+PHBhdGggZmlsbD0id2hpdGUiIGQ9Ik0xMiAyTDIgN2wzIDEuNVYxN2w3IDQgNy00VjguNUwyMiA3bC0xMC01em0wIDIuMThMOSA2LjVsMyAxLjUgMy0xLjUtMy0yLjMyek01IDE2di01LjVsNiAzdjUuNWwtNi0zem04IDMuMXYtNS41bDYtM3Y1LjVsLTYgM3oiLz48L3N2Zz4=&logoColor=white)
![LGPD](https://img.shields.io/badge/LGPD%20%2F%20Privacy-059669?logo=shieldsdotio&logoColor=white)
![Security](https://img.shields.io/badge/Security-DC2626?logo=owasp&logoColor=white)
[![Agent Skills](https://img.shields.io/badge/Agent%20Skills-open%20format-111827)](https://agentskills.io)
![Claude Code](https://img.shields.io/badge/Claude%20Code-D97757?logo=claude&logoColor=white)
![Cursor](https://img.shields.io/badge/Cursor-000000?logo=cursor&logoColor=white)
![Kiro](https://img.shields.io/badge/Kiro-7C3AED)
![OpenCode](https://img.shields.io/badge/OpenCode-211E1E?logo=opencode&logoColor=white)
![MCP](https://img.shields.io/badge/MCP-000000?logo=modelcontextprotocol&logoColor=white)
![Figma](https://img.shields.io/badge/Figma-F24E1E?logo=figma&logoColor=white)
![WCAG](https://img.shields.io/badge/WCAG-005A9C)
![FinOps](https://img.shields.io/badge/FinOps-0F766E)
[![License](https://img.shields.io/badge/License-Apache%202.0-blue?logo=apache&logoColor=white)](LICENSE)

# 🧠 AI Agent Skills — Open Source Collection for Claude Code, Cursor, Kiro & OpenCode

26 production-ready skills for AI coding agents. Install with one command, use across Claude Code, Cursor, Kiro, Windsurf, and OpenCode. Each skill teaches the agent to perform complex tasks — from rigorous engineering (pstack) to text humanization, SEO audits, and infrastructure automation.

[Agent Skills](https://agentskills.io) are a lightweight, open format for extending AI agent capabilities. Each skill is a folder with a `SKILL.md` file containing metadata and instructions that agents load on demand. Learn more at [agentskills.io](https://agentskills.io/what-are-skills.md).

## OpenAI plugin: Deslop Writing

[Deslop Writing](plugins/deslop-writing/README.md) bundles English (`human-ai`)
and Brazilian Portuguese (`humanizar`) editing workflows in a portable plugin
for ChatGPT and Codex, with no MCP server or external evaluator.

```bash
codex plugin marketplace add fabricioctelles/skills --ref main
codex plugin add deslop-writing@skilldev-pro
```

Start a new session after installation, then ask Deslop Writing to edit your draft.

## 🧠 Skills with TypeSafe Jev Integration

Four skills now support optional integration with [TypeSafe Jev](https://github.com/AugmentHCI/typesafe-jev) — a judgment engine that provides calibrated probability assessments (Score) and categorical classifications (Noul) for subjective evaluation criteria. When Jev is available, these skills use it for nuanced quality judgments; when unavailable, they fall back to heuristic methods.

| Skill | Jev Use Case | Questions |
|-------|--------------|-----------|
| [humanizar](#-humanizar--ai-text-humanizer-for-brazilian-portuguese--code-quality-and-review) | Pattern severity, voice match quality, rewrite confidence | 8 Score + 12 Noul |
| [human-ai](#-human-ai--ai-text-humanizer-for-english--code-quality-and-review) | Pattern severity, voice match quality, rewrite confidence | 8 Score + 12 Noul |
| [slop-eval](#-slop-eval--design-slop-evaluator--code-quality-and-review) | Tell severity, axis quality, section classification | 8 Score + 16 Noul |
| [agent-plugin-eval](#-agent-plugin-eval--product-verification) | UX coherence, documentation clarity, schema design, secret detection | 7 Score + 19 Noul |

Each skill includes:
- `scripts/jev_questions.json` — question definitions with context requirements
- `references/jev-integration.md` — integration patterns and code examples
- Discovery protocol in SKILL.md — check `jev_available()` before use

## Available Skills

### 💡 Startup Idea [![Security: A — Skills Directory](https://www.skillsdirectory.com/api/skills/fabricioctelles-startup-idea/badge)](https://www.skillsdirectory.com/skills/fabricioctelles-startup-idea) · `data-fetching-and-analysis`
Analyzes a startup idea through three lenses at once: Paul Graham (pressure test, founder-market fit, brutal validation), Dan Koe (monetization, offer, distribution, sales) and Seth Godin (differentiation, narrative, smallest viable audience). Delivers a pressure test, a monetization path, the minimum viable audience, a remarkability check and an action plan — not a generic canvas.

**When to use:** validate a startup idea, pressure-test a business model, define the MVP, find the first customers, design the revenue model, plan go-to-market, chase product-market fit, or any variation of "I have an idea".

📄 [View full documentation](skills/startup-idea/SKILL.md)

---

### 🔍 GEO Optimization (Generative Engine Optimization) [![Security: A — Skills Directory](https://www.skillsdirectory.com/api/skills/fabricioctelles-geo-optimization/badge)](https://www.skillsdirectory.com/skills/fabricioctelles-geo-optimization) · `code-quality-and-review`
Optimizes digital content and marketing strategies for Generative Engines (LLMs, AI agents) to maximize citations in AI responses.

**When to use:** improve visibility in AI responses (ChatGPT, Perplexity, Google AI Overview), measure citation rate, align terminology for LLMs, audit pages for AI, create optimized roundups and FAQs.

**Improvements in v1.1 (Mar 2026):**
- Moved Guiding Principles and case study context to `references/guiding-principles.md`
- Fixed second-person language to imperative form throughout
- Added explicit default action (Full GEO Audit) when no specific request is made
- Converted Edge Cases section into a structured Quality Checklist with checkboxes
- Description optimized to be more concise and actionable (Mar 8)

📄 [View full documentation](skills/geo-optimization/SKILL.md)

---

### 📰 Substack Expert [![Security: A — Skills Directory](https://www.skillsdirectory.com/api/skills/fabricioctelles-substack-expert/badge)](https://www.skillsdirectory.com/skills/fabricioctelles-substack-expert) · `library-and-api-reference`
Substack platform expert. Guides post formatting, SEO optimization (titles, slugs, meta descriptions), native engagement strategies (Notes, Chat), and conversion to paid subscriptions.

**When to use:** format and optimize Substack posts, improve newsletter SEO (titles, slugs, meta descriptions), grow audience with Notes and recommendations, convert free readers to paid subscribers, customize homepage and welcome emails.

**Improvements in v1.1 (Mar 2026):**
- Removed duplicate Overview section and stray Portuguese artifact/orphaned code fence
- Moved formatting tips to `references/formatting-best-practices.md`
- Moved Input/Output Examples to `references/seo-output-example.md`
- Added Parameters table with defaults for topic, goal, and language
- Added explicit Clarify Scope step for ambiguous requests
- Added Quality Checklist with 8 pre-delivery verification points

📄 [View full documentation](skills/substack-expert/SKILL.md)

---

### ☁️ Pier Cloud API [![Security: A — Skills Directory](https://www.skillsdirectory.com/api/skills/fabricioctelles-pier-cloud/badge)](https://www.skillsdirectory.com/skills/fabricioctelles-pier-cloud) · `library-and-api-reference`
Complete guide to consuming the [Pier Cloud](https://piercloud.com/en/) (Lighthouse) API with authentication, context management, workspaces, and data views.
*Note: The documentation for this skill is in Portuguese, but it can be used in any language.*

**When to use:** authenticate with Pier Cloud, list available contexts (AWS, etc), manage workspaces, access cost analysis views, run FinOps scripts.

**Improvements in v1.1 (Mar 2026):**
- Rewrote description to third-person trigger format
- Removed verbatim Overview section that duplicated the frontmatter description
- Fixed broken and incomplete Prerequisites section
- Converted second-person language to imperative form throughout
- Cleaned up workflow links to properly defer to `references/REFERENCE.md`
- Added Quality Checklist

📄 [View full documentation](skills/pier-cloud/SKILL.md)

---

### 🎨 Ultimate Design System Master [![Security: A — Skills Directory](https://www.skillsdirectory.com/api/skills/fabricioctelles-ultimate-design-system-master/badge)](https://www.skillsdirectory.com/skills/fabricioctelles-ultimate-design-system-master) · `code-scaffolding-and-templates`
Generates Apple/Pentagram/frog/Vercel/Figma-level design deliverables using 10 specialized role-play prompts. Covers Design Systems, Brand Identity, UI/UX Patterns, Marketing Assets, Figma Specs, Design Critique, Trend Analysis, Accessibility Audit, Design-to-Code, and Executive Presentations.

**When to use:** create a design system, build brand identity, generate UI/UX patterns, produce marketing assets, write Figma specs, get design critique, analyze design trends, run accessibility audit, translate design to code, create presentation decks.

**Improvements in v2.1 (Mar 2026):**
- Rewrote description to third-person trigger format
- Moved 18-question Briefing Questionnaire to `references/briefing-questionnaire.md`
- Added Quality Checklist with 5 concrete verification conditions
- Removed intro sentence that duplicated frontmatter description

**Improvements in v2.2 (Mar 8, 2026):**
- Description rewritten with user-spoken trigger phrases for better skill activation
- License Apache 2.0 added to metadata
- Full compliance with Official Anthropic Guide for Agent Skills achieved

📄 [View full documentation](skills/ultimate-design-system-master/SKILL.md)

---

### 🗂️ Front-End Checklist _(moved)_

> **This skill has been retired.** The original project now offers 385 self-contained skills (one per rule) covering HTML, CSS, JavaScript, Performance, Accessibility, SEO, Security, Images, Testing, Privacy, and Internationalization — far more complete than what we maintained here.
>
> 👉 **Install directly from:** https://github.com/thedaviddias/Front-End-Checklist/tree/main/skills
>
> ```bash
> npx skills add frontendchecklist/skills
> ```

---

### 🚀 Coolify Operator[^coolify-grade] · `ci-cd-and-deployment`
Master operator for Coolify — the self-hosted open-source deployment platform (alternative to Heroku/Vercel/Netlify). Complete coverage of the official CLI with 100+ commands for managing applications, servers, databases, services, GitHub Apps, and cloud provider integrations.

**When to use:** connect to Coolify instances, create/deploy/restart/stop applications, manage environment variables and storage, configure database backups, list servers and databases, monitor deployment logs, manage multiple environments (dev/staging/prod), integrate with GitHub Apps, provision servers on Hetzner/DigitalOcean/Vultr/Hostinger.

**Key features:**
- **Application creation** (5 methods): public repo, GitHub App, deploy key, Dockerfile, Docker image
- **Full lifecycle management**: start, stop, restart, delete, move between environments
- **Environment variables**: list, create, update, delete, sync from .env files
- **Storage management**: persistent volumes, file mounts, directory mounts
- **Database backups**: scheduled backups with S3/local retention, trigger on-demand
- **Deploy module**: deploy by UUID, name, or batch multiple resources at once
- **GitHub Apps**: create integrations, list accessible repos and branches
- **Services (one-click)**: WordPress, Ghost, n8n, and 50+ more with sub-resource management
- **Infrastructure**: destinations, cloud tokens (Hetzner/DO/Vultr/Hostinger), private keys, tags, Docker registry logins, server roles
- **Restore & governance**: database import (file, upload, S3, server path), team audit log, Doppler/Infisical/Vault secret managers

**New in v3.8 (Dec 18, 2026):**
- Pinned to coolify-cli v1.12.0 and reviewed Coolify through v4.7.12
- Documented the tagged v1.12.0 CLI commands (metrics/traffic, `coolify.json` config as code, static folder deploy, CI OIDC trusted publishing), marked as needing Coolify v4.8.0-rc endpoints (not in v4.7.12)
- Added v4.7.11 security notes (access checks, hidden secrets and locked values, `deploy` ability for some API changes, `Restart` rollback fix) and the v4.7.12 critical dependency CVEs; `references/pre-release.md` now covers Coolify v4.8.0-rc.2

**New in v3.6 (Dec 8, 2026):**
- Reviewed Coolify v4.6.0 and v4.7.4–v4.7.10 (CLI pin unchanged: coolify-cli v1.11.0, still the latest tag)
- Documented that every API/MCP delete needs the token ability `delete` (or `root`) since v4.6.0; `write` alone cannot delete
- Added v4.7.x security notes (PHP-FPM loopback and nginx 403 rules, SSO and public-preview variable hardening, Pi-hole DNS bind, PR-preview Git credential scope), preview/Compose volume behavior changes, and the new API parameters `remove_resources_from_server`, `delete_backups` and `public_ipv4`/`public_ipv6`
- New `references/pre-release.md` for Coolify v4.8.0-rc.1 and the untagged coolify-cli `main` — clearly marked as not the default path

**New in v3.4 (Oct 29, 2026):**
- Pinned to coolify-cli v1.11.0 and Coolify v4.5.3
- Added `server hostinger catalog|data-centers|templates|ssh-keys|post-install-scripts` and `server hostinger create` (paid VPS purchase, confirmation prompt — never use `--force` in automation)
- Documented sensitive-field masking in `table`, `json`, and `pretty` output, with `-s` to reveal; `context get` never prints the token
- Added `--provider hostinger` to cloud token management

**New in v3.3 (Oct 28, 2026):**
- Reviewed Coolify v4.5.3: sensitive-data permissions, Cloudflare client IP allow-lists, service deletion change, timeout retry behavior
- Documented CLI `mcp enable|disable`, MCP endpoint setup and token permissions
- Added notes on preview variables, build fixes, update backups, server patching beta, and the v4.4.7 security update

**New in v3.2 (Oct 19, 2026):**
- Pinned to coolify-cli v1.10.0 and Coolify v4.4.6
- Added `app previews list/get/create/update/logs` (full preview deployment CRUD + runtime logs)
- Added `database import` and `service database import` (start/upload/status)
- Added `audit list`, `integration-token create`, `app secret-manager set`
- Added `server registry list/login/check/logout`, `server remove --force/--delete-from-provider`, `--server-role`
- Documented the new `server get --resources` output (flat resource list)

**New in v2.0 (Aug 15, 2026):**
- Complete rewrite covering 100% of official Coolify CLI commands
- Added `app create` (5 variants: public, github, deploy-key, dockerfile, dockerimage)
- Added `app storage`, `app deployments`, `app previews`, `app tags`
- Added `database create/backup/storage/env/tags` with full backup management
- Added `service create --list-types`, `service application`, `service database` sub-resources
- Added `deploy uuid/name/batch` module with `deploy list/get/cancel`
- Added `github list/get/create/update/delete/repos/branches` for GitHub Apps
- Added `projects`, `resources`, `tags`, `destinations`, `cloud-token`, `private-key`
- Added LLM/AI Agent integration section with llms.txt references
- Updated to match latest CLI documentation

**Latest updates:** Image vulnerability scanning through the REST API and a GitLab App cloning workflow for supported Coolify versions.

📄 [View full documentation](skills/coolify-operator/SKILL.md)

[^coolify-grade]: The Skills Directory assigned this skill **F (0/100)** after its automated scan flagged remote installer execution (`curl | bash`, `irm | iex`), private-key references, bearer-token API examples, destructive commands, and package installation. These pattern matches do not establish malicious intent: the API examples send credentials to the configured Coolify host, which the scanner cannot verify. Remote script execution and destructive commands still carry real risk; review them before use. See the [scan](https://www.skillsdirectory.com/skills/fabricioctelles-coolify-operator) and [scanning methodology](https://www.skillsdirectory.com/security/methodology).

---

### 📄 Resume ATS Beater + LinkedIn Optimizer [![Security: A — Skills Directory](https://www.skillsdirectory.com/api/skills/fabricioctelles-resume-ats-beater/badge)](https://www.skillsdirectory.com/skills/fabricioctelles-resume-ats-beater) · `code-scaffolding-and-templates`
Rewrites resumes for ATS compatibility and audits LinkedIn profiles for professional positioning. Covers CV optimization for Brazilian ATS platforms (Gupy, Vagas.com, PandaPé, Sólides) and LinkedIn audit with heuristic scoring, SSI analysis, fix prompts, and LLM rewrite mega-prompts. Works for any specialized profession — not dev-only.

**When to use:** optimize resume for ATS, audit LinkedIn profile (headline, about, experiences, SSI), adapt CV to target role/industry, generate fix prompts per finding, align CV and LinkedIn in unified mode, improve bullets with measurable outcomes. Integrates with `humanizar` skill for narrative sections.

**Improvements in v2.0 (Jun 2026):**
- Added `modo_linkedin` (full profile audit with scoring) and `modo_unificado` (CV + LinkedIn with consistency check)
- LinkedIn audit: headline format enforcement (Position | Areas | Tools·), about structure, experience bullets, language, skills, featured, SSI
- Punitive scoring system: 100 - (critical×15 + warning×6 + info×2)
- SSI analysis with 4 pillars, classification by tier, and actionable tips
- Fix prompts per finding (standalone prompts for any LLM)
- Mega-prompt for full profile rewrite by LLM
- 18 career presets across tech, data, marketing, finance, engineering, legal, sales, HR, product
- Integration with `humanizar` skill (scoped to About/Summary sections)
- 3 new reference files: `auditoria-linkedin.md`, `ssi.md`, `presets-formatos.md`

📄 [View full documentation](skills/resume-ats-beater/SKILL.md)

---

### 🤖 Agent Ready — Cloudflare Scanner [![Security: A — Skills Directory](https://www.skillsdirectory.com/api/skills/fabricioctelles-agent-ready-cloudflare/badge)](https://www.skillsdirectory.com/skills/fabricioctelles-agent-ready-cloudflare) · `product-verification`
Audits any website for AI agent readiness using the Cloudflare [isitagentready.com](https://isitagentready.com) scanner. Scans 24 checks across 5 categories (Discoverability, Content, Bot Access Control, API/Auth/MCP Discovery, Commerce), assigns a level (0–5), and generates copy-paste fix prompts for every failing check. Includes 26 implementation sub-skills covering robots.txt, sitemap, Markdown for Agents, Search for Agents, Content Signals, MCP Server Card, A2A Agent Card, Agent Skills Index, OAuth, WebMCP, and more.

**When to use:** scan a site for agent readiness, check agent-ready score, fix failing checks, implement MCP Server Card, add Content Signals, publish Agent Skills index, set up Markdown for Agents, add Search for Agents at `/.well-known/search`, batch scan multiple domains, improve AI agent discoverability.

**New in v3.5 (Dec 18, 2026):**
- Personal Agent Protocol (Poppy) check synced with protocol 1.0 (draft 0.1 is still accepted): issuer binding now uses `protected_resources` instead of `poppy_domains`, and without sign-in `/.well-known/oauth-protected-resource` must return 404

**New in v3.4 (Dec 7, 2026):**
- Added the Search for Agents check (`searchForAgents`): `GET /.well-known/search?q=` returns Markdown results
- Official scanner now lists 24 checks; this skill tracks 26 implementation sub-skills
- AP2 (`ap2`) remains in the scan API and in `enabledChecks`

📄 [View full documentation](skills/agent-ready-cloudflare/README.md)

---

### ✅ DESIGN.md Validator [![Security: A — Skills Directory](https://www.skillsdirectory.com/api/skills/fabricioctelles-design-md-validator/badge)](https://www.skillsdirectory.com/skills/fabricioctelles-design-md-validator) · `product-verification`
Validates DESIGN.md files against the official [Google design.md specification](https://github.com/google-labs-code/design.md) using the `@google/design.md` CLI linter. Works with local files and remote URLs. Always uses `npx` to run the latest published version — never stale. Tracks spec `db977b3` (motion tokens, Voice & Content Strategy, external `@` references, grouped tokens) as shipped in npm `@google/design.md` 0.5.0, and notes what differs if you are pinned to 0.4.0.

**New in v1.6 (Dec 15, 2026):**
- Synced with npm `@google/design.md` 0.5.0 (tag `326ec86`): motion, Voice & Content Strategy, external `@` references and typography groups are now in the published CLI
- Documented the 0.5.0 export fixes: `css-vars` rejects token names that are not CSS identifiers, `css-tailwind` emits font stacks as a CSS font list, DTCG emits color `alpha` with 6-digit `hex`

**When to use:** lint a DESIGN.md for spec compliance, check WCAG contrast ratios, find broken token references, diff two design system versions, export tokens to Tailwind v3/v4 or W3C DTCG format, audit frontmatter schema.

📄 [View full documentation](skills/design-md-validator/SKILL.md)

---

### 🔁 Ralph Loop for Kiro Specs [![Security: A — Skills Directory](https://www.skillsdirectory.com/api/skills/fabricioctelles-ralph-loop-kiro-specs/badge)](https://www.skillsdirectory.com/skills/fabricioctelles-ralph-loop-kiro-specs) · `code-scaffolding-and-templates`
Automated iterative agent runner for spec-based development in [Kiro](https://kiro.dev). Wraps `kiro-cli` in a self-correcting bash loop that picks up tasks from a Kiro spec, implements them one at a time, verifies against exit criteria, and accumulates corrections and codebase patterns across iterations. Based on [ralph-loop-kiro-specs](https://github.com/mreferre/ralph-loop-kiro-specs) by [mreferre](https://github.com/mreferre).

**When to use:** automate Kiro spec task implementation, run kiro-cli in a loop, drive a spec to completion through repeated agent iterations, set up or troubleshoot the Ralph Loop workflow, understand progress tracking, corrections, codebase patterns, and the summary dashboard.

📄 [View full documentation](skills/ralph-loop-kiro-specs/SKILL.md)

---

### 🏗️ Loop Architect — Agent Loop Design Coach [![Security: A — Skills Directory](https://www.skillsdirectory.com/api/skills/fabricioctelles-loop-architect/badge)](https://www.skillsdirectory.com/skills/fabricioctelles-loop-architect) · `code-scaffolding-and-templates`
Design well-structured agent loops with best-practice coaching and cross-model review gates before you run them. Interviews you, critiques your design against built-in rubrics, wires in reviewers/judges, and emits portable artifacts (`loop.yaml`, `RUN_IN_SESSION.md`, `run-loop.py`). Integrates natively with Kiro CLI's `/goal` and subagent review loops. Based on [Looper](https://github.com/ksimback/looper) by [Kevin Simback](https://github.com/ksimback).

**When to use:** design an agent loop, set up a self-review or LLM-as-judge loop, build a multi-model council, create review-gated iterative workflows, or scaffold a `/goal`-driven process with typed verification and termination guards.

📄 [View full documentation](skills/loop-architect/SKILL.md)

---

### 👑 Pstack Skills — 22 Playbooks for Claude Code, Cursor & OpenCode [![Security: A — Skills Directory](https://www.skillsdirectory.com/api/skills/fabricioctelles-pstack-skill/badge)](https://www.skillsdirectory.com/skills/fabricioctelles-pstack-skill) · `code-quality-and-review`
Self-contained port of Lauren Tan's [pstack](https://github.com/cursor/plugins/tree/main/pstack) (`poteto-mode`) — 22 playbooks, 33 procedures, 24 engineering principles. No plugin install, no Cursor required. Runs in Claude Code, Cursor, Kiro, and OpenCode. One orchestrator that reads your task, picks the right playbook (bug fix, feature, refactoring, perf, investigation, prototype, babysit, shipping, autonomous run, multi-phase plan), routes to bundled procedures (how, why, architect, arena, swarm, interrogate, unslop, tdd), and applies engineering principles with traceable citations.

**When to use:** any task that needs rigor — nontrivial code changes, architecture decisions, debugging with repro-first discipline, adversarial reviews, PR babysitting and shipping, long autonomous runs — or "poteto-mode", "work like poteto", "pstack". Works single-model; panels degrade to fresh-context passes without weakening any verification gate.

**Version 1.9:** New `reframe` procedure: the expert words for what you're building, terms borrowed from neighboring fields, every cited source checked, then your description rewritten. New `no-prose` procedure: turn enforceable rules in agent-facing docs into code, lints, or tests, and prune the remaining prose by blinded ablation. statechart now compiles Lean 4 proofs into a lemma dependency chart and a proof tree, flagging `sorry`, failing steps, native code, and custom axioms. Lean 4.34.1 comes from `LEAN_SYSROOT` or `PATH` and is never installed automatically. The Eval playbook adds preregistration, control and negative-control arms, ablation, `k >= 2` trials, and position and verbosity bias checks.

📄 [View full documentation](skills/pstack-skill/README.md)

---

### ✍️ Humanizar — AI Text Humanizer for Brazilian Portuguese [![Security: A — Skills Directory](https://www.skillsdirectory.com/api/skills/fabricioctelles-humanizar-skills/badge)](https://www.skillsdirectory.com/skills/fabricioctelles-humanizar-skills) · `code-quality-and-review`
Strips mechanical writing signals from Brazilian Portuguese text and restores rhythm, precision, and voice. Removes AI slop patterns, restores semantic entropy, and injects voice and personality. The goal is a better text, not a fooled detector: no rewrite can guarantee that a tool will classify the result as human, and the skill treats AI-detector scores as an invalid criterion. Born from the English `humanizer` skill but evolved into something far more complete — with 55+ patterns specific to PT-BR that no other source has cataloged.

**Origin story:** I started from the English [humanizer](https://github.com/blader/humanizer) skill by [@blader](https://github.com/blader) (based on Wikipedia's "Signs of AI writing"), researched what makes AI text detectable specifically in Brazilian Portuguese, discovered there was *zero* consolidated material on PT-BR AI patterns, cataloged 55+ patterns from scratch (including 10 exclusive to Brazilian Portuguese like gerundismo, officialese, and ENEM-style hedging), incorporated the [tropes.fyi](https://tropes.fyi) directory and the concept of [semantic ablation](https://www.theregister.com/2026/02/16/semantic_ablation_ai_writing/) (The Register, 2026), and built a skill that doesn't just remove bad patterns — it restores the entropy that AI strips away.

**Why it's better for PT-BR than the original:**
- 55+ patterns vs 25 (including 10 that only exist in Brazilian Portuguese)
- Semantic entropy restoration with explicit alerts (not just removal)
- 6 voice presets calibrated for Brazilian contexts (crônica, journalistic, academic, corporate, social media, WhatsApp)
- Examples are culturally Brazilian, not translations from English
- Preserves naturalized foreign words (feedback, deploy, churn) — fighting linguistic purism is itself a humanization signal
- Uses the Brazilian *crônica* literary tradition as the gold standard for natural writing

**When to use:** humanize PT-BR text, remove AI slop, rewrite with voice, fix generic/bureaucratic tone, review text from another agent, "tirar cara de IA", "dar vida ao texto".

**Improvements in v1.2 (Jun 2026):**
- Added automatic document type detection with fallback (Step 0.5) — auto-selects the best voice preset
- Added post-rewrite scoring with 5 weighted dimensions (Step 5.5) — quantifiable quality gate
- Added iterative loop with strategy fallback — retries with different approaches when score < 60
- Loop protocol compatible with external orchestrator skills (ralph-wiggum, goal)
- Inspired by [humanize-it](https://github.com/smallnest/goal-workflow/blob/master/skills/humanize-it/SKILL.md) by [@smallnest](https://github.com/smallnest)

**New in v1.3 (Jul 2026):**
- Added **📋 Português Simplificado** voice profile — accessible writing inspired by PorSimples (NILC/USP) and Brazil's Lei 15.263/2025 (National Plain Language Policy)
- 7 syntactic simplification operations based on PorSimples research (sentence splitting, passive→active, SVO reordering, discourse marker substitution, apposition removal, lexical simplification, subject explicitation)
- New reference file `references/padroes-portugues-simplificado.md` with ~50 lexical substitutions, quantitative metrics from NILC-Metrix (ASL, TTR, syntactic complexity), 15 writing rules in 3 priority levels, and 4 application domains (government, health, tech, education)
- Integration with TRAVA FACTUAL: explicit rules for when NOT to simplify (modality, causality, exceptions)
- Now 10 voice profiles (was 9): Crônica, Jornalístico, Acadêmico, Corporativo Informal, Post de Rede Social, WhatsApp, Jurídico, Didático, **Português Simplificado**, and Voz Neutra

**New in v1.5 (Sep 2026):**
- 3 new **rapid-consumption profiles** inspired by the [Attention-Span](https://github.com/alexgreensh/attention-span) project: **➡️ Assertivo** (short paragraphs, arrows, bold lead-ins), **🔹 Enxuto** (facts only, checklists, zero fluff), and **📊 Resumo** (maximum compression for busy executives) — regras comuns adaptadas de [i-have-adhd](https://github.com/ayghri/i-have-adhd) (MIT)
- New reference file `references/padroes-consumo-rapido.md` with formatting rules, cut rules, TRAVA FACTUAL integration, and verification checklist
- Updated Step 1 (detection) with 3 new automatic signals
- Updated Step 3 (references) with the new rapid-consumption reference
- Updated Step 5 (voice application) with Apply/Avoid for all 3 profiles
- Updated Step 6 (false-positive guard) with 6 specific exceptions: bold lead-ins, arrows, short sentences, checklists, long lists, and single-line paragraphs
- Added brevity verification in Step 7 (5 items): propositions preserved, warnings not removed, scope not generalized, modality preserved, exact numbers kept
- **TRAVA FACTUAL reinforced:** brevity compresses *form*, not *content* — never omit warnings, numbers, or scope conditions
- Now **13 voice profiles** (was 10)

**New in v1.4 (Aug 2026):**
- Added **Step 6 — false-positive guard**, which runs before final verification and *unmarks* signals that are not AI at all: flawless grammar, dry prose, legal/academic register, dialogue em-dashes, isolated connectives, curly quotes on their own, correct commas, scoped hedging, real alternatives. Includes an explicit warning against AI-detector scores, which misfire against neurodivergent and non-native writers
- Added **human marks to preserve** — contractions (`pra`, `tá`, `cê`), regionalisms (`uai`, `oxe`, `tchê`), mixed feelings, parenthetical self-correction, dated slang, sentence-length variation. The skill must not "fix" these by standardization
- Added **`modo_criacao`** (writing from scratch): the pattern list becomes an output filter rather than a repair pass. Write first, then sweep — starting with the five patterns that account for most slips in new text
- Five new patterns: fabricated source (a *specific* reference that does not exist — never repair it, flag it), title echo, false alternative rejected, documentation describing the previous version, and t-shirt maxim
- Em-dash recalibrated from weight 1 to **weight 2**, with a mandatory sweep for `—`, `–` and ` -- ` before delivery, plus explicit exceptions (fiction dialogue, author sample)
- Regression suite extended to T8 (human-mark preservation and fabricated-source handling)

**Credits and sources for `humanizar`:**

The false-positive guard, the human-marks list, the from-scratch writing mode and five patterns were incorporated from [PedroLLou/humanizador](https://github.com/PedroLLou/humanizador) (MIT), the Brazilian Portuguese version of [blader/humanizer](https://github.com/blader/humanizer) (MIT), which in turn derives from [Wikipedia: Signs of AI writing](https://en.wikipedia.org/wiki/Wikipedia:Signs_of_AI_writing), maintained by WikiProject AI Cleanup.

Portuguese-language sources behind those adaptations:

- Marcelo Sabbatini, ["Texto chocho: como identificar a escrita da IA?"](https://iaedpraxis101.substack.com/p/texto-chocho-como-identificar-a-escrita), IAEdPraxis — source for *crucial* and *mergulhar* as PT-BR markers, generic adjectives, the serial comma and the period-inside-quotes convention
- Marina Semensato, ["Como saber se um texto foi feito por inteligência artificial?"](https://exame.com/tecnologia/examelab/como-saber-se-um-texto-foi-feito-por-inteligencia-artificial/), Exame — connective overuse, conclusions that only restate the text, forced triads and "não é X, é Y"
- [Inteligência artificial na Wikimedia](https://pt.wikipedia.org/wiki/Intelig%C3%AAncia_artificial_na_Wikimedia), Portuguese Wikipedia — em-dash overuse, "além disso" overuse, promotional material, curly quotes and non-existent references
- Pew Research Center, ["How Much of the Internet Is Written With AI?"](https://www.pewresearch.org/data-labs/2026/08/20/how-much-of-the-internet-is-written-with-ai/) (2026) — measures the growth of em-dashes, serial commas and negative parallelism. **The sample covers English-language pages only**, so it is evidence of the mechanism, not of Portuguese

**Confidence levels.** No single pattern proves artificial origin; the signal is accumulation. These have direct support in published Portuguese sources or in released measurements: AI vocabulary, negative parallelism ("não apenas X, mas Y"), the aparte em-dash, decorative emoji, curly quotes, chatbot leftovers, stacked connectives, English-imported punctuation and fabricated sources. The rest are heuristics, not proof.

The **Português Simplificado** profile derives its operations from the PorSimples project (NILC/USP) and the techniques associated with Brazil's Lei 15.263/2025 (National Plain Language Policy).

📄 [View full documentation](skills/humanizar/SKILL.md)

---

### 🌐 Human-AI — AI Text Humanizer for English [![Security: A — Skills Directory](https://www.skillsdirectory.com/api/skills/fabricioctelles-human-ai-skills/badge)](https://www.skillsdirectory.com/skills/fabricioctelles-human-ai-skills) · `code-quality-and-review`
Strips mechanical writing signals from English text and restores rhythm, precision, and voice. Combines pattern detection (43 patterns across 3 tiers), statistical rhythm measurement (burstiness, TTR, entropy), and voice injection into a single iterative skill. Built on research from the RAID Benchmark (ACL 2024) and NeurIPS 2023. Same positioning as `humanizar`: the metrics are measurable proxies for natural rhythm, not a scoreboard to beat, and detector scores never decide what gets rewritten.

**Origin story:** Companion to the PT-BR `humanizar` skill, but 100% original English work. Synthesizes the best of three open-source humanizer skills: [blader/humanizer](https://github.com/blader/humanizer) (10.6K stars, 29 patterns), [brandonwise/humanizer](https://github.com/brandonwise/humanizer) (560-term vocab filter, statistical signals), and [Aboudjem/humanizer-skill](https://github.com/Aboudjem/humanizer-skill) (43 patterns, P31-P43 emerging 2026 discoveries). Goes beyond all three by adding: research-calibrated empirical baselines, iterative scoring with strategy fallback, 7 voice presets, a `scripts/measure.py` for deterministic metrics, and the critical insight that synonym-swapping changes nothing while structural paraphrasing does — the RAID study measured that as detector accuracy dropping from 70.3% to 4.6%, which is evidence about rhythm and sentence architecture, not a goal in itself.

**Why it's different from the existing humanizer skills:**
- 43 patterns (including P31-P43 emerging patterns from 2026 community research)
- Research-backed metrics: TTR human 0.553 vs AI 0.455 (SSRN), burstiness +0.70 vs 0.00 (GPTZero)
- `scripts/measure.py` — deterministic TTR/burstiness/entropy calculation (zero dependencies)
- 7 voice presets calibrated for English contexts (essay, journalistic, academic, corporate, social, casual, legal, instructional)
- Anti-synonym-swap enforcement: Step 2 requires full sentence restructuring, not word replacement
- 7 documented gotchas from real-world humanizer skill failures
- Iterative loop with scoring (0-100) and strategy fallback table
- Composes with external loop skills (ralph-wiggum, goal)

**When to use:** humanize English text, remove AI slop, de-slop content, make text sound human, add voice, fix bland/generic tone, bypass AI detection, pass GPTZero/Originality.ai, review text from another agent, rewrite naturally.

📄 [View full documentation](skills/human-ai/SKILL.md)

---

### 🔐 auth.md — Agent Authentication Protocol [![Security: A — Skills Directory](https://www.skillsdirectory.com/api/skills/fabricioctelles-auth-md-skills/badge)](https://www.skillsdirectory.com/skills/fabricioctelles-auth-md-skills) · `library-and-api-reference`
Generates, validates, and explains [auth.md](https://auth-md.com) files — the open protocol that lets AI agents register for services on behalf of users without signup forms. Supports the Agent Verified flow (ID-JAG identity assertions via trusted providers like OpenAI, Anthropic, Cursor) and the User Claimed flow (OTP-based registration with anonymous start or email required entrypoints). Extends RFC 9728 (Protected Resource Metadata) with CIMD support.

**When to use:** make your app agent-ready by publishing an `auth.md`, generate Protected Resource Metadata and Authorization Server metadata with `agent_auth` block, validate an existing `auth.md` against the protocol spec, implement agent registration endpoints (`/agent/auth`, `/agent/auth/claim`, `/agent/auth/revoke`), understand how the auth.md protocol works, configure ID-JAG verification and trust lists, set up OTP claim ceremonies.

📄 [View full documentation](skills/auth-md/SKILL.md) | 🌐 [auth-md.com](https://auth-md.com)

---

### 📦 OKF — Open Knowledge Format [![Security: A — Skills Directory](https://www.skillsdirectory.com/api/skills/fabricioctelles-okf-open-knowledge-format/badge)](https://www.skillsdirectory.com/skills/fabricioctelles-okf-open-knowledge-format) · `library-and-api-reference`
Create, validate, and enrich [Open Knowledge Format](https://github.com/open-knowledge-format/open-knowledge-format/blob/527e81a/SPEC.md) bundles — the open spec (v0.3) that formalizes the "LLM Wiki" pattern into a portable, interoperable format for organizational knowledge. Markdown files with YAML frontmatter, consumable by any AI agent without an SDK. Covers provenance, trust (current verification events), lifecycle (`status`, `superseded_by`, `stale_after`), attested computations, and bundle metadata. Includes a bash validator, conversion guides (Notion, Obsidian, CSV), and integration with Google Cloud Knowledge Catalog via kcmd CLI/MCP. Development moved from the deprecated [GoogleCloudPlatform/open-knowledge-format](https://github.com/GoogleCloudPlatform/open-knowledge-format) repo (marked deprecated 2026-11-18).

**When to use:** create OKF bundles, validate conformance, enrich concepts with schema/sources/cross-links, convert existing knowledge (Notion exports, Obsidian vaults, spreadsheets) to OKF, structure a knowledge base for AI agent consumption, generate index.md and log.md files, push bundles to Knowledge Catalog via kcmd.

📄 [View full documentation](skills/okf-open-knowledge-format/SKILL.md) | 🌐 [okf.md](https://okf.md)

---

### 🌐 Website Spec _(moved)_

> **This skill has been retired.** The original project now offers a more complete skill with 140+ topics, live updates via MCP server, delta re-audits, and MDN pairing — far beyond what we maintained here.
>
> 👉 **Use the official skill:** https://specification.website/.well-known/agent-skills/specification-website/SKILL.md
>
> MCP endpoint: `https://mcp.specification.website/mcp`

---

### 🔒 LGPD Check
> **Migrated** → This skill moved to [github.com/lgpd-app/skills](https://github.com/lgpd-app/skills)

Audits websites for compliance with Brazil's LGPD (Lei 13.709/2018).

---

### 🔒 LGPD.md
> **Migrated** → This skill moved to [github.com/lgpd-app/skills](https://github.com/lgpd-app/skills)

Generates and validates `lgpd.md` files — the LGPD compliance declaration standard.

---

### 📊 Skill Evaluation [![Security: A — Skills Directory](https://www.skillsdirectory.com/api/skills/fabricioctelles-skill-evaluation/badge)](https://www.skillsdirectory.com/skills/fabricioctelles-skill-evaluation) · `code-quality-and-review`
Evaluate any agent skill against a merged framework — Anthropic's Claude Code best practices plus Matt Pocock's writing-great-skills methodology — across 4 axes (Trigger, Structure, Steering, Pruning). Produces an evidence-cited scorecard (0–100), a weighted overall score, and diagnosed failure modes with prioritized fixes.

**v2.2 — Trigger Eval (empirical):** now includes an empirical trigger-testing step inspired by Philipp Schmid's (Google DeepMind) talk ["Don't Ship Skills Without Evals"](https://www.youtube.com/watch?v=0vphxNt4wyk). Generates 5 should-trigger + 5 should-not-trigger prompts, runs them via independent sub-agents, and measures whether the skill's description actually causes invocation — bridging the gap between static quality analysis and runtime validation.

**When to use:** evaluate a skill, rate skill quality, audit SKILL.md, compare two skills, skill scorecard, review best practices compliance, or check if a skill is production-ready.

**18 scored criteria across 4 axes:** Invocation design · Description quality · Steps vs. reference clarity · Branch-aware disclosure · Conciseness · Coherent scope · Leading words · Completion criteria · Gotchas · Grounded in expertise · Avoids railroading · No-ops · Single source of truth · Relevance & sediment + 4 conditional (Setup flow · Memory · Scripts · Hooks)

**5 bonus patterns (measured, not scored):** Validation loops · Output templates · Procedures over declarations · Defaults over menus · Trace-checkable steering

**How it differs from [agentskills.io evals](https://agentskills.io/skill-creation/evaluating-skills) and [skill-creator benchmark](https://claude.com/blog/improving-skill-creator-test-measure-and-refine-agent-skills):**

| | This skill | agentskills.io evals | skill-creator benchmark |
|---|---|---|---|
| Evaluates | Skill **structure** quality + **trigger** empirically | Skill **output** quality | Output + regression + obsolescence |
| Method | Static inspection + sub-agent trigger eval | Run test cases + grade | A/B blind comparison + multi-agent |
| When | Is it well-built? Does it trigger correctly? | Does it work? | Did it regress? Still needed? |
| Output | Scorecard + grade A-F + trigger hit/leak rates | pass_rate, tokens, time | benchmark.json + comparator verdict |
| Platform | Any agent | Any agent | Claude Code only (plugin) |

Use in sequence: **skill-evaluation** (design review + trigger testing) → **evals** (functional validation) → **benchmark** (ongoing monitoring).

📄 [View full documentation](skills/skill-evaluation/SKILL.md)

---

### 🧹 Slop Eval — Design Slop Evaluator [![Security: A — Skills Directory](https://www.skillsdirectory.com/api/skills/fabricioctelles-slop-eval/badge)](https://www.skillsdirectory.com/skills/fabricioctelles-slop-eval) · `code-quality-and-review`
Objectively evaluates a UI/web design against [the pols.dev anti-slop design law](https://pols.dev/slop.md): sweeps an ID'd catalog of slop tells across 6 families (color & light, typography, components, layout, motion, execution), checks 6 absolute execution rules, and scores 8 weighted axes — including a 3x-weighted Signature axis with a hard gate, so a "clean but empty" page can't hide behind restraint. Emits a Slop Report with a 0–100 Slop Index and grade A–F. Every finding follows **cite-or-cut**: no concrete evidence (hex value, font name, file:line, screenshot region), no tell.

**How it evaluates:** live URL (browser-automation SOP: dual-viewport full-page captures, interaction pass, zoom crops), static screenshots, code path (grep-led sweep), or Figma export — anything not observable is marked Unverifiable, never guessed. Deterministic scoring via `scripts/score.py`, with a `--fail-below` CI gate for blocking PRs on preview-deploy design quality.

**When to use:** evaluate design slop, generate a slop report, check if a design looks AI-generated or generic, audit a landing page design, de-slop review, compare two designs (before/after), track design evolution over time.

**New in v1.1.0 (Aug 2026):**
- **Section Ledger:** per-section verdicts (CLEAN/SUSPICIOUS/INFLATED/CRITICAL) with tell density bands and action recommendations
- **Design Contexts:** context-aware evaluation for landing pages, SaaS dashboards, editorial, and e-commerce — adjusts priority tells and tolerances per design type
- **Exclusion System:** formalized `// BRIEF:`, `// DESIGN DECISION:`, `// CONTEXT:`, `// PREMIUM PAIR:` tags for documenting excluded tells with audit trail
- **Tracking Mode:** temporal evolution analysis with tells resolved/introduced, regressions, velocity metrics, and recommendations for next iteration
- **Adding Soul Guide:** prescription-oriented guide for injecting personality into each axis — not just "remove tell X" but "replace with premium alternative Y"
- **Expanded Quality Checklist:** 25+ checks across 6 phases (pre-sweep, during-sweep, exclusion, post-sweep, report, self-audit) including portability and defense tests

**Companions:** method inspired by [skill-evaluation](skills/skill-evaluation/SKILL.md); for text (not design), [human-ai](skills/human-ai/SKILL.md) and [humanizar](skills/humanizar/SKILL.md) do the de-slopping.

📄 [View full documentation](skills/slop-eval/SKILL.md)

---

### 🛡️ Security Specialist [![Security: A — Skills Directory](https://www.skillsdirectory.com/api/skills/fabricioctelles-security-specialist/badge)](https://www.skillsdirectory.com/skills/fabricioctelles-security-specialist) · `runbooks`
Full-stack application security agent — performs SAST (static code analysis), DAST (dynamic testing against running apps), threat modeling, vulnerability triage, remediation, and penetration testing. Combines source code review with live testing against local dev servers or production targets for complete evidence correlation.

**When to use:** security scan a repository, review a PR for security issues, build a threat model, triage vulnerability findings, fix a security bug, pentest a web application, validate a security fix, track findings to GitHub/Jira/Linear, generate a security report.

**Key features:**
- **Input-driven SOP**: path only → SAST + dev DAST; path + URL → SAST + dev + prod; URL only → DAST
- **12 steering workflows**: full-scan, diff-review, pentest, hunting, threat-model, attack-paths, discovery, triage, remediation, tracking, validation, reporting
- **6-phase pipeline** (full-scan): Recon → Hunt → Validate → Report → Schema → Verify — with parallel agents and adversarial validation
- **9 attack classes**: Injection, Access Control, Resource/File, Cryptography, Business Logic, Feature Abuse, Chained Attacks, Wildcard, Obvious Things
- **12-angle hunting methodology**: sad path, boundaries, component assumptions, wrong ordering, concurrency, parser disagreements, round-trip fidelity, config control, privilege tracing, leaked context, parameter overrides, unverified claims
- **Adversarial validation**: separate agents try to DISPROVE findings (5 gates: exploitation, impact, baseline, mitigation, parser/runtime)
- **Structured JSON output**: findings.json validated against JSON schema with trace (entrypoint→propagation→sink), conditions, execution, confidence
- **Schema validator**: zero-dependency Node.js script (`validate-findings.cjs`) for CI integration
- **Multi-run additive coverage**: each run targets gaps from prior runs; single run finds ~50% of total vulnerabilities
- **5 utility scripts**: SQLite scan DB, file ranker, report finalizer, pentest automation, schema validator
- **Pentest tool cascade**: nmap → python-nmap → socket scan; nikto → wapiti3 → header checks; gobuster → dirsearch → urllib brute
- **Three-layer correlation**: source finding → dev exploit → prod confirmation
- **Dynamic baseline calibration**: compares patterns against industry-standard comparable applications

**Architecture:**
```
security-specialist/
├── SKILL.md              (router + core principles + anti-patterns)
├── steering/             (12 workflow docs including hunting methodology)
├── scripts/              (5 tools: Python + Node.js validator)
└── references/           (5 spec docs: finding format, report format, severity policy, artifacts, report-schema.json)
```

**Improvements in v2.0 (Jun 2026):**
- Added 6-phase audit pipeline with parallel agents (inspired by Cloudflare security-audit-skill)
- Added `steering/hunting.md` with 9 attack classes and 12-angle hunting methodology
- Added adversarial validation (Phase 3) and independent verification (Phase 6)
- Added `references/report-schema.json` for structured findings with trace, conditions, execution, confidence
- Added `scripts/validate-findings.cjs` zero-dependency JSON schema validator
- Added multi-run additive coverage strategy
- Added 10 anti-patterns to avoid in security audits
- Added dynamic baseline calibration to severity policy
- Enhanced finding format: simple (SQLite) + structured (JSON pipeline) dual format

📄 [View full documentation](skills/security-specialist/SKILL.md)

---

### 🚀 Astro Sites Manager [![Security: A — Skills Directory](https://www.skillsdirectory.com/api/skills/fabricioctelles-astro-sites-manager/badge)](https://www.skillsdirectory.com/skills/fabricioctelles-astro-sites-manager) · `ci-cd-and-deployment`
Comprehensive skill for building, migrating, and maintaining Astro v7 projects. Covers the full lifecycle: best practices, v6→v7 migration with structured plan, validation of breaking/deprecated patterns, AI-enhanced dev server (background mode, JSON logging), advanced routing with src/fetch.ts, route caching, Sätteri Markdown, Rust compiler, Starlight docs, Pagefind search, SEO, testing, and deployment to 8+ platforms including Coolify.

**When to use:** build Astro sites, upgrade to v7, deploy on Coolify/Vercel/Netlify/Cloudflare, validate breaking changes, configure Starlight docs, set up Pagefind search, use background dev server as AI agent, configure route caching.

**Key features:**
- MCP Astro Docs integration (real-time docs access)
- 10 reference files covering migration, validation, testing, deployment, Starlight, and more
- Coolify-specific deployment guide with 17-project battle-tested patterns
- Feature detection: v7 features activate only when available (safe on v6)

📄 [View full documentation](skills/astro-sites-manager/SKILL.md)

---

### 🔌 Agent Plugin Eval [![Security: A — Skills Directory](https://www.skillsdirectory.com/api/skills/fabricioctelles-agent-plugin-eval/badge)](https://www.skillsdirectory.com/skills/fabricioctelles-agent-plugin-eval) · `product-verification`
Audits, scores, and compares repositories containing portable Agent Plugins against the official [Agent Plugins specification](https://agent-plugins.org). Produces an evidence-cited 0–100 scorecard with conformance gate (PASS/PARTIAL/FAIL), identifies release blockers, and compares two plugins side by side. Works with any agent client — evaluates portable conformance, not client-specific features.

**When to use:** audit a plugin repo, check plugin.json or mcp.json conformance, validate bundled Agent Skills, assess MCP server configurations, produce a plugin scorecard, identify release blockers, compare two agent plugins.

**Key features:**
- Static-only audit (never executes plugin code, MCP servers, or scripts)
- 18-criterion rubric across 4 axes: Portable conformance, Components & integration, Safety & resilience, Product quality
- Conformance gates: PASS (no cap), PARTIAL (capped at 59), FAIL (capped at 39)
- Deterministic scoring via `scripts/score.py`
- Comparison mode for evaluating two plugins side by side
- Client-agnostic: evaluates against portable spec, not Codex/Claude/Cursor-specific features

📄 [View full documentation](skills/agent-plugin-eval/SKILL.md)

---

### 💰 Revenue-Centric Design [![Security: A — Skills Directory](https://www.skillsdirectory.com/api/skills/fabricioctelles-revenue-centric-design/badge)](https://www.skillsdirectory.com/skills/fabricioctelles-revenue-centric-design) · `runbooks`
Playbook of 134 evidence-backed principles for designing SaaS and startup products that convert, retain, and monetize — landing pages & CRO, checkout/forms, dashboards/data viz, onboarding/activation, churn reduction, pricing psychology, behavioral science, feature discipline, positioning/ICP, go-to-market, and AI-era differentiation. Every principle names its mechanism (decoy effect, Zeigarnik, Schwartz awareness levels…) and links back to its source post. Ships with revenue-math scripts (A/B sample size, churn→LTV, CAC per closed deal), an audit output template, per-project memory (`rcd-log.md`), and license-enforcing guardrail hooks.

**Origin story:** Richard ([@richardrx](https://x.com/richardrx), "Design for startups" — ex-Volkswagen, PayPal, IBM) published these principles as posts in Portuguese on X (134 principles in the current catalog). [Helio Costa](https://github.com/heliocosta-dev) obtained the author's permission, extracted the posts via the X API, translated them to English, and distilled them into the original skill ([heliocosta-dev/revenue-centric-design](https://github.com/heliocosta-dev/revenue-centric-design)). This repository hosts an evolved derivative of that work.

**Evolution measured with [skill-evaluation](skills/skill-evaluation/SKILL.md):** the as-downloaded skill scored **60/100 (B, borderline C)**; one improvement pass later, **73/100 (B)**:

| Criterion | before | after |
|---|---|---|
| Scripts & libraries | 0 | 75 |
| Gotchas section | 35 | 88 |
| Coherent scope | 55 | 72 |
| Progressive disclosure | 78 | 90 |
| Description for trigger | 78 | 90 |
| Repo footprint | 39 MB | 176 KB |

After the compared run, the skill also gained the audit template, the project log, full license compliance, and hook-based guardrails — each closing a finding the scorecard had prioritized. This is exactly the loop skill-evaluation was built for: **evaluate → fix the top findings → re-evaluate → compare.**

**When to use:** improve conversion on a landing page, fix activation/onboarding, reduce churn, design pricing tables and upgrade paths, sharpen ICP/positioning, apply behavioral-science mechanisms, sanity-check A/B tests, differentiate in the AI era.

**⚠️ License:** source-available, **not** Apache 2.0 — attribution to @richardrx required, and **gambling/betting/casino use is prohibited** (enforced at runtime by bundled hooks). See the [skill's LICENSE](skills/revenue-centric-design/LICENSE).

📄 [View full documentation](skills/revenue-centric-design/SKILL.md)

---

### 🎬 Motion Ad [![Security: A — Skills Directory](https://www.skillsdirectory.com/api/skills/fabricioctelles-motion-ad/badge)](https://www.skillsdirectory.com/skills/fabricioctelles-motion-ad) · `code-scaffolding-and-templates`
Produces a short motion-graphics video ad — a 15s Facebook/Instagram/TikTok spot — as a rendered MP4. Researches the destination landing page so every on-screen claim matches it, pulls real product imagery off the live site, animates one paused GSAP timeline in a single HTML page, and renders it frame-accurately through Playwright and ffmpeg. Ships a finished 15s 4:5 ad as a template (hook + phone → before/after scan reveal → 3D wall of outputs → showcase carousel + proof → CTA end card) whose entire brand and product content lives in one `CONFIG` object.

**When to use:** make a video ad, promo video or animated ad, produce Meta/TikTok/Reels creative in video form, cut a 9:16 or 1:1 version of a spot, or re-render an earlier ad with a different hook, hero or CTA.

**Key features:**
- **Frame-accurate, not screen-recorded** — `render.cjs` seeks the paused timeline per frame, so re-renders are deterministic
- **Claims verified against the destination page** — prices, counts and "free" claims have to exist on the landing page
- **Real assets only** — scrapes the product's own imagery; nothing invented, and `proof: null` drops the social-proof row when there's no real number
- **Rewriting beats, not building from zero** — `references/template-map.md` maps every `CONFIG` field, DOM id and geometry constant, with recipes for cutting a beat, adding one, and re-laying out to 9:16, 1:1 or 2×
- **Review loop built in** — contact-sheet tooling tiles assets and render stills into one JPG so a whole pass is checked in a single read

**⚠️ License:** [CC BY-NC 4.0](https://creativecommons.org/licenses/by-nc/4.0/) — **not** Apache 2.0. Created by [danny.md](https://www.danny.md/skills/motion-ad): free to use and remix, **not to sell**. This copy adds repo-standard metadata, portable skill-path resolution, a preflight check and `references/template-map.md`.

📄 [View full documentation](skills/motion-ad/SKILL.md)

---

> **Skills revised in March 2026** following the Anthropic standard for Agent Skills structure and quality.
> Source: [Improving Skill Creator: Test, Measure and Refine Agent Skills](https://claude.com/blog/improving-skill-creator-test-measure-and-refine-agent-skills)

## Installation

You can install these skills using any compatible installer or manually. Below are the most popular options.

### Via [Skills.sh](https://skills.sh/docs)

```bash
npx skills add https://github.com/fabricioctelles/skills
```

Or install a specific skill:

```bash
npx skills add https://github.com/fabricioctelles/skills -s startup-idea
npx skills add https://github.com/fabricioctelles/skills -s revenue-centric-design
npx skills add https://github.com/fabricioctelles/skills -s geo-optimization
npx skills add https://github.com/fabricioctelles/skills -s substack-expert
npx skills add https://github.com/fabricioctelles/skills -s humanizar
npx skills add https://github.com/fabricioctelles/skills -s human-ai
npx skills add https://github.com/fabricioctelles/skills -s pier-cloud
npx skills add https://github.com/fabricioctelles/skills -s coolify-operator
npx skills add https://github.com/fabricioctelles/skills -s astro-sites-manager
npx skills add https://github.com/fabricioctelles/skills -s security-specialist
npx skills add https://github.com/fabricioctelles/skills -s ultimate-design-system-master
npx skills add https://github.com/fabricioctelles/skills -s design-md-validator
npx skills add https://github.com/fabricioctelles/skills -s skill-evaluation
npx skills add https://github.com/fabricioctelles/skills -s slop-eval
npx skills add https://github.com/fabricioctelles/skills -s agent-plugin-eval
npx skills add https://github.com/fabricioctelles/skills -s agent-ready-cloudflare
npx skills add https://github.com/fabricioctelles/skills -s auth-md
npx skills add https://github.com/fabricioctelles/skills -s pstack-skill
npx skills add https://github.com/fabricioctelles/skills -s okf-open-knowledge-format
npx skills add https://github.com/fabricioctelles/skills -s ralph-loop-kiro-specs
npx skills add https://github.com/fabricioctelles/skills -s loop-architect
npx skills add https://github.com/fabricioctelles/skills -s resume-ats-beater
```

### Via [SkillKit](https://github.com/rohitg00/skillkit)

A package manager for skills with cross-agent translation. Runs with zero install:

```bash
npx skillkit add fabricioctelles/skills
```

Or install the CLI globally:

```bash
npm install -g skillkit                    # full
npm install -g skillkit --omit=optional    # slim, ~75% smaller, no native addons

skillkit install fabricioctelles/skills
```

Target specific agents (46 supported, including Claude Code, Cursor, Codex, Gemini CLI, Windsurf, Copilot, OpenCode, Kiro):

```bash
skillkit install fabricioctelles/skills --agent claude-code,cursor
```

**Cross-agent translation** — rewrites a skill into another agent's format:

```bash
skillkit translate humanizar --to cursor
skillkit translate --all --to windsurf,codex
skillkit translate slop-eval --to copilot --dry-run
```

`skillkit recommend` suggests skills based on your project's stack, and `skillkit ui` opens an interactive TUI.

### Via [Agent Skills CLI](https://www.agentskills.in/docs)

```bash
npm install -g agent-skills-cli
```

Then install the skills:

```bash
skills add https://github.com/fabricioctelles/skills
```

Or use without global install:

```bash
npx agent-skills-cli install https://github.com/fabricioctelles/skills
```

### Manual Installation

1. Clone this repository:
```bash
git clone https://github.com/fabricioctelles/skills.git
```

2. Copy the desired skill folder to your agent's skills directory:
```bash
# Example for Cursor
cp -r skills/geo-optimization .cursor/skills/
cp -r skills/substack-expert .cursor/skills/
cp -r skills/pier-cloud .cursor/skills/
cp -r skills/ultimate-design-system-master .cursor/skills/
cp -r skills/resume-ats-beater .cursor/skills/
cp -r skills/coolify-operator .cursor/skills/
cp -r skills/agent-ready-cloudflare .cursor/skills/
cp -r skills/ralph-loop-kiro-specs .cursor/skills/
cp -r skills/loop-architect .cursor/skills/
cp -r skills/humanizar .cursor/skills/
cp -r skills/auth-md .cursor/skills/
cp -r skills/astro-sites-manager .cursor/skills/
cp -r skills/agent-plugin-eval .cursor/skills/

# Example for Claude Code
cp -r skills/geo-optimization .claude/skills/
cp -r skills/substack-expert .claude/skills/
cp -r skills/pier-cloud .claude/skills/
cp -r skills/ultimate-design-system-master .claude/skills/
cp -r skills/resume-ats-beater .claude/skills/
cp -r skills/coolify-operator .claude/skills/
cp -r skills/agent-ready-cloudflare .claude/skills/
cp -r skills/ralph-loop-kiro-specs .claude/skills/
cp -r skills/loop-architect .claude/skills/
cp -r skills/humanizar .claude/skills/
cp -r skills/auth-md .claude/skills/
cp -r skills/astro-sites-manager .claude/skills/
cp -r skills/agent-plugin-eval .claude/skills/

# Example for Kiro
cp -r skills/geo-optimization .kiro/skills/
cp -r skills/substack-expert .kiro/skills/
cp -r skills/pier-cloud .kiro/skills/
cp -r skills/ultimate-design-system-master .kiro/skills/
cp -r skills/resume-ats-beater .kiro/skills/
cp -r skills/coolify-operator .kiro/skills/
cp -r skills/agent-ready-cloudflare .kiro/skills/
cp -r skills/ralph-loop-kiro-specs .kiro/skills/
cp -r skills/loop-architect .kiro/skills/
cp -r skills/humanizar .kiro/skills/
cp -r skills/auth-md .kiro/skills/
cp -r skills/astro-sites-manager .kiro/skills/
cp -r skills/agent-plugin-eval .kiro/skills/
```

The Agent Skills format is universal and works with any compatible agent. See the [official specification](https://agentskills.io/specification.md) for details.

## Repository Structure

```
skills/
├── startup-idea/
│   ├── SKILL.md
│   └── evals/    # 3 lenses: Graham, Koe, Godin
├── revenue-centric-design/
│   ├── SKILL.md
│   ├── references/  # 134 principles + audit output template
│   └── scripts/     # revenue math: A/B sample size, churn to LTV, CAC
├── geo-optimization/
│   ├── SKILL.md
│   └── references/  # guiding principles and case studies
├── substack-expert/
│   ├── SKILL.md
│   └── references/  # formatting best practices, SEO output example
├── humanizar/
│   ├── SKILL.md
│   └── references/  # 55+ AI patterns specific to Brazilian Portuguese (7 files)
├── human-ai/
│   ├── SKILL.md
│   ├── references/  # 43 EN patterns, empirical baselines
│   └── scripts/     # measure.py — deterministic metrics
├── pier-cloud/
│   ├── SKILL.md
│   ├── scripts/     # Python scripts for API consumption
│   └── references/  # API reference, troubleshooting guide
├── coolify-operator/
│   ├── SKILL.md
│   ├── references/  # pre-release notes (Coolify v4.8 RC)
│   └── evals/    # 15 test scenarios
├── astro-sites-manager/
│   ├── SKILL.md
│   └── references/  # Astro v7 migration, routing, deploy targets
├── security-specialist/
│   ├── SKILL.md
│   ├── steering/    # 12 workflow docs including hunting methodology
│   ├── scripts/     # 5 tools: Python + Node.js validator
│   └── references/  # 5 spec docs: finding/report format, severity policy
├── ultimate-design-system-master/
│   ├── SKILL.md
│   └── references/  # briefing questionnaire, 10 specialized prompt files
├── design-md-validator/
│   ├── SKILL.md
│   └── references/  # Google DESIGN.md spec, lint rules, export formats
├── skill-evaluation/
│   ├── SKILL.md
│   ├── references/  # 18 criteria across 4 axes, scorecard template
│   └── scripts/     # trigger eval runner
├── slop-eval/
│   ├── SKILL.md
│   ├── references/  # 8 axes of the anti-slop law
│   └── scripts/     # Slop Index calculator
├── agent-plugin-eval/
│   ├── SKILL.md
│   ├── agents/      # default evaluation agent
│   ├── references/  # spec checklist, 18-criterion rubric, output template
│   └── scripts/     # score.py + inspect_plugin.py (static audit)
├── agent-ready-cloudflare/
│   ├── README.md   # human-readable documentation with examples
│   ├── SKILL.md    # main skill (API docs, operational flow, prompt templates)
│   └── */SKILL.md  # 26 implementation sub-skills (robots-txt, mcp-server-card, etc.)
├── auth-md/
│   ├── SKILL.md
│   └── references/  # protocol template, validation rules, metadata schema, example, implementation guide
├── pstack-skill/
│   ├── README.md        # human-readable guide: install, use cases, model roles
│   ├── SKILL.md         # the orchestrator (playbook router, principles index, autonomy rules)
│   ├── UPSTREAM_COMMIT  # reviewed upstream reference
│   ├── worker.md        # rules every delegated agent reads first
│   ├── playbooks/       # 22 step-by-step workflows copied verbatim onto todolists
│   ├── references/      # 24 principles, 33 bundled procedures, adapters and upstream review
│   └── scripts/         # statechart compiler, log, audit and upstream checker
├── okf-open-knowledge-format/
│   ├── SKILL.md
│   ├── references/  # OKF spec v0.3 (v0.2 and v0.1 kept as legacy), bundle anatomy, enrichment rules
│   └── scripts/     # validate.sh — bundle validator
├── ralph-loop-kiro-specs/
│   ├── SKILL.md
│   ├── scripts/     # bash loop runner script
│   └── references/  # Ralph agent prompt template
├── loop-architect/
│   ├── SKILL.md     # loop design coach (adapted from Looper by ksimback)
│   ├── scripts/     # compiler and model detection
│   ├── templates/   # portable Python runner
│   ├── references/  # rubrics (goal, verification, council, control)
│   ├── schemas/     # loop.yaml JSON schema
│   └── examples/    # ai-workflow-mapping example
├── motion-ad/
│   ├── SKILL.md
│   ├── assets/      # template.html — finished 15s 4:5 ad, one CONFIG object
│   ├── references/  # template anatomy: render contract, CONFIG, geometry, recipes
│   └── scripts/     # render.cjs (GSAP→MP4), fetch-images.cjs, contact-sheet.py
└── resume-ats-beater/
    ├── SKILL.md
    └── references/  # diagnostic templates, output structure
```

## Author

Created by [ft.ia.br](https://ft.ia.br)

## References

- [Lessons from building Claude Code: How we use skills](https://claude.com/blog/lessons-from-building-claude-code-how-we-use-skills) — Anthropic's skill category framework (9 types)
- [Best practices for skill creators](https://agentskills.io/skill-creation/best-practices) — Writing guidance from the Agent Skills spec
- [Evaluating skill output quality](https://agentskills.io/skill-creation/evaluating-skills) — Eval-driven iteration with test cases and benchmarks

## License

Apache 2.0 — see [LICENSE](LICENSE) for details — **except where a skill directory contains its own LICENSE file, which governs that skill instead.**

⚠️ **Exception:** [`skills/revenue-centric-design/`](skills/revenue-centric-design/LICENSE) is **source-available, not open-source**. The underlying ideas are the intellectual property of Richard ([@richardrx](https://x.com/richardrx)), used with permission, and **may not be used for gambling, betting, or casino products**. That restriction survives any copy or derivative and is not waived by this repository's Apache 2.0 license.
