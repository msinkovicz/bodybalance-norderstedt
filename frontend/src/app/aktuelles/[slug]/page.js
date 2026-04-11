import CustomBlocksRenderer from '@/components/CustomBlocksRenderer';
import Image from 'next/image';
import Link from 'next/link';

export const dynamic = "force-dynamic";

const STRAPI_URL = process.env.NEXT_PUBLIC_STRAPI_URL;

// Metadaten für den spezifischen News-Beitrag generieren
export async function generateMetadata({ params }) {
  const { slug } = await params;
  try {
    // Wir filtern nach dem News_slug und laden die Seo-Komponente
    const res = await fetch(`${STRAPI_URL}/api/news?filters[News_slug][$eq]=${slug}&populate[Seo]=*`, { cache: 'no-store' });
    const json = await res.json();
    const post = json.data?.[0];
    const d = post?.attributes || post;
    const seo = d?.Seo?.[0];

    return {
      title: seo?.metaTitle || `${d?.Title || 'Aktuelles'} | Body Balance Studio`,
      description: seo?.metaDescription || 'Neuigkeiten und Updates aus deinem Body Balance Studio.',
    };
  } catch (error) {
    return { title: 'Aktuelles | Body Balance Studio' };
  }
}

export default async function NewsDetailPage({ params }) {
  const { slug } = await params;
  
  // Daten laden für den spezifischen Beitrag
  const url = `${STRAPI_URL}/api/news?filters[News_slug][$eq]=${slug}&populate=*`;
  
  let post = null;
  try {
    const res = await fetch(url, { cache: 'no-store' });
    const json = await res.json();
    post = json.data?.[0];
  } catch (e) {
    console.error("Fehler beim Laden des News-Beitrags:", e);
  }

  if (!post) {
    return (
      <main style={{ paddingTop: '100px' }}>
        <div className="container">
          <Link href="/aktuelles" className="back-to-overview">← Zurück zur Übersicht</Link>
          <p style={{ marginTop: '20px' }}>Beitrag nicht gefunden.</p>
        </div>
      </main>
    );
  }

  const d = post.attributes || post;

  return (
    <main style={{ paddingTop: '60px' }}>
      <div className="container">
        
        {/* Zurück-Button */}
        <div className="back-button-wrapper" style={{ marginBottom: '40px' }}>
          <Link href="/aktuelles" className="back-to-overview">
            <span className="arrow">←</span> Zurück zur Übersicht
          </Link>
        </div>

        <section className="service-section-container">
          <h1 className="full-width-title">{d.Title}</h1>
          
          <div className="service-content-split">
            {/* Bild-Bereich (Conditional Rendering, falls kein Bild vorhanden ist) */}
            {d.FeaturedImage?.url && (
              <div className="service-image">
                <Image 
                  src={`${STRAPI_URL}${d.FeaturedImage.url}`} 
                  alt={d.Title}
                  width={800}
                  height={600}
                  style={{ width: '100%', height: '100%', objectFit: 'cover', borderRadius: '15px' }}
                  unoptimized
                />
              </div>
            )}

            {/* Inhalts-Bereich */}
            <div className="service-text" style={!d.FeaturedImage?.url ? { width: '100%', flex: '1' } : {}}>
                <p style={{ color: 'var(--accent-color)', fontWeight: 'bold', marginBottom: '10px' }}>
                  {d.PublishedDate ? new Date(d.PublishedDate).toLocaleDateString('de-DE') : ''}
                </p>
                
                <CustomBlocksRenderer content={d.Content} />
            </div>
          </div>
        </section>
      </div>
    </main>
  );
}