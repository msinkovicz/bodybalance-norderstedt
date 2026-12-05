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
    <main style={{ paddingTop: '80px', paddingBottom: '100px' }}>
      <div className="container narrow-content">
        <h1 className="full-width-title">Datenschutzerklärung</h1>
        <div className="legal-content" style={{ marginTop: '40px' }}>
          {data?.Content ? (
            <CustomBlocksRenderer content={data.Content} />
          ) : (
            <p style={{ opacity: 0.7 }}>
              Die Datenschutzerklärung konnte aktuell nicht geladen werden. Bitte versuche es später noch einmal.
            </p>
          )}
        </div>
      </div>
    </main>
  );
}