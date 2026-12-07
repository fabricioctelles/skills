---
name: agent-ready-search-for-agents
description: >
  Sub-skill de agent-ready-cloudflare: Offer a site-wide search endpoint for
  agents at /.well-known/search (Search for Agents).
---
# Offer Search for Agents

Serve a site-wide search endpoint so agents can find information with one
request instead of crawling individual pages.
See [Search for Agents](https://developers.cloudflare.com/ai-search/how-to/search-for-agents/).

This check is informational: it does not affect the readiness level or score.

## Requirements

- Serve `GET /.well-known/search?q={query}` and return the most relevant content across the site
- On successful responses, set `Content-Type: text/markdown` and an `Accept-Query` header, and start the body with a `# Search results for: "<query>"` heading. The scanner needs at least one of the two (the header or the heading) to tell search results from an ordinary page — including a page that was converted to Markdown
- Return a clear error status (for example `503` with `Retry-After` while the index is being built) instead of an HTML page
- Advertise the endpoint in the `<head>` of HTML pages:

```html
<meta name="agent:instructions" content="Use this search API to find relevant content across this site with keywords or natural-language queries, instead of crawling individual pages. Results are returned in Markdown.">
<meta name="agent:endpoint" content="https://YOUR-SITE.com/.well-known/search?q={query}">
<meta name="agent:method" content="GET">
<meta name="agent:documentation" content="https://developers.cloudflare.com/ai-search/how-to/search-for-agents/">
```

- If pages are also served as Markdown (`Accept: text/markdown`), advertise the endpoint in their YAML front-matter:

```yaml
---
agent:
  instructions: "Use this search API to find relevant content across this site with keywords or natural-language queries, instead of crawling individual pages. Results are returned in Markdown."
  endpoint: "https://YOUR-SITE.com/.well-known/search?q={query}"
  method: "GET"
  documentation: "https://developers.cloudflare.com/ai-search/how-to/search-for-agents/"
---
```

`{query}` is a literal placeholder that agents replace with their URL-encoded query.
The scanner reports both advertisements, but only the endpoint itself decides the result.
It also accepts the older `search` name in place of `endpoint`.

The official Cloudflare endpoint also supports the HTTP `QUERY` method (RFC 10008) with a `text/plain` or JSON `{"q": "..."}` body. The scanner validates `GET`. A live Search for Agents response on Cloudflare uses `Accept-Query: text/plain, application/json`, matching those `QUERY` body types.

## Cloudflare

Turning on [Search for Agents](https://developers.cloudflare.com/ai-search/how-to/search-for-agents/)
for a zone provisions an [AI Search](https://developers.cloudflare.com/ai-search/)
index of the site, serves `/.well-known/search`, and adds the `<meta>` tags to
HTML pages and an `agent:` block to
[Markdown for Agents](https://developers.cloudflare.com/fundamentals/reference/markdown-for-agents/)
front-matter automatically. The `<meta>` tags are added only to pages served to
visitors, not to requests from Workers, so a scanner running in a Worker may only
see the Markdown advertisement.

### Reference Worker

If you are not using the zone toggle, a Worker route can serve the endpoint.
Replace `searchSite()` with your own index. This example also accepts `QUERY`,
which is optional for the scanner.

```js
const SEARCH_PATH = "/.well-known/search";

export default {
  async fetch(request) {
    const url = new URL(request.url);
    if (url.pathname !== SEARCH_PATH) {
      return fetch(request);
    }

    if (request.method !== "GET" && request.method !== "QUERY") {
      return new Response("Method Not Allowed\n", { status: 405 });
    }

    // While the index is being built, prefer a clear error over HTML:
    // return new Response("Search index is being built\n", {
    //   status: 503,
    //   headers: {
    //     "Content-Type": "text/plain; charset=utf-8",
    //     "Retry-After": "60",
    //   },
    // });

    const query = await readQuery(request, url);
    const hits = await searchSite(query);
    const heading = `# Search results for: "${query}"`;
    const body = hits.length
      ? [heading, "", ...hits.flatMap(formatHit)].join("\n")
      : `${heading}\n\nNo results found.\n`;

    return new Response(body, {
      status: 200,
      headers: {
        "Content-Type": "text/markdown; charset=utf-8",
        "Accept-Query": "text/plain, application/json",
      },
    });
  },
};

async function readQuery(request, url) {
  if (request.method === "GET") {
    return (url.searchParams.get("q") || "").trim();
  }
  const contentType = request.headers.get("Content-Type") || "";
  if (contentType.includes("application/json")) {
    const body = await request.json();
    return String(body?.q || "").trim();
  }
  return (await request.text()).trim();
}

function formatHit(hit) {
  return [`## ${hit.source} (score: ${hit.score})`, "", hit.markdown, "", "---", ""];
}

// Replace with your site index. The official format is retrieved
// Markdown passages with a source path and a relevance score, not a generated answer.
async function searchSite(query) {
  return [];
}
```

To advertise the endpoint from the same Worker on HTML or Markdown responses,
add the four `agent:` fields from the Requirements section (`agent:instructions`,
`agent:endpoint`, `agent:method`, `agent:documentation`).

## Validate

```
POST https://isitagentready.com/api/scan
Content-Type: application/json

{"url": "https://YOUR-SITE.com"}
```

Check that `checks.contentAccessibility.searchForAgents.status` is `"pass"`.
The API check id is `searchForAgents` (not `search-for-agents`).
This check is informational and does not affect the readiness level or score.
