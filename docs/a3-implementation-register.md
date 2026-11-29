## A3.4 Engineering Verification closure addendum — 2026-11-26

This addendum supersedes the older exact-head CI snapshot below for the A3.4 engineering-verification work item. It does not rewrite the historical entries or close the overall A3 register.

- **A3.4 status:** VERIFIED-CLOSED — engineering-verification scope only.
- **Approved scope:** stronger regression tests, reproducible dependency resolution, broader linting, and exact-head CI evidence.
- **Verified application/code head:** `6221e790f2faf4fcd61b1950d8950c4a26002716`.
- **GitHub Actions run #1129:** SUCCESS — https://github.com/akefadaka-git/south-omo-market/actions/runs/45830363627.
- **Exact-head backend:** lock check/install PASS; Ruff PASS; 98 backend tests passed; PostgreSQL integration 2 passed; S3 integration 3 passed.
- **Admin:** locked `npm ci`, dependency audit, build PASS; 2 test files / 4 tests passed.
- **Mobile:** enforced Flutter lock, analysis PASS; 44 tests passed.
- **Android staging:** HTTPS staging readiness and database readiness PASS; universal debug APK built and uploaded. Artifact ID `15122113305`; ZIP SHA-256 `127e51da0c56e3728c79a037cd33c25d96c477922dad0dfc2717790cc18ff57d`; APK SHA-256 `e8dfb9ded45c1da3c944af0387ca8153fa94a6522ba3c59b66ad9ac6c4cde690`.
- **Production release:** SKIPPED by configuration gate. Physical-device acceptance NOT RUN.
- Detailed evidence: [A3.4 implementation record](product/SOM-P3-A3.4-IMPLEMENTATION-001.md) and [A3.4 verification closure](product/SOM-P3-A3.4-VERIFICATION-CLOSURE-001.md).
- **A3 overall:** IN PROGRESS / OPEN. **A4:** NOT STARTED. **A5:** NOT AUTHORIZED / NOT STARTED. No merge, main modification, shared database migration, deployment, production release, or commercial activation.

# A3 implementation register — South Omo Market

## Latest exact-head automated verification

- Latest implementation head verified: `43dce667f1d7d5ea3072a37c0f504c894d4a803c`.
- GitHub Actions run #882: PASS — https://github.com/akefadaka-git/south-omo-market/actions/runs/45396551521.
- Backend Ruff: PASS; backend pytest: 45 passed; PostgreSQL migration/audit/employment-lifecycle integration: 2 passed; S3-compatible storage integration: 3 passed.
- Admin: dependency audit reported 0 vulnerabilities; production build PASS; Vitest: 2 test files and 3 tests passed.
- Mobile: Flutter analysis PASS; Flutter tests: 34 passed.
- Android staging job: PASS; HTTPS configuration and staging `/ready` check passed; three debug APK ABIs were built and uploaded as artifact `14922515348` (14-day retention).
- Android production-release APK: SKIPPED by its configured release gate; physical-device acceptance remains NOT RUN.
- Run #882 is exact-head evidence for SHA `43dce667f1d7d5ea3072a37c0f504c894d4a803c`. Any subsequent commit requires its own exact-head workflow verification.
- The CI workflow is push-triggered for `main` and `feat/**`, and pull-request-triggered for opened/reopened/ready-for-review events; `.github/workflows/ci.yml` does not declare `workflow_dispatch`. Exact-head push runs #871, #873–#878 and #882 used the no-cost automatic route; intermediate runs #872 and #879–#881 exposed regressions or were cancelled and are not counted as passes.
- Overall A4 remains PARTIAL / NOT VERIFIED: CI staging readiness and APK build pass, but physical-device/accessibility, field validation and independent security/legal/operational acceptance remain open.

**Branch:** `feat/a3-platform-foundation`  
**Baseline:** frozen A2 `main` at `1e0dc04d66b0b80b29ce81b28084c1d8211ce708`  
**Purpose:** evidence-based implementation register. This file is not an A3 closure certificate.

## Implemented on the feature branch

