/** @type {import('tailwindcss').Config} */
export default {
  content: ['./src/**/*.{astro,html,js,jsx,md,mdx,svelte,ts,tsx,vue}'],
  theme: {
    extend: {
      colors: {
        bone:    '#F4F1EB',
        paper:   '#FBF9F4',
        ink:     '#14110D',
        graphite:'#3A352E',
        muted:   '#8B847A',
        rule:    '#1F1B16',
        sienna:  '#B85C1F',
        siennaDeep:'#7A3A10',
      },
      fontFamily: {
        display: ['"Bricolage Grotesque"', 'system-ui', 'sans-serif'],
        sans:    ['"DM Sans"', 'system-ui', 'sans-serif'],
        mono:    ['"JetBrains Mono"', 'ui-monospace', 'monospace'],
      },
    },
  },
  plugins: [],
};
