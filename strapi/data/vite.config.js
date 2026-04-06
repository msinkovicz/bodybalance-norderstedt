// strapi/vite.config.js
import { defineConfig } from 'vite';

export default defineConfig({
  server: {
    allowedHosts: [
      'staging.bodybalance-norderstedt.de',
      'bodybalance-norderstedt.de',
      'localhost'
    ],
  },
});
