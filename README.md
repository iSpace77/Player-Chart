# Team Rating

A shared tier list for ranking Discord players from **Tier 1 (best)** to **Terrorist (worst)**.

## Features

- 10 tiers + unranked pool
- Drag and drop players between tiers (editors only)
- Add players with optional Discord tag and notes
- **View link** — read-only for everyone
- **Edit link** — secret URL for collaborators who can change the chart
- Dark theme
- Auto-save when editing

## Quick start (local)

```bash
npm install
npm run dev
```

Open [http://localhost:5173](http://localhost:5173), create a chart, and copy your links.

---

## Free online hosting (no PC needed)

You can host this **for free** so Discord friends can open links anytime. Two free services work together:

| Service | Free tier | What it does |
|---------|-----------|--------------|
| [Supabase](https://supabase.com) | Free forever | Saves your charts in the cloud |
| [Render](https://render.com) | Free forever | Runs the website 24/7 |

**Honest note about free:** Render’s free plan **sleeps after ~15 minutes** with no visitors. The first person to open the link after that waits ~30–60 seconds while it wakes up. After that it’s fast. Supabase stays online always.

### Step 1 — Supabase (free database)

1. Go to [supabase.com](https://supabase.com) and create a free account
2. **New project** → pick a name and password → wait for it to finish
3. Open **SQL Editor** → **New query**
4. Paste everything from `supabase/schema.sql` and click **Run**
5. Go to **Project Settings → API** and copy:
   - **Project URL** → this is `SUPABASE_URL`
   - **service_role** key (under Secret keys) → this is `SUPABASE_SERVICE_KEY`  
     ⚠️ Never share the service_role key publicly or put it in Discord

### Step 2 — GitHub

1. Create a free [GitHub](https://github.com) account if you don’t have one
2. Create a new repository (e.g. `team-rating`)
3. Upload this project folder to the repo

### Step 3 — Render (free hosting)

1. Go to [render.com](https://render.com) and sign up (GitHub login works)
2. **New → Blueprint** (or **New Web Service** if Blueprint isn’t shown)
3. Connect your GitHub repo
4. Render should detect `render.yaml` automatically
5. When asked for environment variables, add:
   - `SUPABASE_URL` = your Supabase project URL
   - `SUPABASE_SERVICE_KEY` = your Supabase service_role key
6. Click **Deploy** and wait ~5 minutes
7. Render gives you a URL like `https://team-rating-xxxx.onrender.com`

### Step 4 — Share links

1. Open your **Render URL** (not localhost)
2. Create a chart (or open your existing one if you migrated)
3. Copy the **view link** and post it in Discord
4. Keep the **edit link** private

Links from your Render URL work for everyone, even when your PC is off.

---

## Temporary sharing (PC must stay on)

```bash
npm run share
```

Copy the `trycloudflare.com` URL from the terminal. This stops working when you close the terminal or shut down your PC.

---

## Environment variables

| Variable | Required | Description |
|----------|----------|-------------|
| `SUPABASE_URL` | For cloud deploy | Supabase project URL |
| `SUPABASE_SERVICE_KEY` | For cloud deploy | Supabase service role key (server only) |
| `NODE_ENV` | Auto on Render | Set to `production` |
| `PORT` | Auto on Render | Server port (default 3001) |

Copy `.env.example` to `.env` for local testing with Supabase.

---

## How it works

- Creating a chart generates a short ID and a long random edit key
- The edit key in the URL proves you can edit — no accounts needed
- Viewers without the key can see the chart but cannot drag, add, or delete
- With Supabase configured, charts are stored in the cloud and survive restarts
