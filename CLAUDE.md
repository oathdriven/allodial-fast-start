# Allodial Fast Start (ICM workspace, public copy)

## What this is

A build pipeline in 11 stages: from a freshly generated CRM repo to a shipped agency.
The pipeline was executed once end to end on our first deployment (2026-06-28 to
2026-07-01) and has been refreshed twice against the platform as it actually ships
(2026-07-19 and 2026-08-08). Every gotcha is a dated production incident.

Form: this workspace is a PIPE (stages 00 to 10, built in order, each with a gate)
with a KNOW shelf under `_reference/` (doctrine that does not change per build).

New here? Read `START-HERE.md` first. This file is the map. `CONTEXT.md` is the router.

## Hard rules

1. **Stages are built in order and each ends at its gate.** A gate is a check a human
   runs with their own eyes (log in, book a slot, receive the email). Do not start
   stage N+1 with stage N's gate unverified.
2. **No charter price appears anywhere in this workspace.** The live workspace keeps
   every price in 1 private file, and that file is not in this copy. Disclosed
   exception: dollar figures that are public facts or measured costs (a tool's public
   price, a per-minute rate we metered) appear with their source named. A charter
   tier price found here is drift, not a decision.
3. **The template vendor's name and links are deliberately absent.** Disclosed
   removal: buyers receive them with their purchase. Do not add them to this copy.
4. **Status is never typed twice.** An absent `output/` folder in a stage IS the
   status "not run for this build." Do not scaffold empty folders to look busy.
5. **Never invent a number, never invent proof.** Every figure traces to a source or
   carries a MODELED tag with the arithmetic shown.
6. **Every gotcha keeps its date.** "This happened 2026-07-29" is evidence.
   "This can happen" is an opinion. This workspace deals in evidence.
7. **No em dashes. Numbers always digits.** House rule, no exceptions, including
   titles and headings.

## Folder structure

```
allodial-fast-start/
  START-HERE.md      the door
  CLAUDE.md          you are here: the map + hard rules
  CONTEXT.md         the router
  _config/           what this is, the ground thesis, verified constraints
  _reference/        the KNOW shelf: meta-lessons, sales doctrine
  00_ground/         own the ground: repo, database, hosting, first login
  01_identity/       domains, email, the gate model, lead alerts
  02_booking/        the booking engine: the spine every channel books through
  03_brain/          the 1 AI persona every channel shares
  04_voice/          the AI receptionist that answers the phone
  05_text-channels/  web chat, SMS, WhatsApp: same brain, more mouths
  06_outbound/       the AI that dials out, behind a compliance gate
  07_money/          quotes, products, invoices
  08_leads/          cold email in, contacts and deals out
  09_front-door/     landing page, growth surfaces, the content engine
  10_agency/         snapshots, per-seat branding, the public API, recurring
```

## The 1-line spine

> You cannot build on rented land. Own the ground first, then build the machine,
> then sell the machine you built.
