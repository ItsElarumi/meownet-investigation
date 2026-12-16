# MeowNet Launcher Network Observation Comparison

Research date: 2026-12-16

## 1. Purpose

Compare two third-party analysis reports concerning
files named MeowNetLauncher-win-Setup.exe.

The reports concern different SHA-256 hashes and
must not be treated as analysis of one identical file.

## 2. Report A

Analysis date: 2026-11-02

SHA-256:
ec35ea6dabcfcab838d17879b631c162f800c34eb3fc57b9cefad040ea52fb69

Source:
https://tools.malwaretips.com/file-scan/ec35ea6dabcfcab838d17879b631c162f800c34eb3fc57b9cefad040ea52fb69

Reported result:
8 of 71 antivirus engines flagged the file.

Reported network observations:
- cdn.meowii.app
- live.meowii.app
- 104.26.14.175
- 104.26.15.175

The report describes an unsigned installer and
does not establish malicious intent.

## 3. Report B

Analysis date: 2026-11-07

SHA-256:
04dbf2378d9c32d49fe0cd70a3c62112e63846550e704c1e5396d59ce7909d10

Source:
https://tools.malwaretips.com/file-scan/04dbf2378d9c32d49fe0cd70a3c62112e63846550e704c1e5396d59ce7909d10

Reported result:
1 of 69 antivirus engines flagged the file.

Reported network observations:
- launcher.cookedasset.com
- live.meowii.app
- 172.67.153.64
- 172.67.69.245

The report describes an unsigned installer and
does not establish malicious intent.

## 4. Comparison

Both reports identify live.meowii.app.

Report A identifies cdn.meowii.app.

Report B identifies launcher.cookedasset.com and
reports requests to release metadata paths.

These observations suggest that the analysed
files reference infrastructure associated with
both Cookedasset and Meowii naming.

They do not establish:
- Common legal ownership.
- Corporate succession.
- Who operates the observed infrastructure.
- Whether the files are official releases.
- Whether both files belong to the same release line.
- Whether the observed endpoints remain active.

## 5. Relationship to first-party disclosures

The current MeowNet Terms state that client software
used to connect is made by others and subject to
its own licence.

A third-party catalogue identifies Cookedasset
as developer and meowii as publisher.

Neither source independently authenticates the
Windows installer or its publisher.

## 6. Assessment

The repeated observation of live.meowii.app is
a useful technical lead.

The appearance of launcher.cookedasset.com in
one report and cdn.meowii.app in another is
consistent with a possible relationship between
the two naming environments.

That relationship remains unverified.

The reports are third-party observations, not
first-party confirmation.

## 7. Safety and limitations

No installer was downloaded or executed.

No access restrictions were bypassed.

No private accounts or personal data were accessed.

No conclusion of malware or misconduct is made.
