import CustomBlocksRenderer from '@/components/CustomBlocksRenderer';

export const revalidate = 60;

const STRAPI_URL = process.env.NEXT_PUBLIC_STRAPI_URL;

export const metadata = {
  title: 'Impressum',
  robots: {
    index: false,
    follow: false,
  },
};

async function getImprint() {
  try {
    const res = await fetch(`${STRAPI_URL}/api/imprint`, {
      next: { revalidate: 60 },
    });
    if (!res.ok) {
      console.error(`Strapi-Fehler beim Laden des Impressums: HTTP ${res.status}`);
      return null;
    }
    const json = await res.json();
    return json.data?.attributes || json.data || null;
  } catch (e) {
    console.error('Fehler beim Laden des Impressums:', e);
    return null;
  }
}

export default async function ImprintPage() {
  const data = await getImprint();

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
            Impressum
          </h1>
          <p
            style={{
              color: 'var(--text-muted)',
              fontSize: '1.05rem',
              margin: 0,
              maxWidth: '720px',
            }}
          >
            Gesetzliche Anbieterkennzeichnung und rechtliche Hinweise zu dieser Website.
          </p>
        </header>

        <article
          className="gallery-section-card"
          style={{
            borderTop: '4px solid var(--brand-ocean)',
            maxWidth: '880px',
          }}
        >
          <div className="legal-content news-article-prose">
            {data?.Content ? (
              <CustomBlocksRenderer content={data.Content} />
            ) : (
              <p style={{ opacity: 0.7 }}>
                Das Impressum konnte aktuell nicht geladen werden. Bitte versuche es später noch
                einmal.
              </p>
            )}
          </div>
        </article>
      </div>
    </main>
  );
}