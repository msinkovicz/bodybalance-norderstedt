// strapi/vite.config.js
const { mergeConfig } = require('vite');

module.exports = (config) => {
  // Important: always return the modified config
  return mergeConfig(config, {
    server: {
      allowedHosts: true, // Wir erlauben für Staging alle Hosts
    },
  });
};
