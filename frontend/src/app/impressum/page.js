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
    <main style={{ paddingTop: '80px', paddingBottom: '100px' }}>
      <div className="container narrow-content">
        <h1 className="full-width-title">Impressum</h1>
        <div className="legal-content" style={{ marginTop: '40px' }}>
          {data?.Content ? (
            <CustomBlocksRenderer content={data.Content} />
          ) : (
            <p style={{ opacity: 0.7 }}>
              Das Impressum konnte aktuell nicht geladen werden. Bitte versuche es später noch einmal.
            </p>
          )}
        </div>
      </div>
    </main>
  );
}