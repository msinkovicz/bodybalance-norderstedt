export const revalidate = 60;

const BASE_URL = 'https://bodybalance-norderstedt.de';
const STRAPI_URL = process.env.NEXT_PUBLIC_STRAPI_URL;

async function fetchCollection(endpoint) {
  try {
    const res = await fetch(`${STRAPI_URL}${endpoint}`, {
      next: { revalidate: 60 },
    });
    if (!res.ok) {
      console.error(`Sitemap-Fetch fehlgeschlagen (${endpoint}): HTTP ${res.status}`);
      return [];
    }
    const json = await res.json();
    return Array.isArray(json.data) ? json.data : [];
  } catch (e) {
    console.error(`Sitemap-Fehler (${endpoint}):`, e);
    return [];
  }
}

export default async function sitemap() {
  const today = new Date().toISOString();

  // Alle dynamischen Inhalte parallel aus Strapi laden
  const newsQuery = new URLSearchParams({
    'filters[$or][0][ExpirationDate][$gte]': today,
    'filters[$or][1][ExpirationDate][$null]': 'true',
    'pagination[pageSize]': '100',
  }).toString();

  const [services, news, team, galleries] = await Promise.all([
    fetchCollection('/api/services?pagination[pageSize]=100'),
    fetchCollection(`/api/news?${newsQuery}`),
    fetchCollection('/api/teams?pagination[pageSize]=100'),
    fetchCollection('/api/galleries?pagination[pageSize]=100'),
  ]);

  // 1. Statische Hauptseiten
  const staticRoutes = [
    { url: `${BASE_URL}/`, changeFrequency: 'weekly', priority: 1.0 },
    { url: `${BASE_URL}/angebote`, changeFrequency: 'weekly', priority: 0.9 },
    { url: `${BASE_URL}/kursplan`, changeFrequency: 'daily', priority: 0.9 },
    { url: `${BASE_URL}/team`, changeFrequency: 'monthly', priority: 0.8 },
    { url: `${BASE_URL}/aktuelles`, changeFrequency: 'weekly', priority: 0.8 },
    { url: `${BASE_URL}/galerie`, changeFrequency: 'weekly', priority: 0.8 },
    { url: `${BASE_URL}/kontakt`, changeFrequency: 'monthly', priority: 0.7 },
  ];

  // 2. Dynamische Angebote (/angebote/[slug])
  const serviceRoutes = services
    .map((item) => {
      const d = item.attributes || item;
      if (!d.Service_Slug) return null;
      return {
        url: `${BASE_URL}/angebote/${d.Service_Slug}`,
        lastModified: d.updatedAt ? new Date(d.updatedAt) : new Date(),
        changeFrequency: 'weekly',
        priority: 0.8,
      };
    })
    .filter(Boolean);

  // 3. Dynamische News (/aktuelles/[slug])
  const newsRoutes = news
    .map((item) => {
      const d = item.attributes || item;
      if (!d.News_slug) return null;
      return {
        url: `${BASE_URL}/aktuelles/${d.News_slug}`,
        lastModified: d.updatedAt ? new Date(d.updatedAt) : new Date(),
        changeFrequency: 'weekly',
        priority: 0.7,
      };
    })
    .filter(Boolean);

  // 4. Dynamische Team-Seiten (/team/[slug])
  const teamRoutes = team
    .map((item) => {
      const d = item.attributes || item;
      const slug = d.Team_Slug || d.Slug || d.slug;
      if (!slug) return null;
      return {
        url: `${BASE_URL}/team/${slug}`,
        lastModified: d.updatedAt ? new Date(d.updatedAt) : new Date(),
        changeFrequency: 'monthly',
        priority: 0.6,
      };
    })
    .filter(Boolean);

  // 5. Dynamische Galerien (/galerie/[slug])
  const galleryRoutes = galleries
    .map((item) => {
      const d = item.attributes || item;
      const slug = d.Slug || d.slug;
      if (!slug) return null;
      return {
        url: `${BASE_URL}/galerie/${slug}`,
        lastModified: d.updatedAt ? new Date(d.updatedAt) : new Date(),
        changeFrequency: 'weekly',
        priority: 0.7,
      };
    })
    .filter(Boolean);

  return [
    ...staticRoutes,
    ...serviceRoutes,
    ...newsRoutes,
    ...teamRoutes,
    ...galleryRoutes,
  ];
}