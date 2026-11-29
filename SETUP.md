# Inner Weather — deployment and privacy setup

This repository contains the static website for your personal journal. The website code is public; journal entries live in the Supabase database and are protected with Row Level Security (RLS).

## Supabase project

- Project region: South Asia (Mumbai), `ap-south-1`
- Project URL: `https://tmdhmgjfvnpwwdbwjgkm.supabase.co`
- Browser key: use only the Supabase Publishable key in `config.js`
- Database table: `public.mood_entries`

Never put a Supabase Secret key, legacy `service_role` key, database password, email password, journal export, or private journal content in this repository.

## 1. Database

The SQL in `supabase-schema.sql` creates `public.mood_entries`, enables RLS, and creates policies that bind every read/write/delete to the authenticated user's `auth.uid()`.

It has already been run in the Supabase SQL Editor. Do not rerun it unless you intend to recreate the named policies.

## 2. Authentication

Public sign-ups should remain disabled.

1. In Supabase, open **Authentication → Users**.
2. Choose **Invite user** (or **Add user**) and invite your own email address.
3. Complete the invitation from your inbox.
4. The website uses passwordless email OTP/magic-link login with `shouldCreateUser: false`, so an existing invited account is required.

## 3. GitHub Pages

Repository: [rishabmanojgupta-psy/inner-weather](https://github.com/rishabmanojgupta-psy/inner-weather)

Website URL:

`https://rishabmanojgupta-psy.github.io/inner-weather/`

To publish:

1. Open the repository **Settings → Pages**.
2. Under **Build and deployment**, choose **Deploy from a branch**.
3. Select branch **main** and folder **/(root)**.
4. Save and wait for GitHub Pages to finish publishing.

The `.nojekyll` file tells GitHub Pages to serve this as a plain static site.

## 4. Supabase redirect allow-list

After GitHub Pages has published the site, open Supabase **Authentication → URL Configuration**.

Set **Site URL** to:

`https://rishabmanojgupta-psy.github.io/inner-weather/`

Add this Redirect URL:

`https://rishabmanojgupta-psy.github.io/inner-weather/**`

The trailing slash and repository path matter. The app sends the current page URL as the magic-link redirect destination.

## 5. Sign in and verify

1. Open the website URL above.
2. Enter the email address you invited.
3. Request a sign-in link and open it on the device where you want to use the journal.
4. Save a harmless test entry (for example, Mood 5, Energy 5, Inner load 5, with no private notes).
5. Refresh the page and confirm the test entry remains.
6. Sign in on another device using the same email and confirm the same test entry appears.
7. Delete the test entry when finished.

Do not enter sensitive journal material until sign-in, saving, reloading, cross-device access, and deletion have been tested.

## Data and privacy notes

- Journal entries are not stored in GitHub; they are stored in Supabase.
- The Supabase Publishable key is intended for browser use. It is not a secret; RLS is the data-protection boundary.
- This app is not end-to-end encrypted. Avoid storing details you would not be comfortable placing in a third-party cloud service.
- Exported JSON backups are not encrypted. Store them in a private location.
- GitHub Pages is public hosting. Never commit journal data or private credentials.
- The app is a journaling aid, not a clinical record system, medical device, or crisis service.
