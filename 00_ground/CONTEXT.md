# Stage 00: Own the Ground

You cannot build on rented land. Everything deploys into accounts YOU control.
Budget: day 1, about 2 hours.

## Steps

1. **Generate YOUR repo from the template.** Not a fork, not a clone: generate, so
   your copy stands alone with origin pointed at your own account. Confirm with
   `git remote -v` (must show YOUR username). The exact template command arrives
   with your purchase.
   - ⚠️ 2026-06: a direct clone flows changes back toward the shared template.
     If you cloned, re-generate before configuring anything.
2. **Toolchain:** git 2.30+, node 20+, pnpm, firebase-tools, then `pnpm install`.
   Optional but soon needed: a tunnel tool (cloudflared or ngrok) for testing
   automations and voice locally.
3. **Create your Firebase project:** Auth (email/password) + Firestore in production
   mode. This is YOUR database. Save the client web config and a service-account key.
4. **Brand the landing page** in the config file the repo docs name. If the stock
   product name appears anywhere after boot, this step was skipped.
5. **Deploy to Vercel from YOUR GitHub.** Deploys happen by pushing commits, never
   the redeploy button: env changes only take effect with a fresh commit.
6. **Set the boot-critical env vars:** Firebase client + admin, 2 different cookie
   secrets, the public app URL, and the bootstrap admin email.
   - ⚠️ 2026-06: verify EVERY env var after adding. A paste can silently store
     empty, and the admin private key must stay single-line with literal \n escapes
     wrapped in double quotes.
7. **Sign up with the bootstrap email.** First signup becomes the agency owner and
   mints the agency plus a default sub-account. Every later signup needs an invite.
8. **Deploy Firestore rules AND indexes together:**
   `firebase deploy --only firestore:rules,firestore:indexes`
   - ⚠️ 2026-07, the number 1 silent trap in the whole build: rules and indexes deploy
     separately. Skip indexes and every compound query dies at runtime with
     FAILED_PRECONDITION. Booking availability is the classic victim. Deploy BOTH
     flags, then wait for indexes to finish building in the console.
   - ⚠️ 2026-07-29: a git push deploys the app, never Firestore. Rules and index
     changes are always their own manual deploy, and they were found still owed
     days after the push that supposedly shipped them.

## Gate

You log into your own domain, on your own database, as the agency owner, and the
landing page shows YOUR brand.
