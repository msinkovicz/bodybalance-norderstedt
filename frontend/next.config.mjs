/** @type {import('next').NextConfig} */
const nextConfig = {
  // 1. Deine bestehende Bild-Konfiguration für den Pi
  images: {
    remotePatterns: [
      {
        protocol: 'http',
        hostname: '192.168.1.2', // Deine Pi-IP
        port: '1337',
        pathname: '/uploads/**',
      },
    ],
  },

  // 2. Die neuen 301-Weiterleitungen für den Domain-Umzug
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
        destination: '/angebote#ayurveda-massage', // Achte darauf, dass der Slug in Strapi exakt so heißt
        permanent: true,
      },
    ];
  },
};

export default nextConfig;