| Capability | Evidence / scope | State |
|---|---|---|
| Amharic-first Flutter application shell | `mobile/lib/app/market_app.dart`, shared design system, locale-aware strings | IMPLEMENTED |
| English secondary locale | Explicit in-app selection and widget coverage | IMPLEMENTED |
| Public marketplace discovery | Published listings, category/location filters, listing details | IMPLEMENTED |
| Public discovery search | API searches title, description and location; bounded query length | IMPLEMENTED |
| Discovery sorting | Stable newest, price ascending and price descending ordering | IMPLEMENTED |
| Discovery pagination | Mobile limit/offset; duplicate-safe page append with independent fetched-row offset; empty-page termination; retry and filter-reset boundary regressions | IMPLEMENTED; widget tests passed at run #797 |
| Seller identity and listing lifecycle | Registration/login, seller profile, draft, submit-for-review, moderation | IMPLEMENTED |
| Seller inquiry workflow | Buyer inquiry and seller inbox/status handling | IMPLEMENTED |
| Offline seller drafts | SQLite local drafts and retryable synchronization | IMPLEMENTED |
| Listing media | Validated image decode/re-encode, ownership checks, idempotent client image IDs, provider-neutral storage adapter; no-cost Ethiopia-hosted object storage and recoverable backups remain unavailable under current constraints | IMPLEMENTED; production persistence BLOCKED |
| Moderation and audit | Admin-only listing decisions and append-only audit event protection | IMPLEMENTED |
| Reports and complaints | Authenticated listing/seller reports, bounded evidence summaries/references, reporter status view, admin pending/in-review queue, investigation/resolve/dismiss decisions, listing removal, reversible listing removal/restoration, seller account suspension/reinstatement, permanent pre-suspension token revocation, public hiding of suspended sellers' listings/media and append-only audit events; API, mobile and admin UI slices added | IMPLEMENTED; backend and mobile regression suites pass at exact head `53607b25c695b7e4bc27f9a4a028ee012e53fbed` (run #797) |
| Legacy employment-category submission guard | Revalidates category at listing submission and blocks legacy `work-opportunities` drafts before status change | VERIFIED; exact-head CI #871 and #875 PASS |
| Owner-governed employment provider and advertising workflow | Authenticated provider requests remain pending; Owner queue lists pending requests; Owner can reject with a reason or verify and activate membership; Owner creates advertisements; provider accepts terms and submits payment evidence; Owner verifies and publishes; PostgreSQL lifecycle test covers underpayment denial, publication and rejection | VERIFIED; exact-head CI #877 PASS |
| Private job-seeker and candidate-consent workflow | Private profile creation; published-opportunity application; provider-specific consent across multiple purposes; provider view omits contact preferences/phone; agent referrals require active consent and remain human-review; withdrawal removes provider access | VERIFIED; PostgreSQL integration and exact-head CI #882 PASS |
| Backend health/readiness | Liveness and database readiness endpoints | IMPLEMENTED |
| CI trigger policy | `.github/workflows/ci.yml` runs on push to `main`/`feat/**` and selected pull-request events; no `workflow_dispatch` is declared in this workflow | VERIFIED; exact-head push runs #871, #873, #874 and #875 passed |
| Search/sort regression coverage | Synthetic API test for description search, price ordering and invalid sort rejection | VERIFIED; backend/mobile tests passed at run #797 |
| Category hierarchy data model | Self-referencing category parent, original seed plus additive migration `0007_catalogue_expansion` with 24 additional leaves across all seven top-level groups; root/child API and leaf-category enforcement | VERIFIED; PostgreSQL migration-chain test passed at run #797; isolated Neon branch migration remains separate |
| Category-specific listing attributes | Expanded typed schemas across livestock, agriculture, food, retail, services, rentals and jobs; API validates required fields, text limits, numeric ranges, finite numbers, booleans, choices, unknown keys and malformed schema; create/update/offline-sync enforcement | VERIFIED; backend and Flutter regression tests passed at run #797 |
| Grouped mobile category browser | Removed hard-coded topic chips; renders API root categories and actual leaf subcategories | VERIFIED; Flutter suite passed at run #797 |
| Category-driven seller creation/editor | API-loaded leaf categories; schema-driven text, number, choice and boolean controls; required/range/length/choice validation; field-level feedback; edit PATCH persists attributes | VERIFIED; Flutter test suite passed at run #797 (31 tests) |
| Offline category-specific drafts | SQLite v4 `attributes_json` and category-catalogue cache migrations; schema validation runs before local save; category-specific JSON is persisted/restored offline and included in sync payload | IMPLEMENTED; backend and Flutter regression tests passed at run #797 |

