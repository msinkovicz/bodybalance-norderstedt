/** @type {import('next').NextConfig} */
const nextConfig = {
  // Verbirgt den "X-Powered-By: Next.js" Header
  poweredByHeader: false,

  // 1. Bild-Konfiguration für Pi, Staging und Production
  images: {
    remotePatterns: [
      {
        protocol: 'https',
        hostname: 'bodybalance-norderstedt.de',
        pathname: '/uploads/**',
      },
      {
        protocol: 'https',
        hostname: 'www.bodybalance-norderstedt.de',
        pathname: '/uploads/**',
      },
      {
        protocol: 'https',
        hostname: 'staging.bodybalance-norderstedt.de',
        pathname: '/uploads/**',
      },
      {
        protocol: 'http',
        hostname: '192.168.1.2',
        pathname: '/uploads/**',
      },
      {
        protocol: 'http',
        hostname: '192.168.1.2',
        port: '1337',
        pathname: '/uploads/**',
      },
    ],
  },

  // 2. Die 301-Weiterleitungen für Domain-Umzug & Redesign v2
  async redirects() {
    return [
      // --- KATEGORIEN & ÜBERSICHTEN ---
      {
        source: '/yoga-angebote',
        destination: '/angebote',
        permanent: true,
      },
      {
        source: '/yoga-kurs-termine',
        destination: '/kursplan',
        permanent: true,
      },
      {
        source: '/team-friends',
        destination: '/partner-im-haus',
        permanent: true,
      },

      // --- REDESIGN V2: TRENNUNG CARMEN & PARTNER ---
      {
        source: '/team',
        destination: '/partner-im-haus',
        permanent: true,
      },
      {
        source: '/team/carmen-sinkovicz',
        destination: '/ueber-carmen',
        permanent: true,
      },
      {
        source: '/team/:slug',
        destination: '/partner-im-haus/:slug',
        permanent: true,
      },

      // --- SPEZIFISCHE ANGEBOTE MIT ANKER ---
      {
        source: '/yogalehrer-ausbildung',
        destination: '/angebote#yogalehrer-innen-ausbildung',
        permanent: true,
      },
      {
        source: '/shiatsu-massage',
        destination: '/angebote#shiatsu-massage',
        permanent: true,
      },
      {
        source: '/ayurveda-massage',
        destination: '/angebote#ayurveda-massage',
        permanent: true,
      },
    ];
  },
};

export default nextConfig;
