// import { BlocksRenderer } from '@strapi/blocks-react-renderer';
import CustomBlocksRenderer from '@/components/CustomBlocksRenderer';

export const dynamic = "force-dynamic";

const STRAPI_URL = process.env.NEXT_PUBLIC_STRAPI_URL;

export const metadata = {
  title: 'Impressum | bodybalance norderstedt',
  robots: {
    index: false,
    follow: false,
  },
};

async function getImprint() {
  try {
    const res = await fetch(`${STRAPI_URL}/api/imprint`, { cache: 'no-store' });
    const json = await res.json();
    return json.data || null;
  } catch (e) {
    console.error("Fehler beim Laden des Impressums:", e);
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
            <p>Inhalt wird geladen...</p>
          )}
        </div>
      </div>
    </main>
  );
}