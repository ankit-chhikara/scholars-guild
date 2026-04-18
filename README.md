# 📜 The Scholar's Guild — Deploy Guide

Get a shareable link for your group in ~10 minutes. No coding needed.

---

## Step 1 — Set Up Supabase (free database)

1. Go to **https://supabase.com** → Sign up (free)
2. Click **New Project** → give it a name (e.g. `scholars-guild`) → set a password → Create
3. Wait ~1 minute for the project to spin up
4. Go to **SQL Editor** (left sidebar) → **New Query**
5. Open `SETUP.sql` from this folder, copy everything, paste it in, click **Run**
   - You should see "Success. No rows returned"
6. Go to **Settings → API**
7. Copy:
   - **Project URL** → looks like `https://abcdefgh.supabase.co`
   - **anon public** key → long string starting with `eyJ...`

---

## Step 2 — Add Your Keys to index.html

Open `index.html` in any text editor (Notepad, VS Code, etc.)

Find these two lines near the top:

```js
const SUPABASE_URL = "YOUR_SUPABASE_URL";
const SUPABASE_ANON_KEY = "YOUR_SUPABASE_ANON_KEY";
```

Replace them with your values:

```js
const SUPABASE_URL = "https://abcdefgh.supabase.co";
const SUPABASE_ANON_KEY = "eyJhbGciOiJIUzI1NiIsInR5cCI6Ikp...";
```

Save the file.

---

## Step 3 — Deploy to GitHub + Vercel (free hosting)

### On GitHub:
1. Go to **https://github.com** → Sign in (or sign up free)
2. Click **+** → **New repository** → name it `scholars-guild` → Public → Create
3. Click **uploading an existing file** → drag in `index.html` and `SETUP.sql` → Commit

### On Vercel:
1. Go to **https://vercel.com** → Sign in with GitHub
2. Click **Add New → Project**
3. Find your `scholars-guild` repo → click **Import**
4. Leave all settings as default → click **Deploy**
5. Wait ~30 seconds → you'll get a URL like:

```
https://scholars-guild-xyz.vercel.app
```

**Share this link with your group. Everyone's data syncs live!** 🎉

---

## How It Works

- Each person opens the link and joins with their name + field
- Study sessions are logged and stored in Supabase
- The League tab shows a live leaderboard for everyone
- Players auto-resume their profile on return visits (stored in browser)
- Switching players is possible from the Home tab

---

## Questions?

- Data is stored in your Supabase project (you own it, it's free up to 500MB)
- Vercel hosting is free for personal projects
- The anon key is safe to expose in frontend code — Supabase RLS policies protect the data
