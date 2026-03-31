// import { BlocksRenderer } from '@strapi/blocks-react-renderer';
import CustomBlocksRenderer from '@/components/CustomBlocksRenderer';

export const dynamic = "force-dynamic";

const STRAPI_URL = process.env.NEXT_PUBLIC_STRAPI_URL;

async function getPrivacy() {
  try {
    const res = await fetch(`${STRAPI_URL}/api/Privacy`, { cache: 'no-store' });
    const json = await res.json();
    return json.data || null;
  } catch (e) {
    console.error("Fehler beim Laden der Datenschutzerlärung:", e);
    return null;
  }
}

export const metadata = {
  title: 'Datenschutz | bodybalance norderstedt',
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
            <p>Inhalt wird geladen...</p>
          )}
        </div>
      </div>
    </main>
  );
}