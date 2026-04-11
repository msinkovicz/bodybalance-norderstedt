import CustomBlocksRenderer from '@/components/CustomBlocksRenderer';
import Image from 'next/image';
import Link from 'next/link';

export const dynamic = "force-dynamic";

const STRAPI_URL = process.env.NEXT_PUBLIC_STRAPI_URL;

async function getNews() {
  const today = new Date().toISOString();
  
  const query = new URLSearchParams({
    'sort[0]': 'SortIndex:desc',
    'filters[$or][0][ExpirationDate][$gte]': today,
    'filters[$or][1][ExpirationDate][$null]': 'true',
    'populate': '*',
    'pagination[pageSize]': '100',
  }).toString();

  try {
    // Hier war der Fehler: Wir rufen jetzt /api/news auf!
    const res = await fetch(`${STRAPI_URL}/api/news?${query}`, { cache: 'no-store' });
    
    if (!res.ok) {
      console.error(`API-Fehler: ${res.status}`);
      return [];
    }
    
    const json = await res.json();
    return json.data || [];
  } catch (e) {
    console.error("Verbindungsfehler zum Raspberry Pi:", e);
    return [];
  }
}

export default async function AktuellesPage() {
  const newsPosts = await getNews();

  return (
    <main style={{ paddingTop: '60px' }}>
      <div className="container" suppressHydrationWarning={true}>
        <header style={{ padding: '60px 0', textAlign: 'center' }}>
          <h1 style={{ fontSize: '3.5rem', color: 'var(--primary-color)' }}>
            Aktuelles
          </h1>
          <div style={{ width: '60px', height: '4px', backgroundColor: 'var(--accent-color)', margin: '20px auto', borderRadius: '2px' }}></div>
        </header>

        {newsPosts.length === 0 ? (
          <p style={{ textAlign: 'center' }}>Momentan gibt es keine neuen Beiträge.</p>
        ) : (
          newsPosts.map((post) => {
            // Strapi 5 gibt Daten oft direkt aus, Strapi 4 in .attributes
            const d = post.attributes || post;
            
            return (
              <section key={post.id} className="service-section-container" style={{ marginBottom: '40px' }}>
                <h2 className="full-width-title">
                  <Link href={`/aktuelles/${d.News_slug}`} style={{ color: 'inherit', textDecoration: 'none' }}>
                    {d.Title}
                  </Link>
                </h2>

                <div className="service-content-split">
                  {/* Bild Bereich - wird nur gerendert, wenn d.FeaturedImage existiert */}
                  {d.FeaturedImage?.url && (
                    <div className="service-image" style={{ minHeight: '300px', backgroundColor: '#f9f9f9', borderRadius: '15px' }}>
                      <Image 
                        src={`${STRAPI_URL}${d.FeaturedImage.url}`} 
                        alt={d.Title || "News Bild"}
                        width={800}
                        height={600}
                        style={{ width: '100%', height: '100%', objectFit: 'cover', borderRadius: '15px' }}
                        unoptimized
                      />
                    </div>
                  )}

                  {/* Text Bereich - wir passen das Styling an, falls kein Bild da ist */}
                    <div className="service-text" style={!d.FeaturedImage?.url ? { width: '100%', flex: '1' } : {}}>
                      <p style={{ color: 'var(--accent-color)', fontWeight: 'bold', marginBottom: '10px' }}>
                        {d.PublishedDate ? new Date(d.PublishedDate).toLocaleDateString('de-DE') : ''}
                      </p>
                      
                      <CustomBlocksRenderer content={d.Content} />
                    </div>
                </div>
              </section>
            );
          })
        )}
      </div>
    </main>
  );
}