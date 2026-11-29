# Inner Weather — private cloud journal

A static web app that uses Supabase Auth and a Postgres table protected by Row Level Security (RLS).

## Privacy model

- The website files live in this GitHub repository.
- Journal entries are stored in your Supabase database, not in GitHub.
- The SQL setup scopes each row to the signed-in Supabase user.
- The browser uses only the Supabase Project URL and Publishable key. Never put a Supabase Secret key or legacy `service_role` key in this repository.
- GitHub Pages sites are public. On GitHub Free, the repository used for Pages must be public. Do not commit journal exports, passwords, secret keys, screenshots of private entries, or other personal data.

## 1. Configure Supabase

1. In your Supabase project, open **SQL Editor** and run all of `supabase-schema.sql`.
2. Open **Project Settings → API Keys** (or the project's **Connect** dialog) and copy the **Project URL** and **Publishable key** (`sb_publishable_...`). A legacy `anon` key is also supported.
3. Edit `config.js` and replace the two placeholder strings with those values.
4. Never use a Secret key (`sb_secret_...`) or legacy `service_role` key in `config.js`.

## 2. Create the one permitted journal account

1. In Supabase, open **Authentication → Users**.
2. Use **Add user / Invite user** to invite your own email address.
3. Complete the invitation from your inbox.
4. Keep public sign-ups disabled. The app requests magic links only for existing users (`shouldCreateUser: false`).

## 3. Publish with GitHub Pages

1. Create a GitHub repository named `inner-weather`.
2. For GitHub Free, set it to **Public** to use GitHub Pages. The source code will be public; the journal data remains in Supabase and is protected by authentication and RLS when configured correctly.
3. Upload the contents of this folder to the repository root. `index.html`, `config.js`, and `supabase-schema.sql` must be in the root, not nested in another folder.
4. In the repository, open **Settings → Pages**.
5. Under **Build and deployment**, select **Deploy from a branch**; choose branch `main` and folder `/(root)`, then Save.
6. Wait for GitHub Pages to publish the site. The URL will look like `https://YOUR-GITHUB-USERNAME.github.io/inner-weather/`.

## 4. Allow the website URL in Supabase Auth

1. In Supabase, open **Authentication → URL Configuration**.
2. Set **Site URL** to the exact GitHub Pages URL, including `/inner-weather/`.
3. Add this to **Redirect URLs**, replacing `YOUR-GITHUB-USERNAME`:
   `https://YOUR-GITHUB-USERNAME.github.io/inner-weather/**`
4. For local testing, also add `http://127.0.0.1:8765/**` if needed.

## 5. Sign in and use it

1. Open the GitHub Pages URL.
2. Enter the invited email address and request a magic link.
3. Open the email link on the device where you want to sign in.
4. Bookmark the URL on your Mac, iPhone, and iPad; sign in using the same account on each device.

The app syncs on save, on load, and when the page regains focus. It requires an internet connection. Export a backup periodically; JSON backups are not encrypted, so store them privately.

## Notes

- This is a personal journaling tool, not a clinical record system, crisis service, or medical device.
- It is not end-to-end encrypted. Supabase operates the cloud database, so avoid recording information you would not be comfortable storing with a third-party service.
- GitHub Pages serves the website publicly. Do not put private journal entries in the repository.
