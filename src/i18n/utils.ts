import { strings, type Lang } from './strings';

export function getLang(currentLocale: string | undefined, pathname?: string): Lang {
  if (currentLocale === 'en') return 'en';
  if (currentLocale === 'tr') return 'tr';
  if (pathname && pathname.startsWith('/en')) return 'en';
  return 'tr';
}

export function t(lang: Lang) {
  return strings[lang];
}

// TR default has no prefix, EN is under /en
export function localePath(path: string, lang: Lang): string {
  const clean = path.startsWith('/') ? path : `/${path}`;
  if (lang === 'tr') return clean;
  if (clean === '/') return '/en/';
  return `/en${clean}`;
}

// Swap current path between TR/EN for the language switcher
export function altPath(pathname: string, current: Lang): { href: string; lang: Lang } {
  const target: Lang = current === 'tr' ? 'en' : 'tr';
  let normalized = pathname.endsWith('/') && pathname !== '/' ? pathname.slice(0, -1) : pathname;
  if (current === 'tr') {
    if (normalized === '/') return { href: '/en/', lang: 'en' };
    return { href: `/en${normalized}`, lang: 'en' };
  }
  // current === 'en'
  if (normalized === '/en' || normalized === '/en/') return { href: '/', lang: 'tr' };
  return { href: normalized.replace(/^\/en/, '') || '/', lang: 'tr' };
}
