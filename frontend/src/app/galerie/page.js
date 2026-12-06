import CustomBlocksRenderer from '@/components/CustomBlocksRenderer';
import GalleryLightbox from '@/components/GalleryLightbox';
import Link from 'next/link';

export const revalidate = 60;

const STRAPI_URL = process.env.NEXT_PUBLIC_STRAPI_URL;

export const metadata = {
  title: 'Galerie',
  description: 'Einblicke in unsere Räumlichkeiten, Kurse und Veranstaltungen bei bodybalance norderstedt.',
};

async function getGalleries() {
  const query = new URLSearchParams({
    populate: '*',
    'sort[0]': 'Order:asc',
    'sort[1]': 'createdAt:desc',
    'pagination[pageSize]': '100',
  }).toString();

  try {
    const res = await fetch(`${STRAPI_URL}/api/galleries?${query}`, {
      next: { revalidate: 60 },
    });
    if (!res.ok) {
      console.error(`Strapi-Fehler beim Laden der Galerien: HTTP ${res.status}`);
      return [];
    }
    const json = await res.json();
    return Array.isArray(json.data) ? json.data : [];
  } catch (e) {
    console.error('Fehler beim Laden der Galerien:', e);
    return [];
  }
}

export default async function GaleriePage() {
  const galleries = await getGalleries();

  return (
    <main style={{ paddingTop: '60px', paddingBottom: '100px' }}>
      <div className="container">
        <header style={{ padding: '60px 0', textAlign: 'center' }}>
          <h1 style={{ fontSize: '3.5rem', color: 'var(--primary-color)' }}>
            Galerie
          </h1>
          <div
            style={{
              width: '60px',
              height: '4px',
              backgroundColor: 'var(--accent-color)',
              margin: '20px auto 0',
              borderRadius: '2px',
            }}
          />
        </header>

        {galleries.length === 0 ? (
          <p style={{ textAlign: 'center', opacity: 0.7, padding: '40px 0' }}>
            Aktuell sind noch keine Galerien veröffentlicht.
          </p>
        ) : (
          <div style={{ display: 'flex', flexDirection: 'column', gap: '70px' }}>
            {galleries.map((item) => {
              const d = item.attributes || item;
              const images = Array.isArray(d.Images) ? d.Images : d.Images?.data || [];

              return (
                <section
                  key={item.documentId || item.id}
                  id={d.Slug}
                  className="service-section-container"
                  style={{ scrollMarginTop: '120px', borderBottom: '1px solid #eee', paddingBottom: '50px' }}
                >
                  <h2 className="full-width-title">
                    <Link href={`/galerie/${d.Slug}`} style={{ color: 'inherit', textDecoration: 'none' }}>
                      {d.Title}
                    </Link>
                  </h2>

                  {d.Description && (
                    <div style={{ marginBottom: '30px' }}>
                      <CustomBlocksRenderer content={d.Description} />
                    </div>
                  )}

                  {images.length > 0 && (
                    <GalleryLightbox
                      images={images}
                      strapiUrl={STRAPI_URL}
                      galleryTitle={d.Title}
                      rowHeight={210}
                    />
                  )}
                </section>
              );
            })}
          </div>
        )}
      </div>
    </main>
  );
}