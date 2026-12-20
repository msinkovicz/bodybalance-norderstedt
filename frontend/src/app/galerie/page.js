import CustomBlocksRenderer from '@/components/CustomBlocksRenderer';
import GalleryLightbox from '@/components/GalleryLightbox';
import YouTubeEmbed from '@/components/YouTubeEmbed';
import Link from 'next/link';

export const revalidate = 60;

const STRAPI_URL = process.env.NEXT_PUBLIC_STRAPI_URL;

export const metadata = {
  title: 'Galerie',
  description:
    'Einblicke in unsere Räumlichkeiten, Kurse und Veranstaltungen bei bodybalance norderstedt.',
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

export default async function GaleriePage() {
  const galleries = await getGalleries();

  return (
    <main style={{ paddingTop: '110px', paddingBottom: '80px' }}>
      <div className="container-wide">
        <header style={{ marginBottom: '28px' }}>
          <h1
            style={{
              fontSize: 'clamp(2rem, 4vw, 2.8rem)',
              color: 'var(--brand-ocean)',
              margin: '0 0 10px 0',
              fontWeight: 700,
            }}
          >
            Galerie &amp; Eindrücke
          </h1>
          <p
            style={{
              color: 'var(--text-muted)',
              fontSize: '1.05rem',
              margin: 0,
              maxWidth: '720px',
            }}
          >
            Einblicke in unsere Räumlichkeiten, Kurse und besonderen Momente bei bodybalance
            Norderstedt.
          </p>
        </header>

        {/* Dynamische Sprungmarken-Pills (nur wenn mehrere Galerien existieren) */}
        {galleries.length > 1 && (
          <nav className="gallery-jump-nav" aria-label="Galerie-Bereiche">
            {galleries.map((item) => {
              const d = item.attributes || item;
              const images = Array.isArray(d.Images) ? d.Images : d.Images?.data || [];
              const hasVideo = Boolean(d.YouTube_URL);
              const countLabel = getMediaCountLabel(images.length, hasVideo);

              return (
                <a
                  key={item.documentId || item.id}
                  href={`#${d.Slug}`}
                  className="filter-pill"
                  style={{ textDecoration: 'none' }}
                >
                  {d.Title} {countLabel ? `(${countLabel})` : ''}
                </a>
              );
            })}
          </nav>
        )}

        {galleries.length === 0 ? (
          <p className="offers-empty-note" style={{ textAlign: 'center', padding: '40px 0' }}>
            Aktuell sind noch keine Galerien veröffentlicht.
          </p>
        ) : (
          <div className="gallery-sections-stack">
            {galleries.map((item) => {
              const d = item.attributes || item;
              const images = Array.isArray(d.Images) ? d.Images : d.Images?.data || [];
              const hasVideo = Boolean(d.YouTube_URL);
              const countLabel = getMediaCountLabel(images.length, hasVideo);
              const videoPoster = getMediaUrl(d.Video_Poster);

              return (
                <section
                  key={item.documentId || item.id}
                  id={d.Slug}
                  className="gallery-section-card"
                >
                  <div className="gallery-section-header">
                    <div>
                      <h2 className="gallery-section-title">
                        <Link href={`/galerie/${d.Slug}`}>{d.Title}</Link>
                      </h2>
                      {countLabel && (
                        <span className="gallery-count-badge">{countLabel}</span>
                      )}
                    </div>

                    <Link href={`/galerie/${d.Slug}`} className="gallery-detail-link">
                      Einzelansicht →
                    </Link>
                  </div>

                  {d.Description && (
                    <div className="gallery-section-desc">
                      <CustomBlocksRenderer content={d.Description} />
                    </div>
                  )}

                  {/* DSGVO-konformer YouTube-Player (falls YouTube_URL in Strapi gepflegt ist) */}
                  {hasVideo && (
                    <div style={{ marginBottom: images.length > 0 ? '24px' : '0' }}>
                      <YouTubeEmbed
                        url={d.YouTube_URL}
                        title={d.Title}
                        posterUrl={videoPoster}
                      />
                    </div>
                  )}

                  {images.length > 0 && (
                    <div className="gallery-lightbox-wrapper">
                      <GalleryLightbox
                        images={images}
                        strapiUrl={STRAPI_URL}
                        galleryTitle={d.Title}
                        rowHeight={220}
                      />
                    </div>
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