# MEOWNET, COOKEDASSET AND MEOWII

## Independent investigation report

**Research project:** Elarumi Research
**Research snapshot:** 16 December 2026
**Repository:** https://github.com/ItsElarumi/meownet-investigation

## 1. Executive summary

This investigation examines public information associated with MeowNet, Cookedasset and Meowii.

The research focuses on five questions:

1. Who is publicly identified as responsible for operating the current service?
2. What relationship, if any, exists between Cookedasset and the current meow.net team?
3. What do available privacy documents disclose about user information and external processing?
4. What can public platform metadata and historical records establish?
5. Can the provenance of the referenced Windows client be independently verified?

The evidence establishes that current legal documentation describes the service as operated by the “meow.net team”. The reviewed documents do not identify a registered legal entity, company number or named legal representative.

Historical Cookedasset legal material, current MeowNet-related policies, platform-store metadata and technical references create a legitimate basis for asking how the names and services relate. However, the material reviewed does not establish whether Cookedasset and the current meow.net team are the same legal person, separate entities or parties to another arrangement.

The current policy describes categories of account, device, activity and safety information, alongside disclosures about AI-assisted moderation and VPN-detection processing. Those are published statements. This investigation has not independently audited backend systems or verified actual processing.

An archived download page presented a Windows launcher reference. The identity of the software developer, signer and distributor has not been independently authenticated.

The central conclusion is not that wrongdoing has been proven. It is that material questions about legal responsibility, data-processing providers and software provenance remain unanswered by the public records examined.

## 2. Scope and limitations

The research examines public legal pages, historical archive captures, RDAP records, DNS observations, public platform metadata, publicly served frontend resources and download-page references.

The investigation did not access private company records, private developer dashboards or internal service systems. It did not conduct a backend privacy audit, legal compliance assessment or authenticated forensic examination of a Windows installer.

This research snapshot is limited to material collected or reviewed by 16 December 2026.

## 3. Current operator disclosure

The current MeowNet-related legal documentation describes the service as a community-run online game service operated by the “meow.net team”.

The reviewed text does not identify:
- A registered legal entity.
- A company registration number.
- A registered office or business address.
- An incorporation jurisdiction.
- A named legal representative.

This is a finding about the documents reviewed, not proof that no legal entity exists.

Relevant analysis:
- `evidence/cookedasset/analysis/corporate_identity/current_legal_identity_review_20261216.md`
- `evidence/cookedasset/analysis/operator_investigation/public_disclosures_20261216.md`

## 4. Cookedasset and Meowii: what the record shows

The historical Cookedasset legal material reviewed is dated 26 May 2026 and describes Meta Quest applications. The captured material does not explicitly identify MeowNet as an application covered by that policy.

The current MeowNet-related legal pages reviewed were updated on 11 December 2026 and use the “meow.net team” description.

Public platform metadata provides additional context. Captured Meta Store structured metadata identifies MeowNet with creator `cookedasset` and publisher `meowii`. A third-party AltLabVR listing also associates MeowNet with publisher `meowii` and a Cookedasset legal website reference.

These records establish public naming and metadata associations. They do not establish that Cookedasset and meowii are the same legal entity, that one succeeded the other, or that either name identifies the current data controller.

The legal relationship remains unresolved.

Relevant analysis:
- `evidence/cookedasset/analysis/legal_site_comparison/findings.md`
- `evidence/cookedasset/analysis/corporate_identity/meta_store_privacy_comparison_20261216.md`
- `evidence/cookedasset/analysis/store_metadata_findings.md`
- `evidence/cookedasset/analysis/association_timeline/initial_findings_20261216.md`

## 5. Privacy and data-processing disclosures

The May 2026 Cookedasset policy reviewed describes Meta User ID, Meta username, gameplay data and diagnostic logs among its collection categories.

The December 2026 MeowNet-related policy describes a broader set of information, including account and profile information, user-created content, messages, reports and appeals, platform identifiers, IP and device information, activity and safety records.

The December policy also describes:
- AI-assisted filtering of text chat and private messages.
- An external AI provider.
- VPN-detection processing involving login IP information.
- Retention periods for certain account, safety and login information.

The reviewed policy text does not identify the external AI provider or VPN-detection provider.

These disclosures matter because users should be able to understand what information a service says it handles, why it handles it and which external parties may be involved.

However, a policy is not an independent audit of backend behaviour. This investigation has not verified actual data flows, provider contracts, server-side implementation or retention configuration.

No conclusion of unlawful processing or legal non-compliance is made.

Relevant analysis:
- `evidence/cookedasset/analysis/legal_site_comparison/findings.md`
- `evidence/cookedasset/analysis/operator_investigation/public_disclosures_20261216.md`
- `evidence/cookedasset/analysis/corporate_identity/current_legal_identity_review_20261216.md`

## 6. Domain and historical records

RDAP records examined show:
- `cookedasset.com` registration on 15 April 2025.
- `meowii.app` registration on 13 June 2026.

These dates establish registration records, not service launch dates, brand ownership or the legal relationship between the names.

