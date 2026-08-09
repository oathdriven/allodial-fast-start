# Stage 05: The Text Channels

Same brain, 3 more mouths: web chat, SMS, WhatsApp. All reuse the stage 03 persona.
Budget: day 4 to 5.

## 05a. Web chat (the fastest win)

1. 1 script tag per site; the settings page generates it with your deployment URL
   baked in.
2. Configure the welcome message, accent, position, and the allowed-domains origin
   list (the access-control choke point: the client's real hostnames in production).
3. Times render as tappable chips, a booking renders a card, captures create a
   contact plus follow-up task plus escalation email.
4. **Replace whatever rented chat widget is on the site.** That is a subscription
   cancelled and a capability owned: the whole pitch in miniature.

- ⚠️ 2026-06: rule the agent hard: only fetch availability when the visitor is
  actively scheduling. Untamed, it answers "what does it cost?" with 6 time
  buttons, 11 times. Tool results are not remembered between turns: design
  fetch-and-act into 1 turn.

## 05b. SMS (dedicated number)

1. Enable dedicated mode with the sub-account's own carrier credentials. The AI
   auto-replies to inbound texts; the contact profile gets a live message thread.
2. Wire the inbound webhook, or STOP opt-outs never reach the app and automations
   keep texting opted-out people.

- ⚠️ 2026-06: US carrier registration (A2P 10DLC) blocks delivery until vetting clears; a
  trial send fails with an unregistered-number error. **Pending registration is not
  a blocked launch:** lead with voice, web chat, and email, and wire SMS when the
  brand clears. Our own registration has since cleared, so the timeline is real.
  Register with the entity, the tax ID, and live opt-in, privacy, and terms pages.

## 05c. WhatsApp (beta, agency-gated)

1. 3 gates before it replies: the agency gate on, a WhatsApp sender added, and a
   non-empty persona.
2. Inbound auto-creates a contact from an unknown number, so a public "message us"
   link captures fresh leads. Manual sends obey the 24-hour session window;
   approved templates are the only compliant way to open outside it.

## Gate

1 persona answers on web chat, texts, and WhatsApp; every capture lands a contact,
a task, and an escalation email; and you can point to which channel is live vs
pending carrier vetting.
