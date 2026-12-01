# Legal prelaunch implementation plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Publish a transparent prelaunch legal section without enabling payments, orders, or personal-data collection.

**Architecture:** Keep the single-page static storefront and add an accessible legal-information section linked from the footer. Seller details are limited to confirmed public identity fields and the sole authorised email. Commercial terms that need unavailable documents remain explicitly inactive.

**Tech Stack:** Static HTML, CSS, vanilla JavaScript, PowerShell safety tests.

**Spec:** User request dated 01.12.2026.

## Global Constraints

- Preserve the catalog, prices, visual design, and basket behaviour.
- Do not add a phone, messenger, online chat, home address, bank details, payment capture, orders, or personal-data form.
- Do not publish unconfirmed delivery, warranty, conformity, marking, or Ozon Delivery terms.

## Review Focus

- Prelaunch user action must not send data or create an order; test owns Task 1.
- Footer must expose all required legal information; test owns Task 1.
- A `tel:`, messenger, or chat route must not be introduced; test owns Task 1.
- No delivery or warranty claim may imply an activated service; test owns Task 1.
- The legal section must remain usable on a narrow screen; manual review owns Task 2.

---

### Task 1: Legal prelaunch content and safety test

**Files:**
- Create: `tests/legal-prelaunch-safety.ps1`
- Modify: `index.html`

**Interfaces:**
- Produces: Footer anchors to `#legal-details`, `#legal-offer`, `#legal-payment`, `#legal-delivery`, `#legal-return`, `#legal-warranty`, and `#legal-privacy`.

- [ ] **Step 1: Write the failing safety test**
- [ ] **Step 2: Run `powershell -ExecutionPolicy Bypass -File tests/legal-prelaunch-safety.ps1` and verify it fails because the legal anchors are absent**
- [ ] **Step 3: Add the legal section and footer links with only authorised and confirmed content**
- [ ] **Step 4: Re-run the legal test and `tests/prelaunch-safety.ps1`; both must pass**

### Task 2: Site verification

**Files:**
- Modify: `index.html`

**Interfaces:**
- Consumes: legal anchors produced by Task 1.

- [ ] **Step 1: Render the page locally and inspect the legal section at desktop and narrow widths**
- [ ] **Step 2: Run the complete PowerShell test set and verify no data-transmission or checkout path was added**
