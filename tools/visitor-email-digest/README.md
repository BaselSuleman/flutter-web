# 📧 Daily visitor email digest

Get **one email per day** summarizing who visited your portfolio — total visits,
new vs returning, and a table of cities / countries / ISPs.

- ✅ **Free** — no Firebase Blaze plan, no credit card. Sends from your own Gmail.
- ✅ **Zero Flutter changes** — your app already writes every visit to the
  Firestore `website_visits` collection. This script only *reads* it.
- ✅ Runs by itself once a day.

**How it works:** A small Google Apps Script reads the last 24h of visits from
Firestore (project `testing-a0f5d`) and emails you a summary via your Gmail. The
file `Code.gs` in this folder is that script.

---

## One-time setup (~10 minutes)

### 1. Create the Apps Script
1. Sign in to the **Gmail account you want the email sent from**.
2. Go to **https://script.google.com** → **New project**.
3. Delete the sample code, then paste in the entire contents of **`Code.gs`**.
4. Rename the project (top-left) to something like `Portfolio Visitor Digest`.

### 2. Add the Firestore library
1. In the editor's left sidebar, click **+** next to **Libraries**.
2. Paste this Script ID and click **Look up**:
   ```
   1VUSl4b1r1eoNcRWotZM3e87ygkxvXltOgyDZhixqncz9lQ3MjfT1iKFw
   ```
3. Pick the **latest version**, keep the identifier as **`FirestoreApp`**, click **Add**.

### 3. Get a service-account key (lets the script read Firestore)
1. Open **https://console.firebase.google.com** → project **`testing-a0f5d`**.
2. Click the **gear** ⚙️ next to *Project Overview* → **Project settings**.
3. Open the **Service accounts** tab → click **Generate new private key** →
   **Generate key**. A `.json` file downloads. **Keep it safe — it's a secret.**

> The default Firebase service account already has read access to Firestore, so
> there's nothing else to grant. (Note: Firestore *Security Rules* don't apply to
> a service account — it authenticates with Google credentials, so reads work
> even if your app's client rules deny reads.)

### 4. Give the key to the script (the safe way)
1. Open the downloaded `.json` file in a text editor and **copy ALL of it**.
2. In the Apps Script editor: **Project Settings** (gear ⚙️ in left sidebar) →
   scroll to **Script Properties** → **Add script property**.
3. Set:
   - **Property:** `SERVICE_ACCOUNT_KEY`
   - **Value:** paste the entire JSON content
4. Click **Save script properties**.

> Pasting the *whole* JSON (instead of just the private key) avoids the #1
> mistake people hit — mangling the key's `\n` line breaks. The script's
> `JSON.parse` handles it correctly.

### 5. Set your notification email
In `Code.gs`, edit the top line if needed:
```js
const NOTIFY_EMAIL = 'ramez.alsyoufi@ngn-sa.com'; // <- where the digest is sent
```
(You can send it to yourself — same as the Gmail running the script — or anywhere.)

### 6. Test it once
1. In the editor's toolbar, pick the function **`sendDailyVisitDigest`** and click **Run**.
2. First run asks you to **authorize** — approve the prompts (you may see an
   "unverified app" screen → *Advanced* → *Go to project (unsafe)* — it's your own
   script, this is normal).
3. Check your inbox. If you've had no visits in the last 24h it stays quiet
   (set `SEND_WHEN_EMPTY = true` in `Code.gs` to force a test email anyway).

### 7. Schedule it daily
1. In the editor's left sidebar, click the **Triggers** icon (⏰ alarm clock).
2. **+ Add Trigger** (bottom-right) and set:
   - **Function:** `sendDailyVisitDigest`
   - **Deployment:** `Head`
   - **Event source:** `Time-driven`
   - **Type:** `Day timer`
   - **Time of day:** e.g. `6am to 7am`
3. **Save**. Done — you'll get a digest every morning. 🎉

---

## ⚡ Add the instant "new visitor" alert (optional)

Get an email within a few minutes of a **new visitor** arriving — on top of (or
instead of) the daily digest. It lives in the **same** `Code.gs`, so no extra
library or service account is needed: just add a second trigger.

> **About "instant":** truly real-time (within seconds) needs a Firebase Cloud
> Function, which requires the paid **Blaze** plan. To stay 100% free, this works
> by **polling** — a trigger that checks Firestore every few minutes and emails
> you about visits since the last check. So "instant" here means *within a few
> minutes*. If you ever want true real-time, say the word and we'll switch to the
> Blaze Cloud Function version.

**Add the trigger:**
1. In the Apps Script editor, open **Triggers** (⏰) → **+ Add Trigger**.
2. Set:
   - **Function:** `sendInstantVisitorAlert`
   - **Deployment:** `Head`
   - **Event source:** `Time-driven`
   - **Type:** `Minutes timer`
   - **Interval:** `Every 5 minutes` *(recommended — see note below)*
3. **Save**.

That's it. The **first run just starts watching** (it won't email you about old
visits); after that you'll get an alert whenever someone new shows up.

**Defaults (all tunable in `Code.gs`):** alerts fire only for **first-time
visitors** and **skip bots/crawlers**, so your inbox stays calm. It's also
**dedup-safe** — you'll never get the same visitor twice.

> **Why every 5 minutes, not every 1?** Apps Script offers an *Every minute*
> option, and it works — but a consumer Gmail account has ~90 min/day of total
> trigger runtime. Every-minute polling (1440 runs/day) eats a big chunk of that;
> every 5 minutes (288 runs/day) is comfortably within budget and still feels
> instant. Use *Every minute* only if you really want sub-minute alerts.

---

## Tuning
All knobs are at the top of `Code.gs`:

| Setting | Default | Meaning |
|---|---|---|
| `NOTIFY_EMAIL` | your email | Where both the digest and alerts go |
| `LOOKBACK_HOURS` | `24` | How far back each digest summarizes |
| `SEND_WHEN_EMPTY` | `false` | `true` = email even on zero-visit days |
| `ALERT_ENABLED` | `true` | Master switch for the instant alert |
| `ALERT_ONLY_NEW_VISITORS` | `true` | `false` = alert on every visit, not just first-timers |
| `ALERT_SKIP_BOTS` | `true` | `false` = include bots/crawlers in alerts |

## Good to know
- **Email quota:** a consumer `@gmail.com` allows 100 emails/day; you use 1.
  Plenty of headroom.
- **Cost:** $0. No Blaze plan needed — reads use the free Firestore quota and
  email uses Gmail.
- **Want true real-time (within seconds)?** That needs a Firebase Cloud Function
  on the Blaze plan (card required). The polling alert above stays free and is
  near-instant (every few minutes) — ask if you want the Blaze version instead.
- **Two triggers total:** `sendDailyVisitDigest` (Day timer) for the digest, and
  `sendInstantVisitorAlert` (Minutes timer) for the live alert. Both are optional
  — keep whichever you want.
