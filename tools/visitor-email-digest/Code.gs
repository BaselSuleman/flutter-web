/**
 * ============================================================================
 *  Daily visitor digest for your Flutter portfolio
 * ============================================================================
 *  Reads the last 24h of the `website_visits` collection from your Firestore
 *  (Firebase project: testing-a0f5d) and emails you ONE clean HTML summary.
 *  Runs automatically once a day via a time-driven trigger.
 *
 *  >>> This is a Google Apps Script file, NOT part of the Flutter app. <<<
 *  Nothing in your Flutter codebase needs to change — your app already writes
 *  every visit to Firestore; this just reads + emails a summary.
 *
 *  ----------------------------------------------------------------------------
 *  REQUIRED LIBRARY:  FirestoreApp
 *    Script ID:  1VUSl4b1r1eoNcRWotZM3e87ygkxvXltOgyDZhixqncz9lQ3MjfT1iKFw
 *    Add it in the editor: Libraries (+) -> paste Script ID -> Look up ->
 *    pick the latest version -> identifier must stay "FirestoreApp" -> Add.
 *
 *  REQUIRED SCRIPT PROPERTY:  SERVICE_ACCOUNT_KEY
 *    Project Settings (gear) -> Script Properties -> Add script property
 *    Name:  SERVICE_ACCOUNT_KEY
 *    Value: paste the ENTIRE content of your service-account .json key file.
 *    (Pasting the whole JSON avoids any private-key newline/escaping mistakes —
 *     JSON.parse below decodes it correctly.)
 *
 *  See README.md in this folder for the full step-by-step setup.
 * ============================================================================
 */

// ============================== CONFIG ======================================
/** Where the digest email is sent. Change to whichever inbox you want. */
const NOTIFY_EMAIL = 'basselsuleman1997@gmail.com';

/** Firestore collection your app writes visits to (from FirebaseService). */
const COLLECTION = 'website_visits';

/** How many hours back each run summarizes. 24 = the last day. */
const LOOKBACK_HOURS = 24;

/** false = stay quiet on zero-visit days (no empty email). true = always send. */
const SEND_WHEN_EMPTY = false;

// ----- Instant "new visitor" alert (near-instant: runs on a minutes timer) ---
/** Master switch for the alert. Point a separate minutes-timer trigger at
 *  sendInstantVisitorAlert. Set false to pause alerts without deleting it. */
const ALERT_ENABLED = true;

/** true = only alert for FIRST-TIME visitors (recommended, much quieter).
 *  false = alert on every new visit, including returning visitors/refreshes. */
const ALERT_ONLY_NEW_VISITORS = true;

/** true = skip obvious bots/crawlers/link-preview bots (by user-agent). */
const ALERT_SKIP_BOTS = true;

/** Script Property names used to remember what's already been alerted on
 *  (so you never get the same visitor twice). Created automatically. */
const ALERT_LAST_SEEN_PROP = 'ALERT_LAST_SEEN_MS';
const ALERT_SEEN_IDS_PROP = 'ALERT_SEEN_IDS';
// ============================================================================


/**
 * Main entry point. Point your daily time-driven trigger at THIS function.
 * You can also click Run on it once to test (it will email you immediately).
 */
function sendDailyVisitDigest() {
  const fs = getFirestoreClient_();
  const tz = Session.getScriptTimeZone();

  const since = new Date();
  since.setHours(since.getHours() - LOOKBACK_HOURS);

  const visits = queryVisitsSince_(fs, since);

  if (visits.length === 0 && !SEND_WHEN_EMPTY) {
    Logger.log('No visits in the last %s h — skipping email.', LOOKBACK_HOURS);
    return;
  }

  const subject = 'Portfolio visitors — ' + visits.length + ' in last ' +
    LOOKBACK_HOURS + 'h (' + Utilities.formatDate(new Date(), tz, 'MMM d') + ')';

  MailApp.sendEmail({
    to: NOTIFY_EMAIL,
    subject: subject,
    htmlBody: buildDigestHtml_(visits, since, tz),
  });

  Logger.log('Digest sent to %s — %s visits. Remaining mail quota: %s',
    NOTIFY_EMAIL, visits.length, MailApp.getRemainingDailyQuota());
}


