# Stage 06: Outbound Voice: The AI That Dials

Everything before this answers. This flips the direction: the AI proactively dials
your list, behind a hard compliance gate. Budget: day 5, about 2 hours.

## Steps

1. **The agency owner flips the outbound gate.** It is gated separately from inbound
   on purpose: it spends call minutes proactively and carries dialing-compliance
   risk.
2. **Configure the outbound persona,** distinct from the inbound greeting: the first
   message (a "thanks for calling" makes no sense outbound), a proactive system
   prompt, the calling window in the CONTACT's timezone, 3 rate caps (per minute,
   daily, per number per day), and an optional country allow-list.
3. **2 entry points:** single click-to-call from a contact, and bulk campaigns over
   a filtered audience with suppression rules and a stop-all kill switch that ends
   in-flight calls.
4. **The compliance gate runs before ANY call is placed,** so a blocked call spends
   0 minutes: valid number format, the voice opt-out flag (SEPARATE from the SMS
   opt-out flag), consent acknowledgment, country allow-list, the calling window
   (defers rather than drops), durable daily and per-number caps, a burst limiter,
   and a pluggable do-not-call scrub slot.
5. **An interested outcome creates a follow-up task** through the same pipeline the
   inbound channels use.

## Gotcha

- By design, not an incident: no new keys. Outbound reuses the voice, queue, and
  number setup. But buyers in
  regulated markets must confirm their own calling-consent obligations before
  flipping it on. Ship it OFF until they do.

## Gate

A test campaign dials a filtered audience, the gate blocks the ones it should, and
interested outcomes create follow-up tasks.
