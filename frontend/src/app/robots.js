export default function robots() {
  return {
    rules: {
      userAgent: '*',
      allow: '/',
      disallow: ['/impressum', '/datenschutz'],
    },
    sitemap: 'https://bodybalance-norderstedt.de/sitemap.xml',
  };
}