import CustomBlocksRenderer from '@/components/CustomBlocksRenderer';
import BackButton from '@/components/BackButton';
import GalleryLightbox from '@/components/GalleryLightbox';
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
    <main style={{ paddingTop: '60px', paddingBottom: '100px' }}>
      <div className="container">
        <div className="back-button-wrapper" style={{ marginBottom: '40px' }}>
          <BackButton fallbackHref={`/galerie#${d.Slug}`} label="Zurück" />
        </div>

        <section className="service-section-container">
          <h1 className="full-width-title" style={{ marginBottom: '30px' }}>
            {d.Title}
          </h1>

          {d.Description && (
            <div style={{ marginBottom: '40px' }}>
              <CustomBlocksRenderer content={d.Description} />
            </div>
          )}

          <GalleryLightbox
            images={images}
            strapiUrl={STRAPI_URL}
            galleryTitle={d.Title}
            rowHeight={210}
          />
        </section>
      </div>
    </main>
  );
}