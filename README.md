# MEOWNET INVESTIGATION
## An independent investigation into MeowNet, Cookedasset and Meowii

**Research project:** Elarumi Research
**Research snapshot:** 16 December 2026
**Repository:** https://github.com/ItsElarumi/meownet-investigation

---

## RESEARCH DOCUMENTS

- [Investigation report](INVESTIGATION_REPORT.md) — public-record findings, limitations and unanswered questions.
- [Windows client host investigation](HOST_INVESTIGATION_REPORT.md) — supplemental examination of the 16–17 December 2026 Windows installation, Defender events, launcher activity, loaded modules and network capture.
- [Claims and evidence matrix](CLAIMS_AND_EVIDENCE.md) — proposition-by-proposition support and confidence.
- [Investigation methodology](METHODOLOGY.md) — collection, evidence classification and research standards.
- [Evidence integrity report](INTEGRITY_REPORT.md) — SHA-256 verification results and documented discrepancies.
- [Detailed evidence index](EVIDENCE_INDEX.md) — repository evidence map and unresolved research questions.

---

## 🎬 RELATED DOCUMENTARY

A related documentary concerning MeowNet and the subject of this investigation.

[▶ Watch the documentary on YouTube](https://youtu.be/KPRIL9PNbuw)

**Attribution:** This video is independently published. Elarumi Research does not claim ownership, authorship or production of the documentary.

---

> **Fuck the idea that players should simply accept whatever they are given.**
>
> Players trust software developers with their devices, accounts, personal information and time. That trust is not a blank cheque. It does not remove the right to ask questions, demand transparency or expect accountability.

---

# 01 — THE MESSAGE

## TRUST IS NOT A BLANK CHEQUE.

MeowNet is software that people choose to run. That decision involves trust.

Players should not have to accept unanswered questions about the software they install, the services they connect to, the information they provide or the organisations and individuals responsible for operating those services.

The people behind software have responsibilities. They should be able to explain what they operate, how their services relate to one another, what information they collect, how that information is handled and where users can find reliable information about the software they are being asked to trust.

**Fuck complacency. Players deserve answers.**

This investigation examines publicly accessible records, archived pages, legal documents, software-related material, domain registration information and third-party listings concerning MeowNet, Cookedasset and Meowii.

It is not an attempt to manufacture a scandal. It is an attempt to establish what can be demonstrated, identify what remains unclear and make those questions difficult to ignore.

The central principle is straightforward:

**You do not get to ask people to trust your software while treating reasonable questions about that software as an inconvenience.**

# 02 — WHAT THIS INVESTIGATION EXAMINES

This project examines the publicly observable relationship and history surrounding three names:

- **MeowNet** — the software and service at the centre of this investigation.
- **Cookedasset** — a name appearing in historical web material, domain records and third-party software listings.
- **Meowii** — a name appearing in current service material, legal documentation, download references and software-related web infrastructure.

The investigation considers:

- Publicly available legal and privacy documentation.
- Historical versions of relevant websites.
- Domain registration records.
- Archived download pages.
- Public software listings and store metadata.
- Publicly accessible frontend resources.
- References to legacy and current content-delivery infrastructure.
- Publicly disclosed information about the service operator.
- The clarity of information presented to users.

The appearance of these names in related material is a reason to investigate their relationship. It is not, by itself, proof that they are the same legal entity, have the same owners or have undergone a particular corporate transition.

# 03 — WHY THIS MATTERS

Software is not just a collection of files.

A player may install a client, sign into an account, connect third-party services, use online features and provide information that makes the service work.

That creates responsibilities.

Users should be able to understand:

1. Who operates the service.
2. Who is responsible for the software.
3. What information is collected.
4. Why that information is collected.
5. Which third parties may receive or process it.
6. How long information is retained.
7. How users can request access to or deletion of their information.
8. Where to report security, privacy or safety concerns.
9. Whether a download genuinely comes from the expected publisher.
10. Where to find accurate, current documentation.

These are not unreasonable demands. They are basic expectations for responsible software operation.

A privacy policy existing somewhere on the internet is not automatically enough. Users need documentation that is understandable, accessible, current and clearly connected to the service they are using.

# 04 — THE DOCUMENTED FINDINGS

The following findings summarise areas examined in the research material included in this repository.

They should be read alongside the underlying captures, extraction records and analysis documents.

## 4.1 — Historical Cookedasset material

Historical legal documentation associated with Cookedasset was located.

The material reviewed includes documentation dated 26 May 2026 and an archived capture dated 3 June 2026.

The historical policy describes an application or game-related service and identifies categories of information that may include account identifiers, usernames, gameplay information and diagnostic information.

The historical documents reviewed did not explicitly establish a connection to MeowNet.

**Why this matters:** historical documentation can help establish what information was publicly disclosed at a particular point in time. It cannot, without additional evidence, establish who controlled every associated service or how every system operated.

Supporting research:
- `evidence/cookedasset/analysis/historical_policy_findings.md`
- `evidence/cookedasset/analysis/legal_site_comparison/findings.md`

## 4.2 — Meowii legal documentation

Current Meowii documentation reviewed during this investigation identifies the service as being operated by the "meow.net team".

The documentation describes the service as community-run and states that it is not affiliated with Rec Room or Meta.

The privacy material describes categories of information that may include account and profile information, content, platform identifiers, IP and device information, activity information and safety-related data.

The documentation also refers to third-party services and moderation or filtering processes.

These statements are disclosures made in the published documentation. They are not independent verification of every backend process, data flow or third-party arrangement.

**The important question is whether users can clearly understand who is responsible and what happens to their information.**

Supporting research:
- `evidence/cookedasset/analysis/operator_investigation/public_disclosures_20261216.md`
- `evidence/cookedasset/analysis/corporate_identity/current_legal_identity_review_20261216.md`
- `evidence/cookedasset/analysis/legal_site_comparison/findings.md`

## 4.3 — The legal identity question

The legal documentation reviewed did not clearly identify a formal legal entity through details such as a registered company name, company number, registered address or clearly stated jurisdiction of incorporation.

Public Companies House searches were also conducted for several relevant names.

Those searches did not locate a matching company under the searched names.

This does **not** prove that no legal entity exists. A service may operate under a different legal name, through an individual, through an organisation registered elsewhere or under another arrangement.

However, it leaves a legitimate transparency question:

**Who is legally responsible for the service, and where can users verify that information?**

Supporting research:
- `evidence/cookedasset/analysis/corporate_identity/companies_house_search_20261216.md`
- `evidence/cookedasset/analysis/corporate_identity/current_legal_identity_review_20261216.md`

## 4.4 — Domain registration history

RDAP records were collected for relevant domains.

The collected record for `cookedasset.com` reports a registration date of 15 April 2025.

The collected record for `meowii.app` reports a registration date of 13 June 2026.

The records also contain registrar, expiry and nameserver information.

These records establish information about domain registrations. They do not independently establish the identity of the people operating a service, ownership of a brand, the date a product first launched or the existence of a corporate relationship.

**A domain registration is a lead, not a complete ownership history.**

Supporting research:
- `evidence/cookedasset/analysis/association_timeline/meowii_app_rdap_20261216.md`
- `evidence/cookedasset/analysis/association_timeline/initial_findings_20261216.md`

## 4.5 — Historical download references

An archived Meowii download page dated 1 November 2026 was examined.

The archived page presents a Windows MeowNet launcher identified as version 1.6.3 and includes a download reference using the `cdn.meowii.app` domain.

This establishes that the archived page presented that download reference.

It does not establish the identity of the original software author, the authenticity of every distributed installer, the current safety of the download or the identity of the person who signed a particular executable.

The current download page could not be independently reviewed during the relevant capture because the request encountered an access challenge.

An inaccessible page is not proof that a service or download no longer exists.

Supporting research:
- `evidence/cookedasset/analysis/association_timeline/archived_download_page_20261101.md`
- `evidence/cookedasset/analysis/download_investigation/first_party_provenance_review_20261216.md`
- `evidence/cookedasset/analysis/download_investigation/research_notes.md`

## 4.6 — Software infrastructure and CDN references

Publicly accessible frontend resources were examined for references to older and newer content-delivery infrastructure.

The reviewed material contains compatibility logic that recognises older `cdn.cookedasset.com` paths and reconstructs corresponding references using `cdn.meowii.app`.

This is a technical observation about the examined frontend code.

It may be relevant to understanding infrastructure history and compatibility decisions. It does not independently prove common ownership, a transfer of legal responsibility or the identity of the people controlling either domain.

Supporting research:
- `evidence/cookedasset/analysis/cdn_compatibility/findings.md`
- `evidence/cookedasset/analysis/cdn_compatibility/live_comparison.md`
- `evidence/cookedasset/analysis/cdn_compatibility/avatar_usage.md`

## 4.7 — Public software-store metadata

Public store and third-party catalogue material was examined for references to MeowNet, Cookedasset and Meowii.

The collected material contains different publisher, creator and URL labels across the examined listings.

For example, the examined Meta store metadata associates the MeowNet listing with the creator label `cookedasset`, the URL `meowii.app` and the publisher label `meowii`.

These fields are useful evidence of how the listing was represented when captured.

They do not, on their own, establish legal ownership, corporate succession or the identity of the individuals behind the labels.

Supporting research:
- `evidence/cookedasset/analysis/store_metadata_findings.md`
- `evidence/cookedasset/analysis/corporate_identity/meta_store_privacy_comparison_20261216.md`

# 05 — THE QUESTIONS THAT STILL NEED ANSWERS

The research raises questions that deserve clear, documented answers.

## Identity and responsibility

- What individual or legal entity is responsible for operating MeowNet?
- What is the relationship between MeowNet, Cookedasset and Meowii?
- Who is responsible for maintaining the service's legal documentation?
- Who handles privacy requests, security reports and user complaints?
- Where can users independently verify the operator's identity?

## Software distribution

- Who develops and maintains the MeowNet client?
- Who builds and distributes official releases?
- How can users verify that an installer is authentic?
- Are releases accompanied by reliable version and integrity information?
- Where can users find a clear record of official download locations?

## Privacy and data handling

- What information is collected in practice?
- Which information is essential for the service to function?
- Which third parties process user information?
- What safeguards apply to information shared with third parties?
- How long is information retained?
- How can users exercise their privacy rights?

## Historical changes

- What explains the appearance of Cookedasset and Meowii across historical and current material?
- When did the relevant infrastructure and documentation change?
- Were users clearly informed of material changes?
- Which organisation or individual was responsible at each stage?

These are questions, not findings of wrongdoing. Their purpose is to identify the information necessary for users to make informed decisions.

# 06 — PLAYER TRUST AND ACCOUNTABILITY

A player should not need to become an investigator just to understand the software they are using.

A responsible operator should make essential information easy to find.

That includes clear ownership and contact information, accurate privacy documentation, trustworthy downloads, understandable update information and a meaningful way to report problems.

Players are not disposable.

Their accounts are not just entries in a database. Their information is not something to treat casually. Their trust is not a resource that a developer is automatically entitled to.

If people are expected to install and use software, reasonable questions about that software should be taken seriously.

**Trust is earned through conduct, transparency and accountability. It is never owed.**

# 07 — PRIVACY IS NOT JUST A POLICY PAGE

A published privacy policy is important, but it is not the same thing as independent verification of actual data processing.

There is a difference between:

- What a policy says may be collected.
- What a service is technically capable of collecting.
- What the service actually collects.
- What is transmitted to third parties.
- What is retained.
- What is deleted.
- What can be independently verified.

This investigation records published disclosures and publicly observable material. It does not claim to have independently audited MeowNet's private backend systems.

Users deserve clarity about the difference.

# 08 — SOFTWARE PROVENANCE AND DOWNLOAD TRANSPARENCY

When a user downloads software, they should have a reasonable way to establish where it came from.

A download page alone does not establish the provenance of an executable.

Useful transparency measures include:

- A clearly identified publisher.
- A consistent official download location.
- Version numbers and release dates.
- Cryptographic hashes published through a trustworthy channel.
- Authentic code-signing information where applicable.
- A record of significant changes.
- A clear way to report suspicious or incorrectly distributed files.

This investigation does not label MeowNet malware or claim that a particular installer is malicious.

Such a conclusion would require evidence sufficient to support it.

The point is that software distribution should be verifiable rather than based entirely on blind trust.

# 09 — WHAT THIS INVESTIGATION DOES NOT CLAIM

Accuracy matters more than outrage.

This repository does not currently establish that:

- MeowNet deliberately exploits its players.
- MeowNet contains malware.
- The operators intentionally deceive users.
- Cookedasset and Meowii are necessarily the same legal entity.
- A particular individual owns or controls every associated service.
- Every policy disclosure accurately describes actual backend processing.
- Every installer distributed under a related name is authentic or safe.
- A lack of a matching Companies House result proves that no legal entity exists.

Those claims require evidence.

The absence of proof for a particular allegation does not make transparency questions disappear. Equally, unanswered questions must not be presented as proof of wrongdoing.

**The standard is evidence, not speculation.**

# 10 — METHODOLOGY

This project uses publicly accessible material and preserves collected research records for review.

Research methods include:

- Public website examination.
- Archived website and page comparisons.
- RDAP domain registration lookups.
- Public DNS observations.
- Public software-store metadata examination.
- Publicly accessible frontend resource analysis.
- Examination of published legal and privacy documentation.
- Comparison of historical and current references.
- Hashing of collected evidence.
- Recording of limitations and unresolved questions.

Where possible, the repository distinguishes between raw captures, extracted material, analysis and conclusions.

The date of a capture is not automatically the date a document was originally published.

A technical reference does not automatically establish who controls the system containing it.

A policy statement does not automatically establish what a backend system does.

A missing search result does not automatically establish that something does not exist.

These distinctions are essential to the reliability of this investigation.

# 11 — EVIDENCE PRESERVATION

Collected material is organised under the `evidence/` directory.

The repository includes raw captures, research notes, extracted material, analysis documents and checksum records.

The purpose of retaining these materials is to make the reasoning reviewable and to reduce reliance on unsupported summaries.

Where a conclusion is challenged, readers should be able to examine the relevant underlying material and assess whether the conclusion follows from it.

Evidence should not be silently altered to make a narrative more convenient.

Corrections should be documented. New captures should be dated. Historical records should remain distinguishable from current observations.

# 12 — RIGHT OF REPLY

The people or organisations associated with MeowNet, Cookedasset or Meowii are welcome to provide:

- Clarification of the relationship between the names and services.
- Verifiable information about the responsible operator.
- Corrections to factual errors.
- Current legal and privacy documentation.
- Clarification of historical download and infrastructure references.
- Evidence that resolves outstanding questions.

Substantive responses should be assessed against the available evidence.

A response will not be rejected merely because it disagrees with this investigation. Equally, an unsupported denial will not automatically resolve a documented question.

The objective is an accurate public record.

# 13 — CORRECTIONS AND UPDATES

This is an evolving research project.

If new evidence changes a finding, the relevant analysis should be updated.

If a factual error is identified, it should be corrected.

If an organisation provides verifiable information that resolves an outstanding question, that information should be reflected in the research.

The project should not preserve an inaccurate conclusion merely because it appeared in an earlier version.

Readers are encouraged to identify specific errors and provide supporting material.

# 14 — REPOSITORY STRUCTURE

The repository is organised to separate research analysis from collected source material.

Important areas include:

- `evidence/cookedasset/raw/` — collected source captures and related records.
- `evidence/cookedasset/analysis/` — analysis, comparisons and research findings.
- `evidence/dns/` — DNS-related research output.
- `scripts/` — research capture scripts.
- `evidence/cookedasset/analysis/evidence_index_20261216.md` — evidence index.
- `evidence/cookedasset/analysis/SHA256SUMS_20261216.txt` — checksum manifest.

Consult the evidence index for a more detailed guide to the collected material.

# 15 — HOW TO READ THE FINDINGS

Findings should be interpreted according to the strength and limits of their underlying sources.

A useful distinction is:

**Documented:** directly visible in a captured document, record or technical resource.

**Corroborated:** supported by more than one relevant source.

**Inferred:** a reasonable interpretation of multiple observations, but not directly established.

**Unresolved:** a question for which the available evidence is insufficient.

**Not located:** a record was not found through the searches performed. This does not prove that the record does not exist.

Readers should consult the referenced analysis documents before treating an interpretation as a definitive conclusion.

# 16 — THE PUBLIC-INTEREST POSITION

This investigation is about the right of users to understand the software and services they rely on.

It is reasonable to expect developers and operators to explain their responsibilities.

It is reasonable to expect privacy documentation to be understandable.

It is reasonable to expect software downloads to have verifiable provenance.

It is reasonable to ask why historical and current service names appear across related infrastructure.

And it is reasonable to expect questions about these matters to receive serious answers.

None of this requires assuming guilt.

It requires taking users seriously.

# 17 — FINAL STATEMENT

Fuck the idea that players should stay quiet because they enjoy a game.

Fuck the idea that trust means users should stop asking questions.

Fuck the idea that transparency is optional simply because a service is community-run or because people are willing to install its software.

If a developer asks people to trust a client, an account system or an online service, that developer should be prepared to explain the responsibilities that come with operating it.

Players deserve to know who is responsible.

Players deserve understandable information about their data.

Players deserve trustworthy software distribution.

Players deserve answers when the public record is unclear.

**You do not get to treat player trust as an unlimited resource.**

This investigation will follow the evidence, document what can be established, identify what remains unanswered and correct its conclusions when better information becomes available.

No fabricated claims. No invented evidence. No pretending uncertainty is proof.

Just the records, the questions and the accountability users deserve.

---

**Elarumi Research**
*Beyond the Game. Beyond expectations.*

**Research snapshot: 16 December 2026**
