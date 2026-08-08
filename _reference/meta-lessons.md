# The meta-lessons

The rules that outrank any single stage. Every one was purchased with a real
incident; dates are in the stage where each was earned.

1. **Deploy rules AND indexes together, always.** The single most common silent
   failure in the whole build.
2. **A git push deploys the app, never the database config.** Rules and index
   changes are always their own deploy.
3. **Anchor every AI prompt that touches time in the business's LOCAL timezone.**
   A UTC anchor labels evening slots wrong. It cost us a live call.
4. **Never let an AI claim an action succeeded without tool-confirmed proof in the
   same turn.** Models over-claim confidently, and tool results are not remembered
   between turns: fetch and act in 1 turn.
5. **Verify env vars after every change; deploy only by pushing commits.**
6. **1 persona, every channel.** The phone agent and the chat agent are the same
   employee, or your customer meets 2 different companies.
7. **Carrier vetting pending is not a blocked launch.** Lead with voice, web chat,
   and email; wire SMS when the brand clears.
8. **Test every public URL logged out.** A public link silently redirecting to a
   login page is an invisible bug class.
9. **2 logo lockups, always.** Emails are white, sites are dark.
10. **Feature gates are the business model.** Off by default, owner-only, most
    preserve state on disable.
11. **The platform only notifies through workflow steps.** No workflow means silent
    leads. Build the alert on day 1.
12. **Audit the funnel against provider logs, not the UI.** Check every send against
    the sender's log, read every sequence step by step, count every list. Our audit
    found 2 brands silently not notifying while the UI showed green.
13. **A nested git repo beside your main repo gets ignored the SAME day,** or the
    parent tracks it as an empty pointer and none of its files are backed up. It
    fails silently until the day you need the backup. It bit us twice.
14. **Own the ground.** Your GitHub, your database, your hosting, your numbers,
    your domains. Every credential is yours. That is the allodial title.
