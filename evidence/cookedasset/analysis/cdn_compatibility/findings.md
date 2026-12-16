# MeowNet Website CDN Compatibility and Search Endpoint

Research date: 2026-12-16
Evidence source: Public JavaScript bundle downloaded from meowii.app
Bundle: layout-5031e6c57481cc27.js
SHA-256: beb806510891f7df61e427a2187e0bcc424c5ca652c6e71e37f0aefd4fce24d9

## 1. CDN URL compatibility

The captured JavaScript contains a URL-normalisation function in Webpack module 8435.

Observed configuration:
- Configured CDN base: https://cdn.meowii.app
- Explicitly accepted additional hostname: cdn.cookedasset.com

The function:
- Accepts a potential URL or path.
- Parses absolute HTTP(S) URLs.
- Rejects URLs with query strings or fragments.
- Accepts the configured CDN hostname or the additional allow-listed hostname.
- Extracts the path.
- Applies a restricted path-character expression.
- Reconstructs the URL using the configured cdn.meowii.app base.

Assessment:
This is direct evidence that the captured website frontend contains compatibility logic accepting the historical Cookedasset CDN hostname and normalising accepted paths to the current meowii.app CDN base.

It establishes a technical compatibility relationship in the website code. It does not establish common ownership, legal succession, shared infrastructure, or the identity of the CDN operator.

## 2. Search suggestions endpoint

The same bundle contains a search component referencing:
- Endpoint: /api/search/suggest?q=
- Minimum query length: two characters.
- Debounce delay: 200 milliseconds.
- Request method: fetch, with an AbortController signal.
- Expected response field: suggestions.

Assessment:
The website frontend sends search text to a same-origin search-suggestions endpoint. The captured code does not establish server-side logging, retention, profiling, or onward sharing.

## 3. Other third-party service indicators

The earlier keyword match for Segment was traced to Next.js router internals, specifically segment-prefetch identifiers. It is not evidence of the Segment analytics product.

No AI moderation vendor, VPN detection provider, or external WebSocket service was identified in the examined legal-page bundles.

## 4. Limitations

- Evidence concerns public website JavaScript, not the game client or backend.
- No CDN response contents or storage configuration were examined here.
- No DNS or hosting evidence establishes ownership of either CDN hostname.
- No evidence establishes when the compatibility logic was introduced.
- The code does not establish whether the historical hostname remains actively used by current users.
- Absence of a vendor reference in these bundles does not establish absence of a backend processor.

## 5. Overall assessment

The strongest supported finding is that the current meowii.app website contains explicit code-level compatibility for URLs using cdn.cookedasset.com, rewriting accepted paths to cdn.meowii.app.

This is a concrete technical link between the two branded CDN namespaces, but its legal, operational, and historical significance remains unresolved.