Wayback material provides historical captures of relevant pages. An earliest returned capture is not proof of when a service first existed.

An archived download page dated 1 November 2026 presented a Windows MeowNet launcher page, version 1.6.3 and a download reference on `cdn.meowii.app`.

This establishes what the archived page presented. It does not authenticate the executable or establish who wrote, signed, published or distributed it.

Relevant analysis:
- `evidence/cookedasset/analysis/association_timeline/initial_findings_20261216.md`
- `evidence/cookedasset/analysis/association_timeline/meowii_app_rdap_20261216.md`
- `evidence/cookedasset/analysis/association_timeline/archived_download_page_20261101.md`

## 7. Software provenance

The public material reviewed does not independently verify the identity of the Windows client developer, signer and distributor.

The current terms state that client software used to connect is made by others. That statement does not identify those developers.

The current download page could not be inspected normally during the 16 December research capture because a challenge response was returned. This is an access limitation, not proof that a download is absent.

Third-party launcher reports and network observations may provide research leads, but they are not substitutes for an authenticated binary, verified publisher identity and reproducible technical analysis.

No malware determination is made.

Relevant analysis:
- `evidence/cookedasset/analysis/download_investigation/first_party_provenance_review_20261216.md`
- `evidence/cookedasset/analysis/download_investigation/third_party_launcher_report_20261216.md`
- `evidence/cookedasset/analysis/download_investigation/launcher_network_comparison_20261216.md`

## 8. CDN and frontend observations

The reviewed frontend code contains compatibility logic that accepts older Cookedasset CDN paths and reconstructs URLs using a Meowii CDN host.

This is a technical observation about the code examined. It may be relevant to historical compatibility and asset references.

It does not establish common ownership, corporate succession, shared control of user data or actual use of every legacy URL.

DNS observations are time-specific and cannot establish historical ownership or service responsibility.

Relevant analysis:
- `evidence/cookedasset/analysis/cdn_compatibility/findings.md`
- `evidence/cookedasset/analysis/cdn_compatibility/live_comparison.md`
- `evidence/cookedasset/analysis/cdn_compatibility/avatar_usage.md`

## 9. Corporate identity searches

The repository records Companies House searches for names associated with the investigation.

The documented searches did not locate a matching record under the searched terms. This is not proof that no relevant legal entity exists. An entity may use another name or be registered in another jurisdiction.

The legal identity and data-controller questions remain open.

Relevant analysis:

`evidence/cookedasset/analysis/corporate_identity/companies_house_search_20261216.md`

## 10. Integrity verification

On 16 December 2026, ten active SHA-256 manifests were checked.

Nine manifests passed. One manifest contained two mismatched entries:
- `legal_meowii_privacy.txt`
- `legal_meowii_privacy_html.txt`

Both mismatches were reproduced from the initial committed Git versions. The discrepancy therefore predates the later verification session and is present in the initial repository commit.

The original manifest has been preserved. Its hashes have not been silently replaced.

A successful checksum verifies bytes against a recorded digest. It does not prove source authenticity or factual accuracy.

Full details: `INTEGRITY_REPORT.md`

## 11. Questions that remain unanswered

1. What legal person or entity is responsible for operating the current service?
2. What is the legal relationship, if any, between Cookedasset and the current meow.net team?
3. Which entity is the data controller for each relevant service and platform?
4. Which external providers process moderation and VPN-detection information?
5. When did the current privacy and processing arrangements take effect?
6. Who develops, signs and distributes the Windows client?
7. What documentation can authenticate the provenance of the PC software?
8. Which historical Cookedasset assets remain in active use?
9. Which disclosures apply to each client, platform and service?

These are questions for clarification, not findings of wrongdoing.

## 12. What this report does not claim

This report does not claim:
- That Cookedasset and meowii are the same legal entity.
- That either name owns or controls the other.
- That a particular person or company is operating the service without adequate evidence.
- That actual backend processing contradicts published policies.
- That any identified privacy practice is unlawful.
- That the Windows launcher is malware or safe.
- That an inaccessible page proves a service or download does not exist.
- That a technical association proves ownership or corporate succession.
- That unanswered questions prove misconduct.

## 13. Right of reply and corrections

Relevant parties are invited to provide primary documentation or clarification concerning legal identity, operational responsibility, historical naming, software provenance and external data-processing providers.

Substantive responses and corrections should be dated and recorded transparently. New evidence may change the findings.

The project will not silently remove historical material or present an unresolved question as a proven conclusion.

## 14. Final position

Players are entitled to ask who is responsible for the services they use, what happens to their information and who creates the software they are asked to install.

Those questions are not unreasonable. They are part of informed trust.

The public record examined here leaves important questions unanswered. That deserves clear explanation and meaningful responses.

**Fuck the idea that player trust means players should stop asking questions.**

But criticism must remain tied to evidence. This report records what the available material supports, what it does not support and what still needs an answer.

**Elarumi Research**
*Beyond the Game. Beyond expectations.*

**Research snapshot: 16 December 2026**
