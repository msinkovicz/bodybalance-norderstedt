// strapi/vite.config.js
import { defineConfig } from 'vite';

export default defineConfig({
  server: {
    allowedHosts: true, // Erlaubt JEDEN Host-Header 
  },
});
