import { defineConfig } from 'astro/config';
import react from '@astrojs/react';

export default defineConfig({
  site: 'https://msancl.github.io',
  base: '/atlas-studio',
  integrations: [react()],
});