/** Builds a FirestoreApp client from the service-account JSON in Script Properties. */
function getFirestoreClient_() {
  const raw = PropertiesService.getScriptProperties().getProperty('SERVICE_ACCOUNT_KEY');
  if (!raw) {
    throw new Error(
      'Missing Script Property "SERVICE_ACCOUNT_KEY". Paste your full ' +
      'service-account .json file content there (Project Settings > Script Properties).');
  }
  const sa = JSON.parse(raw); // JSON.parse decodes the private_key \n sequences correctly
  // Signature is exactly (email, key, projectId) — confirmed against the library source.
  return FirestoreApp.getFirestore(sa.client_email, sa.private_key, sa.project_id);
}


/**
 * Reads visits with visitedAt >= `since`, normalized to a flat shape.
 * Matches your app's schema: location is a NESTED map (location.city, etc.).
 */
function queryVisitsSince_(fs, since) {
  let docs;
  try {
    // A JS Date passed straight into Where is auto-encoded to a Firestore
    // timestamp. A single-field range filter needs no composite index.
    docs = fs.query(COLLECTION)
      .Where('visitedAt', '>=', since)
      .OrderBy('visitedAt', 'desc')
      .Execute();
  } catch (e) {
    // Safety net: if the range query ever fails, read all docs and filter in JS.
    Logger.log('Range query failed (%s) — falling back to full scan + JS filter.', e);
    docs = fs.query(COLLECTION).Execute();
  }

  return docs
    .map(normalizeVisit_)
    .filter(function (v) { return v.when && v.when >= since; }) // enforce window (covers fallback path too)
    .sort(function (a, b) { return b.when - a.when; });
}


/**
 * Turns a Firestore Document into a flat object, matching your app's schema
 * (location is a NESTED map). Shared by the digest and the instant alert.
 */
function normalizeVisit_(doc) {
  const d = doc.obj;            // doc.obj = fully UNWRAPPED plain object (not doc.fields)
  const loc = d.location || {}; // your app nests location under this key
  const when = d.visitedAt instanceof Date
    ? d.visitedAt
    : (d.visitedAt ? new Date(d.visitedAt) : null);
  return {
    id: String(doc.path || '').split('/').pop() || 'unknown', // Firestore doc id
    when: when,
    city: loc.city || 'Unknown',
    country: loc.country || 'Unknown',
    isp: loc.isp || 'Unknown',
    ip: loc.ip || 'Hidden',
    returning: d.isReturningVisitor === true,
    visitorId: d.visitorId || 'unknown',
    userAgent: d.userAgent || '',
  };
}


/** Renders the digest as an HTML email body. */
function buildDigestHtml_(visits, since, tz) {
  const total = visits.length;
  const newCount = visits.filter(function (v) { return !v.returning; }).length;
  const returningCount = total - newCount;
  const uniqueVisitors = (function () {
    const ids = {};
    visits.forEach(function (v) { ids[v.visitorId] = true; });
    return Object.keys(ids).length;
  })();

  const byCountry = {};
  visits.forEach(function (v) { byCountry[v.country] = (byCountry[v.country] || 0) + 1; });
  const topCountries = Object.keys(byCountry)
    .sort(function (a, b) { return byCountry[b] - byCountry[a]; })
    .slice(0, 5)
    .map(function (c) { return c + ' (' + byCountry[c] + ')'; })
    .join(', ') || '—';

  let rows = visits.map(function (v) {
    return '<tr>' +
      td_(Utilities.formatDate(v.when, tz, 'MMM d, HH:mm')) +
      td_(v.city) +
      td_(v.country) +
      td_(v.returning ? 'Returning' : 'New') +
      td_(v.isp) +
      td_(v.ip) +
      '</tr>';
  }).join('');

  if (!rows) {
    rows = '<tr><td colspan="6" style="padding:12px;color:#888;">No visits in this window.</td></tr>';
  }

  return '' +
    '<div style="font-family:Arial,Helvetica,sans-serif;max-width:680px;margin:auto;color:#222;">' +
      '<h2 style="margin:0 0 4px;">&#128075; Portfolio visitors</h2>' +
      '<p style="color:#666;margin:0 0 16px;">Last ' + LOOKBACK_HOURS + ' hours &middot; since ' +
        Utilities.formatDate(since, tz, 'MMM d, HH:mm') + '</p>' +
      '<div style="margin-bottom:16px;">' +
        stat_('Total visits', total) +
        stat_('New', newCount) +
        stat_('Returning', returningCount) +
        stat_('Unique', uniqueVisitors) +
      '</div>' +
      '<p style="margin:0 0 16px;"><b>Top locations:</b> ' + escapeHtml_(topCountries) + '</p>' +
      '<table style="border-collapse:collapse;width:100%;font-size:13px;">' +
        '<thead><tr style="background:#f4f4f5;text-align:left;">' +
          th_('Time') + th_('City') + th_('Country') + th_('Type') + th_('ISP') + th_('IP') +
        '</tr></thead>' +
        '<tbody>' + rows + '</tbody>' +
      '</table>' +
      '<p style="color:#aaa;font-size:11px;margin-top:18px;">' +
        'Sent automatically by your Apps Script digest &middot; project testing-a0f5d</p>' +
    '</div>';
}

