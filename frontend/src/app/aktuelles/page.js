import CustomBlocksRenderer from '@/components/CustomBlocksRenderer';
import Image from 'next/image';
import Link from 'next/link';

export const revalidate = 60;

export const metadata = {
  title: 'Aktuelles',
  description: 'Neuigkeiten, Workshops und aktuelle Hinweise von bodybalance norderstedt.',
};

const STRAPI_URL = process.env.NEXT_PUBLIC_STRAPI_URL;

async function getNews() {
  const today = new Date().toISOString();

  const query = new URLSearchParams({
    'sort[0]': 'SortIndex:desc',
    'filters[$or][0][ExpirationDate][$gte]': today,
    'filters[$or][1][ExpirationDate][$null]': 'true',
    populate: '*',
    'pagination[pageSize]': '100',
  }).toString();

  try {
    const res = await fetch(`${STRAPI_URL}/api/news?${query}`, {
      next: { revalidate: 60 },
    });

    if (!res.ok) {
      console.error(`API-Fehler beim Laden von Aktuelles: HTTP ${res.status}`);
      return [];
    }

    const json = await res.json();
    return json.data || [];
  } catch (e) {
    console.error('Fehler beim Laden der Beiträge:', e);
    return [];
  }
}

export default async function AktuellesPage() {
  const newsPosts = await getNews();

  return (
    <main style={{ paddingTop: '60px' }}>
      <div className="container">
        <header style={{ padding: '60px 0', textAlign: 'center' }}>
          <h1 style={{ fontSize: '3.5rem', color: 'var(--primary-color)' }}>
            Aktuelles
          </h1>
          <div
            style={{
              width: '60px',
              height: '4px',
              backgroundColor: 'var(--accent-color)',
              margin: '20px auto',
              borderRadius: '2px',
            }}
          ></div>
        </header>

        {newsPosts.length === 0 ? (
          <p style={{ textAlign: 'center', opacity: 0.7, padding: '40px 0' }}>
            Momentan gibt es keine neuen Beiträge.
          </p>
        ) : (
          newsPosts.map((post) => {
            const d = post.attributes || post;

            return (
              <section
                key={post.documentId || post.id}
                id={d.News_slug}
                className="service-section-container"
                style={{ marginBottom: '40px', scrollMarginTop: '120px' }}
              >
                <h2 className="full-width-title">
                  <Link
                    href={`/aktuelles/${d.News_slug}`}
                    style={{ color: 'inherit', textDecoration: 'none' }}
                  >
                    {d.Title}
                  </Link>
                </h2>

                <div className="service-content-split">
                  {d.FeaturedImage?.url && (
                    <div
                      className="service-image"
                      style={{ minHeight: '300px', backgroundColor: '#f9f9f9', borderRadius: '15px' }}
                    >
                      <Image
                        src={`${STRAPI_URL}${d.FeaturedImage.url}`}
                        alt={d.Title || 'News Bild'}
                        width={800}
                        height={600}
                        style={{
                          width: '100%',
                          height: '100%',
                          objectFit: 'cover',
                          borderRadius: '15px',
                        }}
                        unoptimized
                      />
                    </div>
                  )}

                  <div
                    className="service-text"
                    style={!d.FeaturedImage?.url ? { width: '100%', flex: '1' } : {}}
                  >
                    {d.PublishedDate && (
                      <p style={{ color: 'var(--accent-color)', fontWeight: 'bold', marginBottom: '10px' }}>
                        <time dateTime={d.PublishedDate}>
                          {new Date(d.PublishedDate).toLocaleDateString('de-DE')}
                        </time>
                      </p>
                    )}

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