import CustomBlocksRenderer from '@/components/CustomBlocksRenderer';

export const revalidate = 60;

const STRAPI_URL = process.env.NEXT_PUBLIC_STRAPI_URL;

async function getPrivacy() {
  try {
    const res = await fetch(`${STRAPI_URL}/api/Privacy`, {
      next: { revalidate: 60 },
    });
    if (!res.ok) {
      console.error(`Strapi-Fehler beim Laden der Datenschutzerklärung: HTTP ${res.status}`);
      return null;
    }
    const json = await res.json();
    return json.data?.attributes || json.data || null;
  } catch (e) {
    console.error('Fehler beim Laden der Datenschutzerklärung:', e);
    return null;
  }
}

export const metadata = {
  title: 'Datenschutz',
  robots: {
    index: false,
    follow: false,
  },
};

export default async function PrivacyPage() {
  const data = await getPrivacy();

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
            Datenschutzerklärung
          </h1>
          <p
            style={{
              color: 'var(--text-muted)',
              fontSize: '1.05rem',
              margin: 0,
              maxWidth: '720px',
            }}
          >
            Informationen zur Verarbeitung deiner personenbezogenen Daten auf dieser Website.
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
                Die Datenschutzerklärung konnte aktuell nicht geladen werden. Bitte versuche es
                später noch einmal.
              </p>
            )}
          </div>
        </article>
      </div>
    </main>
  );
}