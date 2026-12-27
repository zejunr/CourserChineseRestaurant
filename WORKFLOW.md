# Courser Chinese Restaurant Website — Workflow Guide

Quick reference for previewing, editing, and publishing the website.

- **Live site:** https://zejunr.github.io/courser_chinese_restaurant/
- **Repository:** https://github.com/zejunr/courser_chinese_restaurant
- **Deploy status (Actions):** https://github.com/zejunr/courser_chinese_restaurant/actions
- **Pages settings:** https://github.com/zejunr/courser_chinese_restaurant/settings/pages

---

## 1. Preview Locally

Open PowerShell in `C:\Users\zejun\Documents\Courser_website` and run:

```powershell
.\preview
```

- Starts a local server at **http://localhost:8000/** and automatically opens it in your browser.
- Press **`Ctrl + C`** in the terminal when you're done to stop the server.
- Optional flags:
  - `.\preview 3000` — use a different port (e.g. `http://localhost:3000/`)
  - `.\preview -NoOpen` — start the server without opening the browser

---

## 2. Publish Updates to GitHub Pages

After checking your edits locally, run:

```powershell
.\publish "Short description of your change"
```

Or simply `.\publish` to use an automatic timestamped commit message.

**What `.\publish` does automatically:**
1. Validates JavaScript syntax in `index.html` and checks that every photo in `storyPhotos` exists.
2. Shows a summary of modified/new files.
3. Commits all changes and pushes `main` to GitHub.
4. Triggers the **Deploy to GitHub Pages** workflow (`.github/workflows/pages.yml`), which publishes only `index.html`, `.nojekyll`, and `images/` to the live site within ~30–60 seconds.

To preview what would be committed/pushed without making changes:

```powershell
.\publish -DryRun
```

---

## 3. Common Content Edits (all in `index.html`)

Everything lives at the top of `index.html` inside the first `<script>` block. Every translated text array follows the order **`[English, Greek, Chinese]`**.

### A. Opening Hours & Seasonal Status (`const restaurant`)
Update `hours` and `seasonNote` when opening or closing for the season:
- `hours`: e.g. `["Open daily 17:00 – 23:00", "Ανοιχτά καθημερινά 17:00 – 23:00", "每日营业 17:00 – 23:00"]`
- `seasonNote`: short note shown under Opening Hours in EN / EL / ZH.
- Contact links (`facebook`, `tripadvisor`, `phone`, `maps`) are in the same `restaurant` object.

### B. Menu Dishes & Descriptions (`const dishes`)
Each dish entry has:
- `group`: category ID (e.g. `"starters"`, `"chicken"`, `"beef"`, `"noodles"`, `"sushi"`)
- `code`: menu number or letter (`"55"`, `"A"`, or `""`)
- `name`: `["English", "Greek", "Chinese"]`
- `tags`: `[]`, `["s"]` (spicy), `["v"]` (vegetarian), `["vg"]` (vegan), `["gf"]` (gluten-free)
- `description` *(optional)*: `["English", "Greek", "Chinese"]`

Category names live in `const groups`, and category-level notes (e.g. Sizzling Satay, Noodles, Kids’ Menu, Special Menu) live in `const groupNotes`.

### C. "Our Story" Photo Carousel (`const storyPhotos`)
1. Save your photo (ideally `~1600px` wide JPG for fast mobile loading) inside the `images/` folder.
2. Add or edit an entry in `const storyPhotos` with `src`, `alt` (`[EN, EL, ZH]`), and `caption` (`[EN, EL, ZH]`).
3. Photos appear in the order listed; left/right preview cards and controls update automatically.

### D. Guest Reviews (`const guestReviews`)
Add a new entry with `author`, `date` (`YYYY-MM-DD`), `rating` (`5`), `source` (`"Google"` or `"Tripadvisor"`), `url`, `en`, `el`, and `zh`. The 4 newest five-star reviews display automatically.

---

## 4. Recommended Routine

1. Make your edits in `index.html` (and add any photos to `images/`).
2. Run `.\preview` and check desktop + mobile views in **EN**, **ΕΛ**, and **中文**.
3. Press `Ctrl + C` to stop the preview server.
4. Run `.\publish "Describe your update"`.
5. Confirm the green checkmark in **GitHub Actions** and refresh the live site.
