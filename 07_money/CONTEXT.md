# Stage 07: The Money Surfaces: Quotes, Products, Invoices

Estimates that accept themselves and invoices that get paid. No new keys.
Budget: day 6, about 2 hours.

## Steps

1. **Quotes:** line-itemed with discount, tax, terms, validity, multi-currency.
   Sent by branded email; the recipient views and accepts or declines on a public
   token page. Accepting auto-creates a won-stage deal with the quote total.
2. **Products catalog:** "add from catalog" snapshots the line item, so archiving a
   product later never mutates historical documents.
3. **Invoices:** convert an accepted quote in place; the token rotates. Draft, sent,
   viewed, paid.
4. **Payment links:** each sub-account sets a simple pay-link username; the invoice
   shows a pay button and the operator marks paid. PDF download ships for both
   sides. Full processor integration with auto-mark-paid is the v2 card.

## Gotchas

- Known limit of v1, not an incident: quote events dispatch into the automation
  engine, but the only shipped recipe
  fires on form submit. Do not promise "text me when a quote is accepted" as a live
  automation in v1; the plumbing is in, the recipe is the missing piece.
- ⚠️ Rotating the token secret invalidates every outstanding quote, booking link,
  and unsubscribe link, by design. Rotate with intent, never casually.

## Gate

You send a quote, accept it from the public page, watch a won deal appear, convert
it to an invoice, and pay it through the pay button.
