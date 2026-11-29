# South Omo Market — Customer Platform and Geographic Expansion Roadmap

**Controlled scope addendum:** SOM-PLATFORM-ADD-001  
**Version:** 1.1  
**Date:** 2026-11-24  
**Status:** Implementation baseline in progress; not a production-release authorization.

This addendum preserves the approved MVP v1.0 baseline and records the Owner's later direction to complete customer-facing account functionality and include map-based discovery. It does not silently rewrite the original MVP freeze.

## Delivery sequence and acceptance gates

### P0 — Authentication consistency
- Phone-number identity remains the MVP registration identifier.
- Minimum password length is exactly 6 characters across buyer, seller, and API registration/login validation.
- Tests cover five-character rejection and six-character acceptance.
- Passwords remain one-way hashed; never store plaintext.
- Registration must not report success unless the user row is committed and can subsequently be read and authenticated.

### P1 — Complete customer registration and profile
- Required account data: phone number, full/display name, password, preferred town/market, and preferred language (Amharic or English).
- Optional profile data: email, profile photo, and additional contact preference.
- Keep buyer/customer profile data distinct from seller/business onboarding data.
- Seller onboarding collects business/public name, business type/category, operating locality, contact details, and optional map pin; do not force ordinary buyers to create a seller profile.
- Validate and normalize phone numbers; enforce uniqueness; protect private fields.
- Provide profile read/update, account status, logout/session handling, and clear validation/error states.
- Do not invent verification badges or claim phone verification until an actual OTP/verification service is integrated.

### P2 — Customer dashboard
- Account overview and editable profile.
- Saved/favourite listings.
- My inquiries and inquiry status/history.
- Recently viewed listings where privacy-safe.
- Notification preferences and account settings.
- Clear entry points to browse, search, map, saved items, and profile.
- All dashboard data must be retrieved from authenticated API endpoints, not hard-coded demo content.

### P3 — Seller workspace
- Seller/business profile onboarding and editing.
- Create/edit/pause/expire listings with multiple photos, category attributes, price/currency, locality, and optional coordinates.
- Listing status and moderation feedback.
- Inquiry inbox and response workflow.
- Listing performance summary only where backed by stored events.
- Seller dashboard must remain distinct from customer dashboard.

### P4 — Maps and geographic discovery (newly in scope)
- Map/list toggle for marketplace discovery.
- Map pins for listings and recognized markets/towns; pin clustering at wider zoom levels.
- Search/filter map results by category, locality, price, and availability/status.
- Opt-in device location with permission explanation; manual locality selection remains available.
- Store latitude/longitude only when supplied or explicitly selected; retain locality labels for users who decline location sharing.
- Listing detail shows an approximate map location unless the seller explicitly chooses to publish an exact public pin.
- Directions hand-off to an installed map app where supported.
- Handle denied permissions, unavailable GPS, no coordinates, network loss, and empty map results gracefully.
- Use a compliant tile provider and attribution. Do not depend on the public OpenStreetMap community tile server as an unrestricted production tile CDN.
- Consider bounded offline map caching only after licensing, storage, and low-bandwidth behavior are validated.

### P5 — Administration and operations dashboard
- Role-gated overview for customers, sellers, listings, inquiries, reports, moderation, markets/locations, featured placements, and audit events.
- Search/filter/export where justified and permission-controlled.
- Operational KPIs must be computed from persisted records and display their time range.
- Owner/admin actions must be auditable; never expose customer passwords or private authentication data.

### P6 — Marketplace capabilities and resilience
- Guest browsing; phone-based account access; call seller; buyer inquiries; saved listings.
- Categories include livestock, agriculture, food/groceries, shops/products, services, property/equipment.
- Visible/negotiable prices, listing photos, seller profiles, locality selection, expiry, moderation, basic featured ads.
- Offline drafts and a retryable sync queue; show sync state and conflict/error outcomes.
- Notifications, subscriptions, and advertisements can be prepared with clear entitlements and auditability.
- Digital payments, in-app chat, and delivery coordination remain later gated capabilities unless separately prioritized; do not simulate successful payments or delivery.

## Data and persistence requirements

- PostgreSQL is the authoritative shared application store.
- SQLAlchemy models and Alembic migrations must agree; schema changes require migration and rollback/recovery consideration.
- SQLite is for local/offline drafts and queued work only, not a substitute for server account persistence.
- Registration acceptance requires integration evidence for insert, commit, read-after-write, duplicate-phone rejection, and login using the same configured database.
- API readiness must report database connectivity accurately.
- No production migration, deployment, or commercial launch is implied by this implementation addendum.

## Localization, access, and quality
- Amharic is primary; English is secondary. Do not add Maale translations to this product.
- Ethiopian localities and market names should be data-driven and maintainable.
- Accessibility: screen-reader labels, keyboard/focus support where applicable, contrast, scalable text, and touch targets.
- Low-bandwidth behavior: compressed images, pagination, retry states, caching with clear freshness, and graceful fallbacks.
- Synthetic test data only in CI.
- Each phase requires code review, automated tests, exact-HEAD CI evidence, and user/device acceptance where visual or field behavior is involved.

