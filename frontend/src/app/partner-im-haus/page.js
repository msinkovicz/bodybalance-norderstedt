import PartnerExplorer from '@/components/PartnerExplorer';

export const revalidate = 60;

export const metadata = {
  title: 'Partner im Haus',
  description:
    'Lerne die selbstständigen Kursleiter:innen, Therapeut:innen und Praxen kennen, die in den Räumen der bodybalance Norderstedt wirken.',
};

const STRAPI_URL = process.env.NEXT_PUBLIC_STRAPI_URL;

async function getPartners() {
  const query = new URLSearchParams({
    'sort[0]': 'Team_Order:asc',
    'populate[Team_Picture][populate]': '*',
    'populate[services][populate][0]': 'categories',
    'pagination[pageSize]': '100',
  }).toString();

  try {
    const res = await fetch(`${STRAPI_URL}/api/teams?${query}`, {
      next: { revalidate: 60 },
    });
    if (!res.ok) {
      console.error('Strapi-Fehler bei /api/teams:', res.status, await res.text());
      return [];
    }
    const json = await res.json();
    return (json.data || []).filter((member) => member.is_owner !== true);
  } catch (e) {
    console.error('Fehler beim Laden der Partner:', e);
    return [];
  }
}

async function getCategories() {
  const query = new URLSearchParams({
    'sort[0]': 'Category_Order:asc',
    'pagination[pageSize]': '100',
  }).toString();

  try {
    const res = await fetch(`${STRAPI_URL}/api/categories?${query}`, {
      next: { revalidate: 60 },
    });
    if (!res.ok) return [];
    const json = await res.json();
    return json.data || [];
  } catch (e) {
    console.error('Fehler beim Laden der Kategorien:', e);
    return [];
  }
}

export default async function PartnerImHausPage() {
  const [partners, categories] = await Promise.all([
    getPartners(),
    getCategories(),
  ]);

  return (
    <main style={{ paddingTop: '110px', paddingBottom: '80px' }}>
      <div className="container-wide">
        <header style={{ marginBottom: '24px' }}>
          <h1
            style={{
              fontSize: 'clamp(2rem, 4vw, 2.8rem)',
              color: 'var(--brand-ocean)',
              margin: '0 0 10px 0',
              fontWeight: 700,
            }}
          >
            Partner &amp; Praxen im Haus
          </h1>
          <p style={{ color: 'var(--text-muted)', fontSize: '1.05rem', margin: 0, maxWidth: '720px' }}>
            Neben Gründerin Carmen Sinkovicz nutzen erfahrene, selbstständige Kursleiter:innen und
            Therapeut:innen unsere Räume für ihre eigenen Angebote.
          </p>
        </header>

        <PartnerExplorer
          partners={partners}
          categories={categories}
          strapiUrl={STRAPI_URL}
        />
      </div>
    </main>
  );
}