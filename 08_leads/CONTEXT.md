# Stage 08: The Lead Machine: Cold Email into the CRM

The intake. Every touchpoint points at the booking page or the AI number, so the
machine feeds itself. Budget: day 6 to 8, with a hard calendar dependency.

## Steps

1. **Buy 2 to 3 lookalike sending domains and start warmup IMMEDIATELY.** Warmup
   takes 2 to 3 weeks and is the critical path of this whole stage. Buy domains
   before you write a line of copy.
2. **Small hyper-targeted batches** (50 to 80 leads, 1 pain point per batch) through
   a sending tool. Proof from our first deployment: 892 companies scored, 243
   verified matches to the niche filter, a 4-step sequence.
3. **Reply engine into the CRM:** a positive-intent label fires a webhook that
   auto-creates a tagged contact and deal in the right sub-account, with the
   attribution note logged. A human confirms interest: a "sure" is not a yes.
4. **Speed-to-lead automation:** the shipped recipe fires on form submit: SMS to
   the lead, email to the lead, owner notification, opt-out enforced with a signed
   unsubscribe link. Needs the queue service and the token secret.
   - ⚠️ 2026-06: the queue URL is region-bound. The wrong region makes signature
     verification fail SILENTLY. Automations only fire when the app has a public
     callback URL: deployed, or tunneled locally.
5. **Bulk email broadcasts (agency-gated):** a template over a filtered audience,
   queue-staggered under the sender's rate cap, per-recipient status, the same
   unsubscribe enforcement. No bulk SMS in v1.
6. **Affiliate margin:** recommend the stack you already run. Setup becomes ongoing
   margin, not just a client cost. Thread it through every tier you sell.

## Gate

An interested reply auto-lands a tagged contact and deal in the right sub-account,
and a form submit fires the speed-to-lead SMS and email within about 30 seconds.
