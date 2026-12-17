import CustomBlocksRenderer from '@/components/CustomBlocksRenderer';
import GalleryLightbox from '@/components/GalleryLightbox';
import Link from 'next/link';
import { notFound } from 'next/navigation';

export const revalidate = 60;

const STRAPI_URL = process.env.NEXT_PUBLIC_STRAPI_URL;

async function getGallery(slug) {
  const query = new URLSearchParams({
    'filters[Slug][$eq]': slug,
    populate: '*',
  }).toString();

  try {
    const res = await fetch(`${STRAPI_URL}/api/galleries?${query}`, {
      next: { revalidate: 60 },
    });
    if (!res.ok) {
      console.error(`Strapi-Fehler bei Galerie-Slug "${slug}": HTTP ${res.status}`);
      return null;
    }
    const json = await res.json();
    return json.data?.[0] || null;
  } catch (e) {
    console.error('Fehler beim Laden der Galerie:', e);
    return null;
  }
}

export async function generateMetadata({ params }) {
  const { slug } = await params;
  const gallery = await getGallery(slug);

  if (!gallery) {
    return { title: 'Galerie nicht gefunden' };
  }

  const d = gallery.attributes || gallery;
  const seo = Array.isArray(d.Seo) ? d.Seo[0] : d.Seo;

  return {
    title: seo?.metaTitle || d.Title || 'Galerie',
    description:
      seo?.metaDescription ||
      `Bilder und Eindrücke zu ${d.Title} bei bodybalance norderstedt.`,
  };
}

export default async function GalerieDetailPage({ params }) {
  const { slug } = await params;
  const gallery = await getGallery(slug);

  if (!gallery) {
    notFound();
  }

  const d = gallery.attributes || gallery;
  const images = Array.isArray(d.Images) ? d.Images : d.Images?.data || [];

  return (
    <main style={{ paddingTop: '110px', paddingBottom: '80px' }}>
      <div className="container-wide">
        {/* Zurück-Navigation */}
        <div style={{ marginBottom: '24px' }}>
          <Link href={`/galerie#${d.Slug}`} className="service-back-link">
            ← Zurück zur Galerie-Übersicht
          </Link>
        </div>

        {/* Header */}
        <header style={{ marginBottom: '28px' }}>
          <div style={{ display: 'flex', flexWrap: 'wrap', alignItems: 'center', gap: '12px' }}>
            <h1
              style={{
                fontSize: 'clamp(2rem, 4vw, 2.8rem)',
                color: 'var(--brand-ocean)',
                margin: 0,
                fontWeight: 700,
              }}
            >
              {d.Title}
            </h1>
            {images.length > 0 && (
              <span className="gallery-count-badge">
                {images.length} {images.length === 1 ? 'Foto' : 'Fotos'}
              </span>
            )}
          </div>
        </header>

        {/* Galerie-Karte */}
        <section className="gallery-section-card">
          {d.Description && (
            <div className="gallery-section-desc">
              <CustomBlocksRenderer content={d.Description} />
            </div>
          )}

          {images.length === 0 ? (
            <p className="offers-empty-note" style={{ textAlign: 'center', padding: '24px 0' }}>
              In dieser Galerie sind aktuell noch keine Bilder hinterlegt.
            </p>
          ) : (
            <div className="gallery-lightbox-wrapper">
              <GalleryLightbox
                images={images}
                strapiUrl={STRAPI_URL}
                galleryTitle={d.Title}
                rowHeight={240}
              />
            </div>
          )}
        </section>
      </div>
    </main>
  );
}