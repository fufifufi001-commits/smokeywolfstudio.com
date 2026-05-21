# Smokey Wolf Studio — Website

Static site for **smokeywolfstudio.com**, built with Astro + Tailwind, deployed to GitHub Pages.

## Local

```
npm install
npm run dev
```

Open http://localhost:4321.

## Build

```
npm run build
```

Output is in `dist/`. The CNAME file in `public/` ships with the build, so GitHub Pages keeps the custom domain.

## Notes

- `astro.config.mjs` sets `inlineStylesheets: 'always'` — required for GitHub Pages to avoid 404s on `@`-prefixed CSS asset paths (lesson from the AestheticPhoneSQ project).
- Fonts loaded from Google Fonts (Cormorant Garamond + JetBrains Mono).
- All atmosphere (smoke, grain, vignette) is pure CSS + SVG — no JS animation libs.