## Explicitly unresolved A3 scope

These items must not be marked complete without implementation and evidence:

1. **Catalogue depth:** additive migration `0007_catalogue_expansion` adds 24 leaf categories and schemas beyond the initial seeds; the PostgreSQL migration chain and backend/mobile regression suites pass in run #797. Still open: apply only to the isolated Neon testing branch when separately authorized, field-pilot catalogue review and any scope adjustments approved from that review.
2. **Pagination boundary tests:** duplicate IDs across pages, empty final page, initial-load retry and sort/filter reset regressions passed in the 31-test Flutter suite at run #797.
3. **Maale localization:** OUT OF SCOPE by the Owner-approved architecture. New UI and seed data use Amharic (`am`) and English (`en`) only; preserve legacy Maale database columns without populating or expanding Maale translation data.
4. **Seller phone ownership:** no provider is integrated. SMSHub advertises 10 one-time free credits after identity/KYC approval, but its standard service is prepaid (Ethio Telecom 1 credit, Safaricom 2); this is a limited pilot allowance, not a durable no-cost service. Africa's Talking sandbox does not deliver to real handsets. Do not configure or use a paid path, simulate OTP, or imply a phone number is verified. Reassess only if a genuinely no-cost live-delivery agreement is available.
5. **Private intelligence integration:** no approved service contract, credentials or provider SDK is available. Keep the marketplace functional without it; do not invent an integration.
6. **Operational media persistence:** provider-neutral S3 adapter and encrypted backup/restore inventory tooling exist, but no Ethiopia-located no-cost persistent object-storage provider has been verified. Cloudflare R2 is technically compatible and has a free tier but is not approved for local personal data because its published locations do not include Ethiopia. Article 22(1) data residency blocks production use until Ethiopia-located database, object storage, logs and backups are selected and tested. No bucket, secrets or restore drill exists.
7. **Accessibility and localization acceptance:** complete screen-by-screen Amharic/English review, text scaling, semantics, contrast, keyboard/screen-reader checks and physical-device validation. Maale translation acceptance is out of scope under the approved architecture.
8. **Security and privacy acceptance:** report workflow baseline is implemented; independent review, evidence-attachment security, abuse escalation, retention/deletion and Ethiopian legal review remain open. A new compliance register records Article 22(1) data-residency as a production blocker; current Singapore-hosted test services must remain synthetic-only. DPIA, DPO/processor analysis, privacy notice, processing records and 72-hour breach response remain unimplemented.
9. **Release signing:** CI's ephemeral signing key is for test artifacts only. Added an owner-local JKS generator, Gradle signing configurator requiring an owner-approved permanent application ID, and manually dispatched/tag-gated App Bundle workflow. No production key, GitHub secrets, protected signing environment, API URL or signed production artifact exists.
10. **Production privacy gates:** API startup now fails closed unless Ethiopia data residency evidence, legal review, HTTPS privacy notice, DPIA, processing records, DPO applicability assessment (and contact if required) and verified seller-phone controls are explicitly attested. These settings are release gates, not proof that the evidence exists. Current settings remain false/unknown.

## Verification gates

- Backend, PostgreSQL, S3, admin and Flutter suites have all passed on the exact current head in run #797. The earlier zero-job workflow failure was caused by an invalid YAML plain scalar containing `: `; it was fixed with a block scalar. CI now creates named jobs correctly.
- Verify Alembic migration chain against an isolated Neon testing branch; do not run migrations against a production database.
- CI run #875 verified the HTTPS staging `/ready` endpoint and database readiness; separately verify `/health`, public discovery and complete API behavior in a staging acceptance pass.
- Install and exercise the resulting APK on a physical Android device. CI build success alone is not device acceptance.
- Exact verification URL and SHA are recorded above. The generated admin dependency lockfile is retained as a CI artifact for review: https://github.com/akefadaka-git/south-omo-market/actions/runs/44921104886/artifacts/14714055802. It is not yet committed as `admin/package-lock.json`.

