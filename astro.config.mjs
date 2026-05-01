import { defineConfig } from 'astro/config';
import sitemap from '@astrojs/sitemap';

export default defineConfig({
  site: 'https://yesyescabs.com',
  output: 'static',
  image: {
    // Use sharp for image optimization (already installed via sharp-cli)
    // These are global defaults — individual <Image /> / <Picture /> props override them
    defaultFormat: 'webp',
    quality: 80,
  },
  integrations: [
    sitemap({
      changefreq: 'weekly',
      priority: 0.7,
    }),
  ],
});