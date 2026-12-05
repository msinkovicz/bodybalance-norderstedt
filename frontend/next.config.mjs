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

  // 2. Die 301-Weiterleitungen für den Domain-Umzug
  async redirects() {
    return [
      // --- KATEGORIEN & ÜBERSICHTEN ---
      {
        source: '/yoga-angebote',
        destination: '/angebote',
        permanent: true, // true = 301 Redirect (Wichtig für Google!)
      },
      {
        source: '/yoga-kurs-termine',
        destination: '/kursplan',
        permanent: true,
      },
      {
        source: '/team-friends',
        destination: '/team',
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