## Governance

- A1 and A2 remain VERIFIED-CLOSED.
- This A3 register remains OPEN until every required A3 item is either implemented and verified or explicitly removed from A3 scope by an owner-approved decision.
- A4 verification remains separate from A3 implementation.
- A5 deployment, PR merge, production data activation and commercial launch require separate authorization.
- No paid plan, card, top-up or billing activation is part of this work.


## Maale Market Directory and Weekly Schedule — A3 corrective pass implemented; exact-head CI PASS

- Target branch: `feat/a3-platform-foundation`; do not create a new branch or modify `main`.
- Adds a dedicated `markets` and `market_schedule_days` schema, with nullable verified geographic association, optional market descriptions, optional effective date ranges, and an eight-record owner-provided initial seed.
- Public weekly schedule, weekday, bounded name/code/description search and weekday-filter APIs; administrator-only market CRUD, schedule editing, effective-date editing, activation/deactivation and bounded audit-history retrieval; existing `require_admin` and append-only audit events are reused.
- React administration includes directory management, search and weekday filters, descriptions, optional existing-location selection, effective-date-aware day editor, audit-history view and weekly overview.
- Flutter includes a searchable seven-day market calendar with weekday filtering and a separate read-only SQLite schedule cache with offline fallback and last-updated display.
- Synthetic backend tests cover market search, date-window behavior, invalid date ranges and administrator audit retrieval. Migration tests assert all eight exact market/day mappings, new schema columns and a downgrade/re-upgrade seed cycle. Admin build/tests and Flutter analysis/tests still require exact-current-head CI.
- No production migration, merge, deployment, commercial activation or paid service is authorized.


---

## A3 exact-head reconciliation and implementation disposition evidence — 2026-11-29

This addendum supersedes earlier branch-head, CI-run and unresolved-scope snapshots in this register where they conflict. Historical entries remain historical evidence; they are not the current branch baseline.

### Branch ancestry reconciliation

The frozen A2 baseline remains `main` at `1e0dc04d66b0b80b29ce81b28084c1d8211ce708`. Read-only commit comparisons establish that the current implementation branch is a descendant of the A2 baseline and retains the intervening implementation histories:

| Historical workstream | Reconciled reference | Relationship to current head |
|---|---|---|
| A3 foundation / PR #1 | `76cce6dbeb817bb03be12d8b3dfb0980c8c9fae5` | Ancestor; PR #1 remains draft and unmerged |
| UI listing cards | `fea8386b8ba492d8dc5b86a124b1f39fe3f2c177` | Ancestor; current head is 226 commits ahead |
| Customer-platform corrective branch | `8b09426e0a29c3fa45023c5d839b262479df6879` | Ancestor; current head is 224 commits ahead |
| Customer-platform code baseline | `43859dbfc49e3d6f0b7e22cdc949a77b66e47f61` | Direct parent of the roadmap-only commit; current head is 1 commit ahead |

The UI listing branch is itself an ancestor of the corrective branch (2 commits ahead from the UI reference). The corrective branch is an ancestor of the customer-platform implementation line. No cherry-pick, rebase, branch replacement or history rewrite is required. The current feature line preserves these histories; do not merge PR #1 separately or move the frozen `main` baseline as part of this disposition.

### Exact current-head CI — run #1167