function stat_(label, value) {
  return '<span style="display:inline-block;background:#f4f4f5;border-radius:10px;' +
    'padding:10px 16px;margin:0 8px 8px 0;min-width:80px;text-align:center;">' +
    '<span style="display:block;font-size:22px;font-weight:700;">' + value + '</span>' +
    '<span style="display:block;font-size:11px;color:#666;text-transform:uppercase;' +
    'letter-spacing:.04em;">' + label + '</span></span>';
}

function th_(t) {
  return '<th style="padding:8px 10px;border-bottom:2px solid #e4e4e7;">' + t + '</th>';
}

function td_(t) {
  return '<td style="padding:8px 10px;border-bottom:1px solid #eee;">' + escapeHtml_(t) + '</td>';
}

function escapeHtml_(s) {
  return String(s == null ? '' : s)
    .replace(/&/g, '&amp;')
    .replace(/</g, '&lt;')
    .replace(/>/g, '&gt;')
    .replace(/"/g, '&quot;')
    .replace(/'/g, '&#39;');
}


/* ============================================================================
 *  INSTANT (near-instant) NEW-VISITOR ALERT
 *  Point a SEPARATE time-driven trigger at this function on a "Minutes timer"
 *  (e.g. every 5 minutes). Each run alerts you about visits that arrived since
 *  the previous run. State is kept in Script Properties so you're never
 *  emailed about the same visit twice.
 * ==========================================================================*/

function sendInstantVisitorAlert() {
  if (!ALERT_ENABLED) return;

  const props = PropertiesService.getScriptProperties();
  const tz = Session.getScriptTimeZone();

  // First run ever: start watching from now so we don't email the whole
  // historical backlog of visits. Nothing is sent on this very first run.
  const lastRaw = props.getProperty(ALERT_LAST_SEEN_PROP);
  if (!lastRaw) {
    props.setProperty(ALERT_LAST_SEEN_PROP, String(Date.now()));
    props.setProperty(ALERT_SEEN_IDS_PROP, '[]');
    Logger.log('Instant alert initialized — watching from now (no backlog emailed).');
    return;
  }

  const lastSeenMs = Number(lastRaw);
  const since = new Date(lastSeenMs);

  // IDs we've already alerted on near the boundary, to avoid re-alerting the
  // newest doc (Firestore keeps microsecond precision; the library reads ms).
  let seenIds = [];
  try { seenIds = JSON.parse(props.getProperty(ALERT_SEEN_IDS_PROP) || '[]'); } catch (e) { seenIds = []; }
  const seenSet = {};
  seenIds.forEach(function (id) { seenSet[id] = true; });

  const fs = getFirestoreClient_();
  let docs;
  try {
    // Inclusive >= + ID dedup = never miss a visit, never double-send one.
    docs = fs.query(COLLECTION)
      .Where('visitedAt', '>=', since)
      .OrderBy('visitedAt', 'asc')
      .Execute();
  } catch (e) {
    Logger.log('Alert query failed (%s) — falling back to full scan + JS filter.', e);
    docs = fs.query(COLLECTION).Execute();
  }

  const fresh = docs
    .map(normalizeVisit_)
    .filter(function (v) { return v.when && v.when.getTime() >= lastSeenMs; })
    .filter(function (v) { return !seenSet[v.id]; });

  if (fresh.length === 0) return;

  // Advance the watermark + remember these IDs BEFORE filtering, so visits we
  // choose not to email about (returning/bots) are still never reconsidered.
  let maxMs = lastSeenMs;
  fresh.forEach(function (v) { if (v.when.getTime() > maxMs) maxMs = v.when.getTime(); });

  // Dedup safety: next run queries visitedAt >= maxMs (inclusive), so any doc
  // sitting exactly on the maxMs millisecond can re-appear and is only stopped
  // by being in the seen-id set. Keep ALL boundary-ms ids unconditionally, plus
  // a 100-entry recency buffer, so trimming can never cause a duplicate alert.
  const boundaryIds = fresh
    .filter(function (v) { return v.when.getTime() === maxMs; })
    .map(function (v) { return v.id; });
  const recentIds = seenIds.concat(fresh.map(function (v) { return v.id; }));
  const keptIds = recentIds.slice(Math.max(0, recentIds.length - 100));
  const trimmedIds = Array.from(new Set(boundaryIds.concat(keptIds)));
  props.setProperty(ALERT_LAST_SEEN_PROP, String(maxMs));
  props.setProperty(ALERT_SEEN_IDS_PROP, JSON.stringify(trimmedIds));

  // Decide which fresh visits actually warrant an email.
  let alertable = fresh;
  if (ALERT_ONLY_NEW_VISITORS) alertable = alertable.filter(function (v) { return !v.returning; });
  if (ALERT_SKIP_BOTS) alertable = alertable.filter(function (v) { return !isLikelyBot_(v.userAgent); });
  if (alertable.length === 0) return;

  const subject = alertable.length === 1
    ? '🔔 New visitor — ' + alertable[0].city + ', ' + alertable[0].country
    : '🔔 ' + alertable.length + ' new visitors on your portfolio';

  MailApp.sendEmail({ to: NOTIFY_EMAIL, subject: subject, htmlBody: buildAlertHtml_(alertable, tz) });
  Logger.log('Alert sent: %s new visitor(s). Remaining mail quota: %s',
    alertable.length, MailApp.getRemainingDailyQuota());
}


/** Renders the instant-alert email body (one card per new visitor). */
function buildAlertHtml_(visits, tz) {
  const cards = visits.map(function (v) {
    const badge = v.returning
      ? '<span style="font-size:11px;color:#a16207;background:#fef9c3;border-radius:6px;padding:2px 6px;">returning</span>'
      : '<span style="font-size:11px;color:#166534;background:#dcfce7;border-radius:6px;padding:2px 6px;">new</span>';
    return '' +
      '<div style="border:1px solid #e4e4e7;border-radius:12px;padding:16px;margin:0 0 12px;">' +
        '<div style="font-size:16px;font-weight:700;margin-bottom:6px;">' +
          '📍 ' + escapeHtml_(v.city) + ', ' + escapeHtml_(v.country) + ' ' + badge +
        '</div>' +
        row_('Time', Utilities.formatDate(v.when, tz, 'MMM d, HH:mm:ss')) +
        row_('ISP', v.isp) +
        row_('IP', v.ip) +
      '</div>';
  }).join('');

  return '' +
    '<div style="font-family:Arial,Helvetica,sans-serif;max-width:520px;margin:auto;color:#222;">' +
      '<h2 style="margin:0 0 12px;">🔔 ' +
        (visits.length === 1 ? 'New visitor!' : visits.length + ' new visitors!') + '</h2>' +
      cards +
      '<p style="color:#aaa;font-size:11px;margin-top:8px;">' +
        'Live alert from your Apps Script &middot; project testing-a0f5d</p>' +
    '</div>';
}

function row_(label, value) {
  return '<div style="font-size:13px;color:#444;margin:2px 0;">' +
    '<span style="color:#888;">' + label + ':</span> ' + escapeHtml_(value) + '</div>';
}

/** Cheap heuristic to skip obvious bots / crawlers / link-preview fetchers. */
function isLikelyBot_(userAgent) {
  const ua = String(userAgent || '').toLowerCase();
  if (!ua) return false;
  return /bot|crawl|spider|slurp|bingpreview|headless|lighthouse|pingdom|uptimerobot|facebookexternalhit|whatsapp|telegram|preview|monitor|scan/.test(ua);
}
