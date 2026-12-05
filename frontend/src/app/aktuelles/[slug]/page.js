import CustomBlocksRenderer from '@/components/CustomBlocksRenderer';
import BackButton from '@/components/BackButton';
import Image from 'next/image';
import { notFound } from 'next/navigation';

export const revalidate = 60;

const STRAPI_URL = process.env.NEXT_PUBLIC_STRAPI_URL;

async function getNewsPost(slug) {
  const query = new URLSearchParams({
    'filters[News_slug][$eq]': slug,
    populate: '*',
  }).toString();

  try {
    const res = await fetch(`${STRAPI_URL}/api/news?${query}`, {
      next: { revalidate: 60 },
    });
    if (!res.ok) {
      console.error(`Strapi-Fehler bei News-Slug "${slug}": HTTP ${res.status}`);
      return null;
    }
    const json = await res.json();
    return json.data?.[0] || null;
  } catch (e) {
    console.error('Fehler beim Laden des News-Beitrags:', e);
    return null;
  }
}

// Metadaten für den spezifischen News-Beitrag generieren
export async function generateMetadata({ params }) {
  const { slug } = await params;
  const post = await getNewsPost(slug);

  if (!post) {
    return { title: 'Beitrag nicht gefunden' };
  }

  const d = post.attributes || post;
  const seo = Array.isArray(d.Seo) ? d.Seo[0] : d.Seo;

  return {
    title: seo?.metaTitle || d.Title || 'Aktuelles',
    description:
      seo?.metaDescription ||
      'Neuigkeiten, Workshops und aktuelle Hinweise von bodybalance norderstedt.',
  };
}

export default async function NewsDetailPage({ params }) {
  const { slug } = await params;
  const post = await getNewsPost(slug);

  if (!post) {
    notFound();
  }

  const d = post.attributes || post;

  return (
    <main style={{ paddingTop: '60px' }}>
      <div className="container">
        {/* Zurück-Button */}
        <div className="back-button-wrapper" style={{ marginBottom: '40px' }}>
          <BackButton fallbackHref={`/aktuelles#${d.News_slug}`} label="Zurück" />
        </div>

        <section className="service-section-container">
          <h1 className="full-width-title">{d.Title}</h1>

          <div className="service-content-split">
            {/* Bild-Bereich */}
            {d.FeaturedImage?.url && (
              <div className="service-image">
                <Image
                  src={`${STRAPI_URL}${d.FeaturedImage.url}`}
                  alt={d.Title || 'News Bild'}
                  width={800}
                  height={600}
                  style={{ width: '100%', height: '100%', objectFit: 'cover', borderRadius: '15px' }}
                  unoptimized
                />
              </div>
            )}

            {/* Inhalts-Bereich */}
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
      </div>
    </main>
  );
}