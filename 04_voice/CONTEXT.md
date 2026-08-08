# Stage 04: The AI Receptionist: Voice

The crown jewel. Budget: day 3 to 4.

## Steps

1. **Set the voice-platform keys and webhook secret.** Top up about $10; calls
   metered at 7 to 15 cents per minute on our deployment (transcription and speech
   bundled). The app URL must be publicly reachable: a tunnel locally, your real
   domain in production.
2. **Pick the number mode:** attach to the sub-account's existing dedicated number
   (production: 1 number serves SMS and voice, 1 bill) or a platform-managed number
   (testing, or regions with carrier paperwork).
3. **Bake in the battle-tested hard rules.** Each of these is a real production
   incident, dated:
   - **Never claim booked without tool-confirmed proof in the same turn.** Models
     over-claim confidently.
   - **Re-fetch availability and book in the SAME turn.** Voice transcripts do not
     carry tool results between turns.
   - **Date-anchor the prompt in the business's LOCAL timezone, never UTC.**
     2026-06: past early evening local time, a UTC anchor rolls to "tomorrow" and
     the agent labels every slot wrong. It cost us a live call.
   - **Idle check-ins plus a 30-second silence timeout.** The default 20 seconds
     kills a call mid-booking when transcription misses an answer.
   - **Voice speaks no markers.** Strip capture markers and asterisks before the
     audio stream; voice relies on post-call structured extraction instead.
4. **On hangup:** structured extraction creates the contact, a follow-up task, an
   escalation email, and a call summary record.
5. **Test with real calls:** book, get booked, ask it to lie, interrupt it. Then put
   the number on the site as the CTA: "Call my AI assistant."

## Gotcha

- ⚠️ 2026-07: a voice channel enabled locally bakes your TUNNEL URL into the
  assistant. After deploying, open each sub-account's voice settings and save once
  to re-point production, or calls dial into a dead tunnel.

## Gate

A real call gets answered, qualified, and booked onto the calendar, and the summary
plus follow-up task land in the CRM.
