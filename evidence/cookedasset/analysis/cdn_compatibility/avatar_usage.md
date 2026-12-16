# MeowNet CDN Compatibility: Avatar Usage

Research date: 2026-12-16

Evidence source:
evidence/cookedasset/raw/legal_site_followup_20261216/assets/layout-5031e6c57481cc27.js

Bundle SHA-256:
beb806510891f7df61e427a2187e0bcc424c5ca652c6e71e37f0aefd4fce24d9

## 1. Function usage

Webpack module 8435 exports the CDN URL-normalisation function.

The account-menu component imports that function and uses it when rendering an avatar image.

Observed logic:

- The component accepts an image value.
- If no image value is supplied, it uses DefaultImage.png.
- The image value is passed through the URL-normalisation function.
- The resulting URL is assigned to the image element's src attribute.

## 2. Significance

This establishes that the CDN compatibility function is integrated into the public website's account-avatar rendering path.

The function accepts cdn.cookedasset.com as an additional hostname and reconstructs accepted paths using cdn.meowii.app.

This is stronger evidence of practical frontend use than an isolated hostname allow-list.

## 3. Limitations

- The public bundle does not establish that any current account uses a historical Cookedasset URL.
- No account records or private user data were accessed.
- The existence or availability of DefaultImage.png was not independently verified.
- The code does not establish ownership or legal succession.
- The finding concerns the website avatar-rendering path, not necessarily the game client.

## 4. Assessment

The current website's account-avatar rendering code uses a URL-normalisation function that explicitly accepts the historical Cookedasset CDN hostname.

This demonstrates an operational frontend compatibility path between the two CDN namespaces.

Whether historical Cookedasset-hosted avatar assets were migrated, remain in use, or are served from the current CDN remains unresolved.
