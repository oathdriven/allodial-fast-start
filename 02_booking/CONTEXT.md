# Stage 02: The Booking Engine on a Real Calendar

The spine. Every AI channel books through THIS. Build it before any AI.
Budget: day 2, about 3 hours.

## Steps

1. **Create the booking page** per sub-account: slug, timezone, duration, buffers,
   working hours, required fields, optional price, reminder offsets. It publishes
   at a public URL under your domain.
2. **Verify the full loop with a test booking:** slot picked, server transactionally
   re-verifies availability, reconciles a contact, mints an event, sends a branded
   confirmation with a calendar attachment, queues reminders.
3. **Reschedule and cancel** are anonymous token-in-the-link endpoints from the
   confirmation email. Each re-mints the calendar attachment and logs activity.
4. **Reminder offsets:** 24h, 3h, 1h is the sane default. Reminders pull the LIVE
   event at fire time, so a reschedule auto-cancels stale ones.
5. **Paid bookings (optional):** a priced page holds the slot and shows a pay-to-
   confirm link; an unpaid hold auto-cancels when the window lapses.

## Gotchas

- ⚠️ 2026-07: booking availability is the compound-index poster child. If the page renders
  but availability errors, you skipped the index deploy in stage 00. Redeploy both
  flags and wait for the build.
- ⚠️ 2026-07: test every public booking, cancel, and reschedule link LOGGED OUT. A public
  endpoint silently redirecting to the login page is a whole class of invisible bug.
- ⚠️ 2026-08-08, by design, know it before it confuses you: **a booking never
  overwrites operator-curated contact data.** The reconciler only fills name and
  phone when the contact card is empty. A repeat lead who types a DIFFERENT phone
  at booking keeps their original number on the card; the new number rides with the
  booking. Real case: an applicant's card held his home-country mobile from an
  earlier form while his booking carried a local number. Both his, nothing broken,
  and the booking number is the one he plans to answer when you call.

## A decision you make on purpose

Availability truth is a choice. Out of the box the engine treats the CRM's own
events as availability. Our own deployment makes an external personal calendar the
source of truth instead, because real personal appointments must block real slots,
and that required building a calendar-scanning scheduler. Pick your truth
deliberately and build to match; do not discover the mismatch on a live call.

## Gate

A stranger books you from a link, the event appears in the CRM, they get a branded
calendar email, reminders are queued, and cancelling frees the slot.
