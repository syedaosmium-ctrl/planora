# Planora

Your Time. Your Priorities. Your Progress.

A static web app (one `index.html`) that uses Supabase for sign-in and saving data.

## Files
- `index.html`   the whole app, with landing page, sign in / sign up and planner
- `schema.sql`   the one table Supabase needs
- `favicon.svg`  browser tab icon
- `vercel.json`  basic security headers for Vercel
- `.gitignore`

## 1. Supabase (once)
1. SQL Editor -> New query -> paste `schema.sql` -> Run.
2. Authentication -> Sign In / Providers -> Email: on. Set minimum password length to 8.
3. For quick testing you may turn "Confirm email" off. Turn it back on for real use.

## 2. Deploy on Vercel
Option A (GitHub): push this folder to a GitHub repo, then vercel.com/new -> Import.
Framework preset: Other. Leave build command and output directory empty. Deploy.

Option B (CLI): inside this folder run `npx vercel --prod`.

## 3. After the first deploy
In Supabase -> Authentication -> URL Configuration:
- Site URL: your Vercel address, e.g. https://your-project.vercel.app
- Redirect URLs: add the same address (add your custom domain too, if you use one).
Confirmation and password-reset emails return to these addresses.

## 4. Test
Sign up, add a to-do, then check Table Editor -> planora_state for your row.
Sign in on another device to confirm your data syncs.

## Keys
`index.html` contains only the project URL and the publishable key, which are safe in a browser.
Never put the secret key or the JWT secret in this folder or in GitHub.
To change the project, edit `SB_URL` and `SB_KEY` near the end of `index.html`.
