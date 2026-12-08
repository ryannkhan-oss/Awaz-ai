# AWAZ AI live admin demo — deployment checklist

The GitHub Pages changes are committed, but the live shared inbox is not active until the Worker and D1 database are deployed and configured. Do not present it as live before completing this checklist.

## 1. Create the D1 database

In Cloudflare Dashboard → Workers & Pages → D1 SQL Database, create a database named `awaz-safety`. Open its Console and run the complete contents of `cloudflare/schema.sql`.

## 2. Deploy the Worker

Create a Cloudflare Worker named `awaz-safety-api`. Paste the contents of `cloudflare/worker.js` into its editor and deploy.

In Worker Settings → Bindings, add a D1 database binding:
- Variable name: `DB`
- Database: `awaz-safety`

Add these Worker variables:
- `ALLOWED_ORIGIN` = `https://ryannkhan-oss.github.io`
- `ACCESS_TEAM_DOMAIN` = your Cloudflare Access team issuer, e.g. `https://YOUR-TEAM.cloudflareaccess.com`
- `ACCESS_AUD` = the Application Audience (AUD) tag shown in your Cloudflare Access application
- `ADMIN_EMAILS` = comma-separated email addresses permitted to administer AWAZ, e.g. `admin1@example.com,admin2@example.com`

Use exact values from your Cloudflare account. Do not put secrets or administrator tokens in GitHub files.

## 3. Protect the admin API

In Cloudflare Zero Trust → Access → Applications, create a Self-hosted application for the Worker hostname and path `/api/admin/*`. Add an Allow policy for the administrator email addresses. Use the same team issuer and audience configured above. The Worker independently verifies the Access JWT signature, issuer, audience, expiry and email allowlist before any admin API action.

The public admin HTML page can load, but its private inbox and controls must remain inaccessible without an approved Access session.

## 4. Set the Worker URL in the two frontend files

Replace `https://YOUR-AWAZ-WORKER.workers.dev` with the actual deployed Worker URL in:
- `awaz-sync.js`
- `admin.html`

Commit both changes to the default branch. GitHub Pages will then publish the user app and `/admin.html`.

## 5. Test with two browser tabs/devices

1. Open the normal AWAZ AI GitHub Pages URL.
2. Submit a non-emergency community report with a location selected.
3. Open `/admin.html` and complete Cloudflare Access sign-in with an allowlisted admin email.
4. The report should appear under Pending within the next refresh (12 seconds).
5. Approve it. It should disappear from Pending and appear in Approved.
6. Return to the user app. The approved report should synchronize into the safety map (up to 20 seconds).
7. Test a second approved admin email to verify multiple-admin access.

## Safety and privacy notes

- Community reports are pending until approved. Emergency SOS is a separate path and is never held for community-report review.
- The app transmits a coarse grid cell, report category/severity/time and a SHA-256 pseudonymous token for rate limiting. SHA-256 is hashing, not encryption or proof of anonymity.
- The current emergency endpoint records an alert in the admin inbox; it does not contact police, rescue services, or trusted contacts automatically. Do not claim that it does.
- Map cells are approximate and must not be described as a reporter's exact location.
- Do not use fake or simulated reports in a live safety claim. Clearly label any exhibition test submissions as demonstrations.
- Public OSM map tiles and Leaflet require internet access; this admin dashboard is an online demonstration, not an offline admin console.
