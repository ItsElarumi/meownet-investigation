# MeowNet CDN Hostname Comparison

Research date: 2026-12-16
Capture time: 2026-12-16 09:59:47 UTC

Raw evidence:
evidence/cookedasset/raw/legal_site_followup_20261216/cdn_comparison/observations.txt

Raw capture SHA-256:
a4067f339164c95125011672f8cff3d8f2c190eab8ececf74dacff625bdf1fe0

## 1. cdn.cookedasset.com

Google Public DNS returned status 3 (NXDOMAIN) for both A and AAAA queries.

The subsequent HTTPS request failed because the hostname could not be resolved. No HTTP response or remote IP was obtained.

This is a time-specific DNS observation. It does not establish when the hostname stopped resolving or whether it was previously operational.

## 2. cdn.meowii.app

The A query returned three IPv4 addresses:
- 104.26.15.175
- 172.67.69.245
- 104.26.14.175

The AAAA query returned no IPv6 address records in this response.

An HTTPS HEAD request to the root path returned HTTP 404. The response identified Cloudflare as the HTTP server layer.

The 404 applies only to the requested root path. It does not establish that other CDN paths are unavailable.

## 3. Comparison

At capture time, cdn.meowii.app resolved and responded over HTTPS, while cdn.cookedasset.com returned NXDOMAIN.

Both domains' DNS responses referenced Cloudflare nameservers. This establishes use of the same DNS provider, not common ownership, common origin infrastructure, or legal succession.

## 4. Relationship to frontend compatibility code

The previously examined meowii.app JavaScript accepts cdn.cookedasset.com as an allowed hostname and reconstructs accepted paths using cdn.meowii.app.

The live DNS result is consistent with a compatibility or migration mechanism that rewrites historical URLs to the current CDN namespace.

It does not establish that the old hostname is still actively used or that any particular old file has been migrated.

## 5. Limitations

- DNS and HTTP observations are point-in-time results.
- Only the root path was requested over HTTPS.
- No origin server or storage bucket was identified.
- No CDN file contents were retrieved in this comparison.
- Cloudflare DNS or proxy use does not identify the underlying operator.
- The results do not establish who owns either domain or the legal relationship between Cookedasset and meowii.

## 6. Assessment

The strongest supported conclusion is that the current meowii CDN hostname was operational at the DNS and HTTP layer during this capture, while the historical Cookedasset CDN hostname returned NXDOMAIN.

Combined with the frontend URL-normalisation code, this supports the existence of deliberate compatibility with the historical hostname. The reason for that compatibility and the legal or operational relationship remain unresolved.