## Current known implementation defects
- Seller mobile password validator previously enforced 12 characters while the API and buyer form accepted 6.
- Customer registration currently persists only phone, display name, and password hash.
- Buyer flow is an inquiry-gating dialog, not a customer dashboard.
- Seller profile currently contains only public name and location label.
- Live database connectivity and end-to-end registration persistence have not yet been proven against the user's deployed runtime.
- No verified map experience or coordinate-backed map discovery is present in the reviewed MVP implementation.

---

## Owner strategy decision addendum — regional integrated commerce platform

**Controlled scope addendum:** SOM-STRATEGY-ADD-002  
**Version:** 1.2  
**Decision date:** 2026-11-29  
**Decision status:** OWNER-APPROVED PRODUCT DIRECTION  
**Implementation status:** ROADMAP ONLY — NOT A CLAIM OF IMPLEMENTATION OR RELEASE AUTHORIZATION

This addendum records the Owner's decisions:
- **Geographic ambition:** South Omo first, then expansion across South Ethiopia. Nationwide and East African expansion are not part of this approved geographic ambition.
- **Flagship differentiation:** all three pillars are approved as one integrated platform: (1) livestock and pastoral commerce, (2) agriculture and wholesale exchange, and (3) market intelligence and AI.

This addendum changes the long-term product direction only. It does not reopen or silently change the frozen A1/A2 decisions, MVP v1.0 scope, existing implementation contracts, or phase gates. Where this addendum adds future capabilities that were previously excluded from MVP, they remain later-phase work and must not be represented as already implemented.

### 1. Product positioning

South Omo Market is to become the trusted regional digital trading and market-information platform for South Omo, with a measured expansion path into South Ethiopia. It is not intended to be a generic national classifieds clone or a logistics fleet.

The product will combine local market discovery, trusted buyer/seller workflows, pastoral livestock trade, agricultural supply, wholesale purchasing, and evidence-grounded market intelligence in one account, catalogue, locality, market-calendar, inquiry, moderation, and analytics ecosystem.

### 2. Three integrated flagship pillars

#### Pillar A — Livestock and pastoral commerce

Future capabilities:
- Structured livestock listings for relevant species and trade units.
- Seller-provided animal details such as species, breed/type, sex, age range, quantity, asking price and locality.
- Optional inspection and ownership-evidence workflows with restricted access to sensitive documents.
- Buyer inquiries, negotiated terms, collection arrangements and transport coordination.
- Animal-health or ownership claims must be clearly attributed to their source. Do not display a verified health, veterinary, ownership or regulatory badge without evidence from an authorized verifier.
- Category activation requires legal and sector-specific review, animal-welfare safeguards, fraud controls and field validation.

#### Pillar B — Agriculture and wholesale exchange

Future capabilities:
- Producer, cooperative, trader, wholesaler, bulk distributor and institutional-buyer workflows.
- Produce and input listings with unit, grade/quality description, quantity, harvest/availability window, locality and minimum order.
- Bulk buyer requests, supplier quotations, negotiated offers and repeat-order workflows.
- Seasonal supply and demand views based on dated, attributable observations.
- Product categories and regulated inputs remain subject to category-specific legal and safety review.

#### Pillar C — Market intelligence and AI

Future capabilities:
- Market-specific price observations with product, grade, unit, currency, date/time, locality/market, source type and confidence/freshness metadata.
- Historical price ranges and trends, market-day activity, supply availability and wholesale demand indicators.
- Buyer/seller discovery assistance and natural-language questions about market schedules, listed supply and recorded prices.
- AI responses must be grounded in stored listings or attributable observations, identify freshness and uncertainty, and say when evidence is unavailable. AI must not invent prices, seller availability, market schedules, certifications or completed transactions.
- AI recommendations and forecasting require separate privacy, security, model-provider, cost and operational review. No paid model, data provider or external service is authorized by this roadmap decision.

### 3. Shared platform capabilities

The three pillars must reuse shared platform primitives rather than become separate applications:
- One buyer/seller identity and role model, with distinct customer and seller/business profiles.
- Shared category taxonomy, listing lifecycle, moderation, inquiry and dispute/report controls.
- Shared locality, market directory, market-day calendar and optional map discovery.
- Shared offline-first drafts, retryable synchronization, idempotency and conflict handling.
- Shared trust, audit, consent, notification and administration controls.
- Shared analytics with source provenance, access controls and clear measurement windows.

Location remains user-controlled: manual locality selection must work without GPS; precise coordinates are optional and must not be inferred or collected without an explicit purpose and permission. Public listing locations should be approximate unless the seller deliberately chooses to publish a precise location.

### 4. Delivery sequence — staged integration, not simultaneous scope expansion

