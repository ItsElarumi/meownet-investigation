# EVIDENCE INTEGRITY REPORT

**Project:** Elarumi Research
**Repository:** `ItsElarumi/meownet-investigation`
**Verification date:** 16 December 2026

## 1. Purpose

This report records SHA-256 verification performed against the active repository manifests.

A matching digest supports byte-for-byte integrity relative to the recorded manifest. It does not independently establish source authenticity, truth, completeness, authorship or chain of custody.

## 2. Summary

Ten active manifests were checked. A `.bak` manifest was excluded.

| Result | Count |
|---|---:|
| Manifests checked | 10 |
| Manifests passed | 9 |
| Manifests failed | 1 |
| Failed individual entries | 2 |

The failed manifest contains two mismatches. Its other four entries passed.

## 3. Manifest results

| Manifest | Result |
|---|---|
| `evidence/cookedasset/analysis/SHA256SUMS_20261216.txt` | PASS — 22 entries |
| `evidence/cookedasset/analysis/legal_site_comparison/SHA256SUMS.txt` | FAIL — 4 passed, 2 mismatched |
| `evidence/cookedasset/raw/capture_20261216_023546/SHA256SUMS.txt` | PASS — 21 entries |
| `evidence/cookedasset/raw/capture_20261216_023546/wayback/historical_legal_SHA256SUMS.txt` | PASS — 6 entries |
| `evidence/cookedasset/raw/capture_20261216_023546/wayback/snapshot_SHA256SUMS.txt` | PASS — 6 entries |
| `evidence/cookedasset/raw/legal_site_followup_20261216/SHA256SUMS.txt` | PASS — 22 entries |
| `evidence/cookedasset/raw/legal_site_followup_20261216/assets/SHA256SUMS` | PASS — 7 entries |
| `evidence/cookedasset/raw/legal_site_followup_20261216/cdn_comparison/SHA256SUMS` | PASS — 1 entry |
| `evidence/cookedasset/raw/legal_site_followup_20261216/current_pages/SHA256SUMS.txt` | PASS — 6 entries |
| `evidence/cookedasset/raw/store_research/SHA256SUMS.txt` | PASS — 12 entries |

## 4. Failed manifest

Manifest:

`evidence/cookedasset/analysis/legal_site_comparison/SHA256SUMS.txt`

### 4.1 `legal_meowii_privacy.txt`

Recorded digest:

`b9f975984e48cb811bb68bf331c9f6aeab084e6c5daeff0340a9359721fc61c6`

Observed digest:

`17a5114313401f4039301ece8ed5755f28e2f79b9ff8d3ebbb0074c095588ab9`

### 4.2 `legal_meowii_privacy_html.txt`

Recorded digest:

`3c8a83244d82d439457a5aa55d4d70a375cf146284f53e1b6403113c7ae574ef`

Observed digest:

`55f3c3a19601aaf7ffb988a6bfdda2273f9602fc8b82f2a60c65c3f93d35a48f`

The other four entries returned `OK`.

## 5. Git comparison

Both affected files were checked against their committed Git versions.

The SHA-256 digests calculated from `git show HEAD:<path>` matched the digests calculated from the working files. The manifest itself was present in the initial commit.

The file histories showed the initial repository commit, `d761d7a`, for both files. The working tree reported no changes to either file or the manifest.

The mismatch is therefore reproducible from the committed repository contents. It was not introduced by an uncommitted working-tree modification after that commit.

The available checks do not establish why the manifest contains different digests. The discrepancy may have arisen during initial capture, text extraction, manifest generation or another earlier step. The available evidence does not distinguish between these possibilities.

## 6. Treatment of the discrepancy

The original manifest has not been silently regenerated or replaced.

Any later correction should:

1. Preserve the original manifest.
2. Record the reason for correction if it can be established.
3. Create a dated replacement or supplementary manifest.
4. Identify exactly which files and digests changed.
5. Retain the original files and history.

A new digest is not proof that the underlying source is authentic.

## 7. What checksums establish

A successful check establishes that the checked file bytes match the digest recorded in the manifest at verification time, subject to the integrity of the manifest itself.

It does not prove:
- That a webpage was genuinely published by the named organisation.
- That an archive capture is complete.
- That a source statement is accurate.
- That a downloaded file was created or signed by a particular developer.
- That a file was authentic before the manifest was generated.
- That the original capture process was free from error.
- That every relevant source has been collected.

## 8. Repository state at the time of verification

At the time of the checksum verification session, the working tree reported:

`## master...origin/master`

No working-tree changes were reported during those verification checks.

The verification process itself was read-only. It did not repair, rewrite or regenerate any manifest. Documentation changes made after that session are separate from the checksum verification.

## 9. Reproduction

For a manifest using repository-root paths:

    cd ~/meownet-investigation
    sha256sum -c evidence/cookedasset/analysis/SHA256SUMS_20261216.txt

For a manifest using paths relative to its own directory:

    cd ~/meownet-investigation/evidence/cookedasset/raw/store_research
    sha256sum -c SHA256SUMS.txt

Always inspect individual entry results. A failed manifest may contain both matching and mismatching files.

## 10. Conclusion

Nine of ten active manifests passed. One manifest contained two mismatches, both reproduced from the initial committed Git versions.

The archive therefore has substantial successful checksum coverage alongside a documented integrity discrepancy that remains unresolved.

That discrepancy is not concealed, and no unsupported explanation is assigned to it.
