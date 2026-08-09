# Stage 10: Ship the Agency

How 1 buyer becomes an agency. Budget: day 9 onward.

## Steps

1. **Snapshots:** configure 1 perfect sub-account (pipeline, automations, persona,
   booking page, website), snapshot it, and stamp out a clone per new client.
2. **Feature gates as pricing tiers:** flip voice, WhatsApp, outbound, broadcasts,
   API, social, and website per client. Their package tiers are your checkboxes.
3. **Per-seat platform branding (shipped 2026-08-02, verified in production):** the
   platform ITSELF can wear a different brand per sub-account: an owner-only brand
   registry, brand-aware invite emails, branded signup and login, and in-seat
   sidebar and tab branding. 2 brands verified live on 1 deployment, neither
   leaking into the other. 1 codebase, and every client logs into what looks like
   THEIR product. Sell it as the top-tier checkbox.
4. **Public API v1 plus signed webhooks (agency-gated):** per-sub-account keys shown
   once, idempotency keys, per-key rate limits, and a copy-paste recipes library
   for the big automation platforms. Disabling the gate refuses requests WITHOUT
   rotating keys, so re-enabling resumes integrations instantly.
5. **Recurring on YOUR product:** the built-in community feature (courses, posts,
   DMs, paid memberships). Host the continuity membership on the platform you own:
   0 platform fee, and every member login is a live demo of the thing they could
   own. The community IS the pitch.

## Gotcha

- Doctrine, not an incident: anything the UI cannot do yet is a 30-line admin
  script. Never click what you can script: scripts repeat perfectly for client 2.
  The workspace practices this where it preaches it: the canonical-domain flip
  ships as `01_identity/scripts/flip-canonical-domain.sh`.
- ⚠️ 2026-08-06: form-sourced contacts originally had no delete path in the UI.
  The platform now ships an owner-only force-delete that cascades deals, form
  entries, chats, and calls. The operational lesson stands: purge test rows BEFORE
  you demo a list. We were carrying 28.

## Gate

You can stand up a new client sub-account from a snapshot in under an hour and hand
them an API key their automation platform can hit.
