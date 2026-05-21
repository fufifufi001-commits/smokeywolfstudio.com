import { defineConfig } from 'astro/config';
import tailwind from '@astrojs/tailwind';
import sitemap from '@astrojs/sitemap';

export default defineConfig({
  site: 'https://smokeywolfstudio.com',
  integrations: [tailwind(), sitemap()],
  i18n: {
    defaultLocale: 'tr',
    locales: ['tr', 'en'],
    routing: {
      prefixDefaultLocale: false,
    },
  },
  build: {
    // KRITIK: GitHub Pages, @ iceren CSS dosyalarinda 404 veriyor.
    // Inline yaparak bunu onluyoruz (AestheticPhoneSQ projesinden ogrenildi).
    inlineStylesheets: 'always',
  },
});