**Stage 0 — Complete the current marketplace foundation (existing A3):**
- Finish reconciliation of the existing implementation branches and current-main baseline.
- Complete buyer/customer profile and seller/business lifecycle, listing discovery and management, inquiries, moderation, market directory, localization, offline sync and administration.
- Preserve existing six-character minimum password policy, Amharic-primary/English-secondary interface, cash/direct-seller settlement and all A2 architecture decisions.
- Do not block the existing MVP on advanced AI, livestock certification, payment integrations or a delivery fleet.

**Stage 1 — Establish trustworthy market data:**
- Add a controlled market-price observation model and source/provenance rules.
- Capture product, unit, market/locality, observation time, source type and confidence.
- Deliver basic market reports and trend views before AI-generated interpretation.
- Validate market-day schedules and price terminology with South Omo participants.

**Stage 2 — Integrate agriculture and wholesale workflows:**
- Add structured produce/input attributes, bulk quantities, minimum order, quote requests and supplier discovery.
- Reuse the shared seller, buyer, inquiry, moderation and market-intelligence records.
- Validate units, grades and seasonal terminology locally.

**Stage 3 — Integrate livestock commerce:**
- Add structured animal listing attributes, inspection/ownership evidence workflows, buyer requests and collection/transport coordination.
- Apply sector-specific legal, animal-welfare, privacy, anti-fraud and professional-verification controls before enabling regulated claims or badges.

**Stage 4 — Grounded market intelligence assistant:**
- Add natural-language access to verified platform data, market schedules and attributed price observations.
- Use explicit freshness, confidence and missing-data behavior.
- Keep high-impact decisions and trade agreements under human control.

These stages are product roadmap sequencing, not permission to bypass the existing A3/A4/A5 controls. Each implementation slice requires its own approved scope, migrations, tests and exact-HEAD evidence.

### 5. Geographic expansion policy

- **Pilot geography:** South Omo. Existing MVP focus on Koybe and Jinka remains the initial implementation/pilot baseline; the existing eight owner-provided market/day associations remain unchanged until field-verified.
- **Regional expansion:** expand into additional South Ethiopia localities and markets only after South Omo pilot evidence demonstrates reliable market data, active local supply and demand, acceptable trust/safety outcomes, low-bandwidth usability, operational support and legal readiness.
- Do not invent market coordinates, schedules, language translations or local trading rules. Add new locations through governed reference data and verified sources.
- No nationwide or East African rollout is approved by this decision.

### 6. Commercial model and profitability controls

The long-term model may combine:
- Free basic buyer and seller participation.
- Optional merchant subscriptions for advanced inventory, team, reporting and business-management features.
- Clearly labelled, auditable promoted listings and sponsored placements.
- Wholesale/business subscriptions and paid market-intelligence reports where lawful and supported by reliable data.
- Transparent fees for optional, successfully facilitated services.

Do not charge small producers merely to publish a basic listing. Do not charge a transaction commission on cash/direct-seller trades unless completion can be reliably evidenced and the fee is disclosed and accepted. No wallet, escrow, lending, cryptocurrency, payment custody, delivery fleet, paid service or provider commitment is authorized by this addendum. Any payment-provider integration or commercial fee schedule remains separately gated by legal review, market validation and explicit Owner approval.

### 7. Localization, privacy and operating constraints

- Amharic remains the primary interface language and English the secondary language. This strategy decision does not add Maale translations or change the A2 language decision.
- Retain low-cost Android and low-bandwidth/offline-first design as core requirements.
- Use synthetic data in CI. Do not put real personal data into the existing Singapore-hosted test environment.
- Ethiopia data-residency, privacy, retention/deletion, security, incident-response, sector-specific legal and backup/restore requirements remain release blockers until evidenced and accepted.
- No new paid infrastructure, model provider, SMS/OTP provider, map tile provider or storage provider is authorized.

### 8. Commercial and product success measures

Measure durable marketplace activity rather than downloads or vanity counts:
- Active buyers and active merchants by locality and market.
- Quality listings, listing freshness and time-to-first-qualified-inquiry.
- Inquiry-to-confirmed-trade rate where evidence is available.
- Repeat buyers, repeat sellers and retention by cohort.
- Wholesale quote response and fulfilment outcomes.
- Coverage and freshness of attributable market-price observations.
- Offline draft sync success, duplicate/conflict rate and low-bandwidth performance.
- Report/dispute resolution time, fraud rate and verified-trust coverage.
- Revenue by stream, contribution margin, merchant retention and affordability impact.

### 9. Governance and phase-gate preservation

- A1/A2 remain VERIFIED-CLOSED; frozen A2 `main` remains `1e0dc04d66b0b80b29ce81b28084c1d8211ce708`.
- This document update is a roadmap decision record, not application implementation, A3 closure, A4 acceptance or A5 authorization.
- Existing branches are preserved. No branch is created, merged, rebased or deleted by this addendum.
- PR #1 remains open/draft/unmerged unless separately decided.
- No production mutation, shared database migration, release signing, deployment, payment activation, paid-service commitment or commercial launch is authorized.
