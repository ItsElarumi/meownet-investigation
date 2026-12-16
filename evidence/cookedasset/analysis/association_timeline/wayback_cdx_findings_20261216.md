# Wayback CDX — Cookedasset and Meowii Chronology

Research date: 2026-12-16
Source: Internet Archive CDX API
Endpoint: https://web.archive.org/cdx/search/cdx

## 1. Method

Four domain-wide CDX queries were performed:

- cookedasset.com
- legal.cookedasset.com
- meowii.app
- legal.meowii.app

Queries requested HTTP 200 HTML records and returned timestamp,
original URL, status code, MIME type and archive digest.

All four requests returned HTTP 200.

The domain-wide cookedasset.com query included legal.cookedasset.com
subdomain records. The two Cookedasset output files therefore
contained identical rows.

## 2. Cookedasset archive records

The earliest returned HTML capture was:

2026-06-03T08:13:38Z
https://legal.cookedasset.com/index.html
HTTP 200
Archive digest: EYXQ53OG3PCH5FFIOBVISCG3JO7W6ZZ5

Additional captures at 2026-06-03T08:13:49Z:

- https://legal.cookedasset.com/
  Digest: 62WIKFKXYEKQOSAIPST76MV7VINZINLI

- https://legal.cookedasset.com/privacy.html
  Digest: G6GOS4UWYX4CIUM5LVINRU5RWS7FBKYD

- https://legal.cookedasset.com/terms.html
  Digest: 6NJ4Z7FEB566O3EQ3G6ES6CTLO5RMX2O

These records corroborate the previously examined June 2026
archived Cookedasset legal pages.

## 3. Meowii archive records

### 3.1 Early website and administration route

2026-07-05T20:11:56Z
https://admin.meowii.app/login
HTTP 200
Archive digest: 5C5DRPR3CPS4EP7TBEU5N4F7WEPZQRYM

This is the earliest returned Meowii-related HTML record in
the queried domain-wide results.

It establishes that this URL was archived. It does not establish
who operated the administration service, whether login worked,
or what permissions the service provided.

### 3.2 Public website

2026-07-10T04:40:17Z
https://meowii.app/
HTTP 200
Archive digest: DGD2RU6QHWRIWY6XYCSZGBUIWLIQQSYJ

Additional captures on 10 July:

- /faq
  Digest: I3VH6BPX35ARYGUIRXM6XZL4MRAFRF22

- /announcements
  Digest: HWMS6XJWNJZVUOEOW6DOTEUMSVNPVKGF

These are the earliest returned captures for the public homepage,
FAQ and announcements routes in this dataset.

### 3.3 Legal website

2026-07-12T16:05:34Z
https://legal.meowii.app/index.html
HTTP 200
Archive digest: QXC7QLB5WWOAHQV2T5YG47SV5RISCR7T

Additional captures:

- 2026-07-12T16:05:36Z — legal homepage
  Digest: A74EONAP4EWM2XGSHYDE4XTIOXR47CNB

- 2026-07-12T16:05:45Z — privacy page
  Digest: QX5HPFIPCQO7V2LQYNSIIXYNJQPRLHJW

- 2026-07-12T16:05:45Z — terms page
  Digest: WSAF36LONSLPX5LDZ5AB5JFTHGJTFLSN

### 3.4 Later service and support routes

The returned records include:

- 2026-10-23 — status.meowii.app homepage and related routes.
- 2026-10-25 — public privacy, terms and data-deletion routes.
- 2026-11-01 — meowii.app download route.
- 2026-11-01 — support.meowii.app homepage and help routes.
- 2026-11-22 — support.meowii.app/help/pc.
- 2026-12-03 — blog.meowii.app/celebrating-200k.
- 2026-12-07 — blog.meowii.app homepage.

These are archive URL and capture observations. Page content
has not been established by the CDX metadata alone.

## 4. Download-page significance

The CDX dataset records:

2026-11-01T18:21:30Z
https://meowii.app/download
HTTP 200
Archive digest: GBX27ELXRF5MQIU6JMJDQZUDPXT7RFWO

A later direct request on 2026-12-16 returned HTTP 403 with
a Cloudflare challenge.

The two observations are not contradictory: they concern
different dates and access conditions.

The archived HTTP 200 does not establish that a downloadable
installer was successfully retrieved, nor does it authenticate
the publisher or software.

## 5. Chronological comparison

The returned archive records place the observed Cookedasset
legal pages on 3 June 2026.

The earliest returned Meowii-related record is an administration
login URL on 5 July 2026. The public homepage follows on
10 July, and the legal website follows on 12 July.

This establishes an archive-observed sequence, not the
actual founding, launch or ownership dates of either entity.

The meowii.app RDAP registration record separately confirms
registration on 2026-06-13T22:17:46.594Z.

The archive observations therefore show that the domain was
registered before the earliest returned Meowii-related archive
capture. They do not establish who registered it.

## 6. Limitations

- CDX results depend on Internet Archive crawl coverage.
- Earliest returned capture is not necessarily first publication.
- HTTP 200 does not establish that a page was fully functional.
- Archive digests are not SHA-256 hashes of the original website.
- CDX metadata alone does not establish page contents.
- Domain and subdomain records do not establish common ownership.
- No inference of acquisition, succession, partnership or rebranding
  is made from chronology alone.
- Individual user-profile URLs are deliberately excluded from
  this report because they are unnecessary to the corporate
  and service chronology.

## 7. Raw evidence

Directory:
evidence/cookedasset/raw/association_timeline_20261216/wayback/

CDX response files:

- cookedasset_com_cdx.json
- legal_cookedasset_com_cdx.json
- meowii_app_cdx.json
- legal_meowii_app_cdx.json

Response headers are stored alongside the corresponding files.

The capture script is:
capture_cdx.sh

## 8. Assessment

The archive records establish that Cookedasset legal pages
were captured in early June 2026 and that Meowii-related
administration, public website and legal routes were captured
during July 2026.

They provide a more precise chronology of publicly archived
web presence, but do not resolve the legal or corporate
relationship between Cookedasset, Meowii and MeowNet.
