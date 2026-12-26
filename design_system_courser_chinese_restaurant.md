# Design System: Courser Chinese Restaurant (Tsilivi, Zakynthos)

*Derived from reference asset `8406999.jpg` and `Fonts.txt`.*

---

## 1. Visual Direction & Atmosphere
* **Aesthetic:** Warm, approachable, modern flat-design Asian dining. It avoids dark, heavy, or overly formal templates in favor of a sunlit, festive, and family-friendly palette that fits a relaxed Greek island evening in Tsilivi.
* **Key Signature:** A **framed-canvas layout**—rich terracotta-red outer framing paired with a warm parchment-cream interior, accented by flat geometric Asian motifs (hanging lanterns, stylized clouds, and scalloped waves) and high-contrast, dark-wood food photography.

---

## 2. Color Palette

| Role | Token Name | Hex Code | Usage |
| :--- | :--- | :--- | :--- |
| **Primary Brand / Frame** | `--color-terracotta` | `#9D3F3E` | Outer page/section frames, primary CTA buttons, double photo borders, active tabs |
| **Canvas Background** | `--color-cream` | `#FFF0D6` | Main page background, card surfaces, inner framed sections |
| **Primary Text / Ink** | `--color-maroon` | `#5B1D1A` | All headings, body copy, logo mark, social icon circles |
| **Accent Gold / Clouds** | `--color-apricot` | `#FFBE6B` | Decorative cloud motifs, lantern caps/tassels, subtle badges, hover highlights |
| **Soft Accent / Waves** | `--color-coral` | `#E5807D` | Scalloped wave motifs, lantern highlights, secondary decorative accents |
| **Secondary Card Surface** | `--color-cream-light` | `#FFF8EB` | Elevated cards (menu items, review cards, reservation inputs) |
| **Fine Line / String** | `--color-ink-dark` | `#1A1412` | Thin `1px`–`1.5px` vertical lantern strings |

### Contrast & Accessibility Notes
* Always pair **Deep Maroon (`#5B1D1A`)** text on **Warm Cream (`#FFF0D6`)** or **Light Cream (`#FFF8EB`)** for crisp readability.
* On **Terracotta (`#9D3F3E`)** buttons or banners, use **Warm Cream (`#FFF0D6`)** or pure white (`#FFFFFF`) text.
* Keep **Apricot (`#FFBE6B`)** and **Coral (`#E5807D`)** strictly for decorative illustrations, borders, and badges—never for body text.

---

## 3. Typography

Both fonts are available on Google Fonts:

```html
<link href="https://fonts.googleapis.com/css2?family=Kaushan+Script&family=Montserrat:wght@400;500;600;700&display=swap" rel="stylesheet">
```

### Type Scale & Hierarchy
* **Display / Hero Headings:** `Kaushan Script`, cursive
  * *Usage:* Hero headline, section titles, brand wordmark (`Courser`).
  * *Style:* Warm, brush-lettered feel with generous line-height (`1.15`). Never use all-caps.
  * *Sizes:* Hero `clamp(2.5rem, 5vw, 4.25rem)`, Section Titles `clamp(2rem, 3.5vw, 3rem)`.
* **Subheadings, Navigation & Body:** `Montserrat`, sans-serif
  * *Usage:* Taglines, navigation links, menu descriptions, prices, buttons, and forms.
  * *Weights:* `400` (body/taglines), `500` (nav/labels), `600`–`700` (buttons, prices, category pills).
  * *Letter-spacing:* Slightly open (`0.02em`–`0.05em`) on taglines and uppercase eyebrow labels.

---

## 4. Layout & Framing System

* **Framed Canvas Shell:** Wrap the hero section (or entire page on desktop) in a thick `#9D3F3E` outer frame (`padding: 24px` to `48px` on desktop, `12px` on mobile) revealing the `#FFF0D6` inner canvas.
* **Asymmetric Hero Split:**
  * **Left Column (40–45%):** Featured dish photo inside a rounded-square double-bordered frame.
  * **Right Column (55–60%):** Centered `Kaushan Script` headline, `Montserrat` tagline, primary CTA buttons (`View Menu`, `Book a Table`), and circular maroon social/WhatsApp icons.
* **Generous Whitespace:** Maintain open cream breathing room around typography so the flat decorative vectors never crowd the text.

---

## 5. Photography & Imagery Treatment

* **Container Shape:** Rounded square (`border-radius: 36px` / `2.25rem`) with a **double-line frame** (`4px solid #9D3F3E` outer ring, `3px` gap in `#FFF0D6`, and `2px solid #9D3F3E` inner ring).
* **Photo Mood:** High-angle, warm-lit food photography on dark rustic wood surfaces. The dark wood creates rich contrast against the bright `#FFF0D6` cream canvas.
* **Logo Mark:** Simple flat silhouette of a noodle bowl with chopsticks in `#5B1D1A` paired with the `Kaushan Script` wordmark.

---

## 6. Decorative Motifs (Flat Vector Accents)

Use lightweight inline SVGs positioned at edges and section dividers (hidden or scaled down on small mobile screens to prevent clutter):
1. **Hanging Paper Lanterns:** Positioned at the top edge of the hero and footer, suspended at staggered heights by thin vertical lines (`#1A1412`), colored in `#9D3F3E` and `#E5807D` with `#FFBE6B` caps and vertical tassels.
2. **Stylized Asian Clouds:** Rounded pill-stacked geometric clouds in `#FFBE6B` floating softly behind or beside content blocks.
3. **Scalloped Waves:** Small clusters of layered `#E5807D` half-circles anchored along the bottom edge of sections.

---

## 7. UI Components

* **Primary Button:** Solid `#9D3F3E` background, `#FFF0D6` text, `Montserrat` SemiBold, `rounded-full` (`9999px`), subtle darken to `#7E2E2D` on hover.
* **Secondary Button:** Transparent background, `2px solid #5B1D1A` border, `#5B1D1A` text, `rounded-full`, fills with `#5B1D1A` and `#FFF0D6` text on hover.
* **Menu Cards:** `#FFF8EB` background, `1.5px solid rgba(157, 63, 62, 0.2)` border, `rounded-3xl`, dish title in `Montserrat` Bold (`#5B1D1A`), price in `#9D3F3E`.
* **Dietary Badges:** Soft pill tags (`V`, `VG`, `GF`, `Spicy`) using muted warm tones that harmonize with `#FFF0D6`.
* **Social / Contact Icons:** `36px × 36px` solid `#5B1D1A` circles with `#FFF0D6` vector icons inside.

---

## 8. Tailwind CSS Config Snippet

```js
tailwind.config = {
  theme: {
    extend: {
      colors: {
        terracotta: '#9D3F3E',
        terracottaDark: '#7E2E2D',
        cream: '#FFF0D6',
        creamLight: '#FFF8EB',
        maroon: '#5B1D1A',
        apricot: '#FFBE6B',
        coral: '#E5807D',
      },
      fontFamily: {
        script: ['"Kaushan Script"', 'cursive'],
        sans: ['"Montserrat"', 'system-ui', 'sans-serif'],
      },
    },
  },
};
```