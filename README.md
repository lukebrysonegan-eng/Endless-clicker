# Deep Bore

An endless drilling clicker game in a single HTML file.

Click or hold anywhere to drill, hire rigs, buy one-time Workshop upgrades, and bore through Earth's real layers into rock that never ends. Cap the bore to collect core samples that boost every future run.

## Play

Open `docs/index.html` in any browser. Progress saves in your browser.

## Install it like an app

Deep Bore installs from the web, so it isn't in the App Store. Once installed it opens full-screen from its own icon and plays without internet.

- **iPhone or iPad:** open https://lukebrysonegan-eng.github.io/Endless-clicker/ in Safari, tap the Share button, then **Add to Home Screen**.
- **Android:** open the link in Chrome, tap the ⋮ menu, then **Install app** or **Add to Home screen**.
- **Computer (Chrome or Edge):** open the link and click the install icon at the right end of the address bar.

## Editing the game

`index.html` is the game source. After changing it, run `python3 tools/build.py` to rebuild `docs/`, which is what the website serves.

## Accounts and leaderboard (website and itch.io)

Players can make an account with a username and password to keep their game on every device and to appear on the top-100 leaderboard. Playing without an account still works. The Claude version uses Claude accounts instead and needs none of this.

The website needs a free [Supabase](https://supabase.com) project before accounts switch on. Until then the Sign in button and the leaderboard stay hidden.

1. Create a project at supabase.com.
2. Open **SQL Editor**, paste the contents of `supabase/setup.sql`, and click **Run**.
3. Open **Authentication → Sign In / Providers → Email** and turn **off** "Confirm email". Usernames are turned into made-up email addresses, so no email can ever be confirmed.
4. Open **Project Settings → API** and copy the **Project URL** and the **anon public** key.
5. Put them in `index.html` at `const ONLINE = { url: "", key: "" };`, then run `python3 tools/build.py`.

Passwords can't be reset, because accounts have no real email address. Scores are sent by the player's own browser, so a determined player could fake one; delete bad rows from the `scores` table in Supabase.
