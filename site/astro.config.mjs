import { defineConfig } from 'astro/config';

// Le site est publié sur https://rugiserl.github.io/cours/
export default defineConfig({
  site: 'https://rugiserl.github.io',
  base: '/cours',
  trailingSlash: 'always',
});