- Branch: `feat/customer-platform-foundation`
- Exact head: `9ee7fd775af2fa5e3d7d5d59450d3103c61343a0`
- Run: [#1167](https://github.com/akefadaka-git/south-omo-market/actions/runs/46218274892) — SUCCESS, all required jobs completed.
- Backend: Ruff PASS; 102 regression tests passed; PostgreSQL migration/audit integration 2 passed; S3-compatible storage integration 3 passed. PostgreSQL append-only audit mutation attempts were rejected as expected.
- Admin: locked install PASS; dependency audit reported 0 vulnerabilities; TypeScript/Vite production build PASS; 2 test files / 4 tests passed.
- Flutter mobile: enforced-lock dependency resolution PASS; `flutter analyze --no-fatal-infos` PASS; 45 tests passed.
- Android staging: HTTPS staging configuration and API/database readiness checks PASS; split debug APKs built and uploaded for all three ABIs. These are staging/debug artifacts, not production-signed releases.
- Android production release: SKIPPED by the configured release gate. This is not a failure and is not production-release evidence.

### Staging artifact inventory

| ABI | Artifact ID | Size (bytes) | GitHub ZIP SHA-256 |
|---|---:|---:|---|
| ARM64-v8a | `15292677321` | 44,487,473 | `1c5bad991c828974f5a7b424eca3680abbbadeee740fabd38e3f1b7728862960` |
| ARM 32-bit (armeabi-v7a) | `15292323065` | 38,997,065 | `7324407d756ea92564479ad56901c91ba1379e1a60f074e479fe1b9ee01b135e` |
| x86-64 | `15292357931` | 40,345,928 | `49751710d6ad960695d7728bedc4c19d811b50046a7070f00555d2e23048802b` |

All three artifacts belong to run #1167 and exact head `9ee7fd775af2fa5e3d7d5d59450d3103c61343a0`; GitHub retention is 14 days. No production signing key or production APK was created.

### Reconciliation of the remaining MVP engineering scope

The existing A3 remaining-scope resolution and A4 register were reconciled against the current implementation record and exact-head run. The current records identify no outstanding reproducible core-MVP code defect or unimplemented in-scope engineering item that should be fabricated as new work. The following are dispositions, not silent omissions:

- Core marketplace engineering already present: Amharic-first/English-secondary Android shell; public discovery/search/filter/sort/pagination; buyer/seller identity and listing lifecycle; inquiry/inbox; offline drafts and synchronization; category catalogue and typed listing attributes; market directory and owner-provided weekly market schedule; moderation, reporting, complaints, audit, suspension/reinstatement; owner-governed provider/advertising workflows; consent-controlled candidate workflows; backend/admin/mobile build and regression gates.
- The isolated synthetic migration objective is evidenced by the CI PostgreSQL service-container migration-chain/audit integration tests (2 passed in run #1167). A separate Neon migration is not required to prove this objective and must not be used as a substitute for Ethiopia data-residency evidence.
- Seller phone ownership verification remains blocked on a durable, genuinely no-cost live SMS delivery agreement. No simulated OTP or false verified state is permitted.
- Production media persistence remains blocked on an approved Ethiopia-located storage solution, credentials, and successful backup/restore evidence. Provider-neutral adapter and synthetic S3 integration tests do not satisfy residency or operational recovery.
- Private intelligence/IROKA integration remains optional, disabled and outside the MVP core until an approved provider contract/interface exists.
- Physical-device runtime, TalkBack/accessibility, complete buyer-to-seller-to-admin staging journey, field validation, and security/privacy acceptance are A4 acceptance work, not unfinished A3 coding.
- Privacy/legal documentation, Ethiopia residency for database/storage/logs/backups, production signing and production activation remain A5/external release prerequisites. Current Singapore-hosted test services remain synthetic-only.

The old Neon-branch verification line and earlier CI snapshots above are historical and are superseded by the verified isolated CI PostgreSQL evidence and exact-head run #1167. This does not authorize any shared or production database migration.

### Stage separation

- A1: VERIFIED-CLOSED.
- A2: VERIFIED-CLOSED; frozen `main` remains `1e0dc04d66b0b80b29ce81b28084c1d8211ce708`.
- A3 engineering implementation: disposition recorded separately in `docs/product/SOM-P3-A3-IMPLEMENTATION-DISPOSITION-001.md`.
- A4: OPEN / NOT ACCEPTED; the separate A4 acceptance register remains authoritative for physical-device, accessibility, end-to-end, field, security, privacy and legal acceptance.
- A5: NOT AUTHORIZED / NOT STARTED.

No merge, PR closure, main modification, production migration, production signing, deployment, payment activation, paid-provider commitment or commercial launch is authorized by this register update.
