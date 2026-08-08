# Stage 03: The 1 Brain: AI Persona plus Website Knowledge

Build the employee before you give them phones. This profile is shared by every
channel that follows. Budget: day 3, about 2 hours.

## Steps

1. **Set the model-gateway key.** 1 key reaches every model; deposit about $5 to
   start. Metered on our deployment: $0.005 to $0.02 per exchange on the default
   small model. Override the model per channel for premium clients.
   - ⚠️ 2026-06: without the key, the AI settings UI still loads but every channel
     stays silent, and the error message blames the persona instead of the missing
     key. Check the key first, always.
2. **Write the persona:** identity, the 1 quotable price, objection handling,
   guardrails, and the booking flow, in the operator's voice, not generic AI-speak.
   Plus business name, hours, timezone, escalation keywords, and the escalation
   notify email. This is the single source of truth; per-channel settings only hold
   toggles and overrides.
3. **Optional website knowledge:** paste the client's homepage and refresh. A single
   page scrape lets the bot answer factual service and pricing questions instead of
   "let me check with the team."
4. **Dry-run it in the test console.** What you preview is exactly what the bot
   receives.

## Gate

The persona saves, the test console answers in the operator's voice, and the
knowledge refresh pulls the homepage.
