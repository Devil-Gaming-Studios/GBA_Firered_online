# GBA Web Player

A static, in-browser Game Boy Advance player (EmulatorJS / mGBA core). It hosts **no ROMs** — you load your own legally owned `.gba` file, which stays on your device.

## Host on GitHub Pages
1. Push this repo to GitHub.
2. Repo **Settings → Pages → Build and deployment**: Source = *Deploy from a branch*, Branch = `main`, folder = `/ (root)`.
3. Open `https://<your-username>.github.io/<repo-name>/`.

## Run locally
```
python3 -m http.server 8000
```
Then open http://localhost:8000.

## Notes
- Do not commit ROMs (`.gitignore` blocks them).
- Saves are stored in the browser (IndexedDB) per site.

## Bundling your own game
Put your own game (one you have the rights to distribute) in the repo root as `rom.zip` or `rom.gba`; the page loads it automatically. If neither exists, it shows the ROM picker.
