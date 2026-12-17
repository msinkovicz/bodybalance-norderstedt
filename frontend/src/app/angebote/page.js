import { Suspense } from 'react';
import OffersExplorer from '@/components/OffersExplorer';

export const revalidate = 60;

export const metadata = {
  title: 'Alle Angebote im Überblick',
  description:
    'Entdecke Kurse, Massagen & Therapien – direkt bei Gründerin Carmen Sinkovicz oder unseren selbstständigen Partnern im Haus.',
};

const STRAPI_URL = process.env.NEXT_PUBLIC_STRAPI_URL;

async function getServices() {
  const query = new URLSearchParams({
    'sort[0]': 'Service_Order:asc',
    'populate[Service_Picture][populate]': '*',
    'populate[instructor][populate]': '*',
    'populate[categories][populate]': '*',
    'pagination[pageSize]': '100',
  }).toString();

  try {
    const res = await fetch(`${STRAPI_URL}/api/services?${query}`, {
      next: { revalidate: 60 },
    });
    if (!res.ok) return [];
    const json = await res.json();
    return json.data || [];
  } catch (e) {
    console.error('Fehler beim Laden der Angebote:', e);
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

export default async function AngebotePage() {
  // Beide API-Aufrufe laufen parallel
  const [services, categories] = await Promise.all([
    getServices(),
    getCategories(),
  ]);

  return (
    <main style={{ paddingTop: '110px', paddingBottom: '80px' }}>
      <div className="container-wide">
        <header style={{ marginBottom: '32px' }}>
          <h1
            style={{
              fontSize: 'clamp(2rem, 4vw, 2.8rem)',
              color: 'var(--brand-ocean)',
              margin: '0 0 10px 0',
              fontWeight: 700,
            }}
          >
            Alle Angebote im Überblick
          </h1>
          <p style={{ color: 'var(--text-muted)', fontSize: '1.05rem', margin: 0 }}>
            Entdecke Kurse, Massagen &amp; Therapien – direkt bei Gründerin Carmen Sinkovicz oder
            unseren Partnern im Haus.
          </p>
        </header>

        <Suspense fallback={<p style={{ color: 'var(--text-muted)' }}>Angebote werden geladen…</p>}>
          <OffersExplorer
            services={services}
            categories={categories}
            strapiUrl={STRAPI_URL}
          />
        </Suspense>
      </div>
    </main>
  );
}