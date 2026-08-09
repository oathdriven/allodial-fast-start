# Stage 01: Domains, Email, Identity and the Gate Model

Budget: day 1 to 2, about 2 hours plus DNS wait.

## Steps

1. **Point your app domain at Vercel.**
   - ⚠️ 2026-06: the add-domain default can make www primary and redirect your apex
     BACKWARDS. Flip it so the apex is canonical. The flip ships as a real script in
     this stage: `scripts/flip-canonical-domain.sh` (added 2026-08-08 after audit
     round 2 caught this workspace preaching "script it" while shipping no script).
     It repeats perfectly for client 2.
2. **DNS records pointed at Vercel stay DNS-only** (grey cloud) at Cloudflare.
3. **Verify a sending domain in Resend** (MX, SPF, DKIM, DMARC). This is the shared
   agency sender. Reply-To carries the operator's inbox so replies skip the app.
4. **1 sub-account per client or brand.** Your own brand gets one too: dogfood it.
5. **Per-tenant sending domains (opt-in, agency-gated):** a sub-account can register
   its OWN sending domain so its mail comes from the client's brand, falling back
   cleanly to the shared sender.
6. **Learn the gate model NOW: it is your pricing tiers.** A set of booleans per
   sub-account that only the agency owner can flip: email domain, public API,
   broadcasts, WhatsApp, outbound voice, social inbox, social planner, website.
   Defaults are OFF. Some tear down on disable; most preserve state so re-enabling
   is instant. Your client packages are which boxes you tick.
7. **Brand the outbound surfaces:** logo plus booking-page accent color drive the
   public booking page AND every lifecycle email.
   - ⚠️ 2026-06: email cards are white. A white-text dark-mode logo is invisible
     there. Keep 2 lockups, dark and light; every surface eventually picks the
     wrong one.
8. **Build the New Lead Alert workflow in every sub-account, day 1.** The platform
   only notifies through workflow steps: a sub-account with no workflow captures
   leads SILENTLY.
   - ⚠️ 2026-08-06: 2 of our own 4 live brands ran silent for weeks until a full
     stack audit found it. The fix took minutes: trigger on contact created, send
     an internal notification, test-deliver it same day. Make it part of the
     sub-account creation routine, not a thing you remember later.

## Gate

You can create a client sub-account, send a branded test email that lands in a real
inbox, a test lead fires the New Lead Alert, and you can name which gate turns on
each premium feature.
