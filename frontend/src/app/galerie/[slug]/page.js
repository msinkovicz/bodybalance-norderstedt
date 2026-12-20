import CustomBlocksRenderer from '@/components/CustomBlocksRenderer';
import GalleryLightbox from '@/components/GalleryLightbox';
import YouTubeEmbed from '@/components/YouTubeEmbed';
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

// Hilfsfunktion: Strapi-Bild-URL sicher auslesen (für optionales Video-Vorschaubild)
function getMediaUrl(media) {
  const url = media?.url || media?.data?.attributes?.url || media?.data?.url;
  if (!url) return null;
  return url.startsWith('http') ? url : `${STRAPI_URL}${url}`;
}

// Hilfsfunktion: Lesbares Label für Fotos & Video (z. B. "5 Fotos · Video" oder "Video")
function getMediaCountLabel(imageCount, hasVideo) {
  const parts = [];
  if (imageCount > 0) {
    parts.push(`${imageCount} ${imageCount === 1 ? 'Foto' : 'Fotos'}`);
  }
  if (hasVideo) {
    parts.push('Video');
  }
  return parts.join(' · ');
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
  const hasVideo = Boolean(d.YouTube_URL);
  const countLabel = getMediaCountLabel(images.length, hasVideo);
  const videoPoster = getMediaUrl(d.Video_Poster);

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
            {countLabel && (
              <span className="gallery-count-badge">{countLabel}</span>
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

          {/* DSGVO-konformer YouTube-Player */}
          {hasVideo && (
            <div style={{ marginBottom: images.length > 0 ? '24px' : '0' }}>
              <YouTubeEmbed
                url={d.YouTube_URL}
                title={d.Title}
                posterUrl={videoPoster}
              />
            </div>
          )}

          {/* Fotogalerie oder Leer-Hinweis (nur wenn weder Video noch Bilder vorhanden sind) */}
          {images.length > 0 ? (
            <div className="gallery-lightbox-wrapper">
              <GalleryLightbox
                images={images}
                strapiUrl={STRAPI_URL}
                galleryTitle={d.Title}
                rowHeight={240}
              />
            </div>
          ) : !hasVideo ? (
            <p className="offers-empty-note" style={{ textAlign: 'center', padding: '24px 0' }}>
              In dieser Galerie sind aktuell noch keine Inhalte hinterlegt.
            </p>
          ) : null}
        </section>
      </div>
    </main>
  );
}