# INVESTIGATION METHODOLOGY

**Project:** Elarumi Research
**Subject:** MeowNet, Cookedasset and Meowii
**Snapshot:** 16 December 2026

## 1. Purpose and principles

This document explains how the investigation collects, preserves, evaluates and presents information.

The governing principle is:

**The strength of a conclusion must not exceed the strength of its evidence.**

This is independent research, not a legal determination, security certification, forensic examination of private systems or audit of backend processing.

## 2. Scope

The research concerns:

- Public descriptions of MeowNet and related names.
- Cookedasset and Meowii legal and privacy documentation.
- Public platform-store metadata.
- Domain registration and DNS observations.
- Historical web captures.
- Publicly accessible download-page references.
- Public frontend resources relevant to service and CDN compatibility.
- Public statements about data collection, moderation and external processing.
- Available software-distribution and provenance information.

The investigation does not claim access to private company records, developer dashboards, internal servers, private accounts or confidential contracts.

## 3. Source categories

### 3.1 First-party material

Examples include current legal pages, official store listings, public download pages, publicly served frontend resources and registry records.

First-party material is generally strongest for what that source publicly states. It is not automatic proof that every statement is accurate or that technical practice matches policy.

### 3.2 Historical archives

Archived pages can establish what a captured page displayed at a particular time.

Do not conflate:
- The date a document says it was updated.
- The date an archive captured it.
- The date a researcher retrieved it.
- The date a service or domain first existed.

An earliest returned archive capture is not proof that a service began on that date.

### 3.3 Third-party catalogues and reports

Third-party sources can provide useful corroboration and research leads.

Their claims must be attributed to them. A catalogue listing does not automatically establish ownership, legal identity or official endorsement.

### 3.4 Technical observations

DNS responses, HTTP headers, page responses and frontend code can establish specific observations at the time and location of collection.

They should not be stretched into claims about ownership, intent, legal responsibility or historical behaviour without additional evidence.

## 4. Collection procedure

Where practical, collection records should preserve:

1. Source URL or query.
2. Collection date and time.
3. Response or capture result.
4. Relevant headers and metadata.
5. Original response body or archived file.
6. Derived text or analysis.
7. A checksum manifest.
8. Notes describing limitations or failed requests.

A failed request should be recorded as a failed or restricted observation, not converted into a claim that the resource does not exist.

## 5. Raw material and derived analysis

Raw captures should be kept separate from interpretation wherever practical.

For example:
- HTML response bodies are source material.
- Extracted page text is a derived representation.
- A research note summarising a policy is analysis.
- A conclusion comparing two policies is interpretation.

Derived text may omit formatting, scripts, metadata or context. When a conclusion depends on exact wording, consult the original capture.

Do not silently overwrite an original capture to make it agree with a later interpretation.

## 6. Evidence classification

- **Documented:** The identified source directly records the narrow fact stated.
- **Corroborated:** More than one relevant source supports the proposition, with independence and limitations considered.
- **Inferred:** A reasoned interpretation based on available observations, explicitly labelled as interpretation.
- **Unresolved:** The evidence does not establish the answer.
- **Not located:** A described search did not locate a particular record. This does not prove that the record does not exist.

A classification must describe the proposition precisely.

## 7. Confidence

- **High:** Directly supported by an identified source for the narrow claim.
- **Moderate:** Supported by relevant material with meaningful source or context limitations.
- **Limited:** Indirect or incomplete support.
- **Unresolved:** Insufficient evidence to establish the proposition.

Confidence is not a legal finding or a measure of wrongdoing.

## 8. Legal and corporate identity

These are distinct questions:

- What name appears in a policy?
- What name appears in store metadata?
- Who operates a service?
- Who is the legal contracting party?
- Who is the data controller?
- Who owns a brand or domain?
- Who develops or distributes a client?

Evidence for one does not automatically answer the others.

A missing company number or address in a policy is a limitation in that document. It is not proof that no legal entity exists.

A Companies House search only addresses the search performed and records available through that service. It cannot exclude entities registered under other names or in other jurisdictions.

## 9. Privacy and data-processing claims

Privacy policies are treated as published disclosures.

The investigation distinguishes:
- Data categories described in a policy.
- Purposes described in a policy.
- Retention periods described in a policy.
- Named or unnamed external providers.
- Independently observed technical processing.
- Actual backend behaviour, which has not been independently audited.

A policy disclosure is not proof of backend implementation. Lack of independent verification is not proof that a disclosure is false.

No legal conclusion about compliance is made.

## 10. Software provenance and safety

A download-page reference establishes what the page presented, not the provenance or safety of the referenced executable.

These are separate questions:
- Who wrote the software?
- Who compiled it?
- Who signed it?
- Who published it?
- Who distributes it?
- Whether a binary matches a claimed release.
- Whether its behaviour matches public documentation.

A third-party report or network observation does not independently answer all of these questions.

This project does not make a malware determination based solely on antivirus results, network observations or an unauthenticated report.

## 11. Technical associations

Shared names, domains, CDN references, frontend compatibility code, hosting providers and platform metadata can suggest research questions.

They do not independently prove common ownership, corporate succession, shared control of user data, data-controller identity or responsibility for a particular software binary.

## 12. Integrity and checksums

SHA-256 manifests are used to detect differences between recorded digests and current file bytes.

A successful check establishes a match against the recorded digest. It does not establish that the original file was authentic or that the digest was generated correctly.

A failed check must be reported. Do not silently regenerate a manifest and present the new result as if no discrepancy occurred.

See `INTEGRITY_REPORT.md` for the 16 December 2026 verification results.

## 13. Attribution and quotation

Claims should be attributed to the source that made them.

Third-party statements should not be rewritten as independently established facts. Extracted text should not be presented as a verbatim quotation unless checked against the source material.

Dates, titles, URLs and source identities should be retained where available.

## 14. Right of reply and corrections

Relevant parties should have a reasonable opportunity to provide:
- Clarification of legal identity and operational responsibility.
- Primary documentation of the relationship between the names examined.
- Explanations of historical website or infrastructure references.
- Software authorship, publisher and signing information.
- Clarification of external data-processing providers.
- Corrections to factual errors in this research.

Substantive responses should be recorded fairly, with their date and source. Corrections should identify what changed and why.

## 15. Ethical limits

The investigation is based on public-interest questions about transparency, software provenance and user trust.

It does not justify harassment, threats, doxxing, attempts to access private systems or publication of personal information unrelated to the public-interest questions.

## 16. Final standard

The investigation may be critical. It may ask difficult questions. It may state plainly when public documentation leaves important matters unanswered.

But it must not turn uncertainty into accusation.

**Evidence first. Conclusions second. Corrections whenever necessary.**
