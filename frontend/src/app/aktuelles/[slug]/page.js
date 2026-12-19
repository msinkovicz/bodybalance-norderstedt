import CustomBlocksRenderer from '@/components/CustomBlocksRenderer';
import Image from 'next/image';
import Link from 'next/link';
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

function formatDate(dateString) {
  if (!dateString) return null;
  const date = new Date(dateString);
  if (Number.isNaN(date.getTime())) return null;
  return date.toLocaleDateString('de-DE', {
    day: 'numeric',
    month: 'long',
    year: 'numeric',
  });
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
  const formattedDate = formatDate(d.PublishedDate);
  
  // Mehrere Ansprechpartner aus Strapi auslesen (unterstützt v4 & v5)
  const rawTeams = Array.isArray(d.teams) ? d.teams : d.teams?.data || [];
  const contactPersons = rawTeams.map((t) => t.attributes || t);
  const isPartnerOnly =
    contactPersons.length > 0 && !contactPersons.some((p) => p.is_owner === true);

  return (
    <main style={{ paddingTop: '110px', paddingBottom: '80px' }}>
      <div className="container-wide">
        {/* Zurück-Navigation */}
        <div style={{ marginBottom: '24px' }}>
          <Link href={`/aktuelles#${d.News_slug}`} className="service-back-link">
            ← Zurück zu Aktuelles
          </Link>
        </div>

        {/* Artikel-Karte mit optimaler Lesebreite */}
        <article
          className="gallery-section-card"
          style={{
            borderTop: `4px solid ${isPartnerOnly ? 'var(--brand-flow-dark)' : 'var(--primary-color)'}`,
            maxWidth: '880px',
          }}
        >
          <header style={{ marginBottom: '24px' }}>
            {formattedDate && (
              <div style={{ marginBottom: '12px' }}>
                <time dateTime={d.PublishedDate} className={`news-date-badge ${isPartnerOnly ? 'is-partner' : ''}`}>
                  {formattedDate}
                </time>
              </div>
            )}

            <h1
              style={{
                fontSize: 'clamp(1.85rem, 3.5vw, 2.5rem)',
                color: 'var(--brand-ocean)',
                margin: 0,
                lineHeight: 1.2,
                fontWeight: 700,
              }}
            >
              {d.Title}
            </h1>
          </header>

          {d.FeaturedImage?.url && (
            <div className="service-detail-media">
              <Image
                src={`${STRAPI_URL}${d.FeaturedImage.url}`}
                alt={d.Title || 'News Bild'}
                width={900}
                height={560}
                className="service-detail-img"
                unoptimized
              />
            </div>
          )}

          <div className="news-article-prose">
            <CustomBlocksRenderer content={d.Content} />
          </div>

          {/* Fußzeile mit dynamischen CTAs für alle ausgewählten Ansprechpartner */}
          <footer
            className="news-article-footer"
            style={{
              display: 'flex',
              flexWrap: 'wrap',
              justifyContent: 'space-between',
              alignItems: 'center',
              gap: '16px',
              marginTop: '32px',
            }}
          >
            <Link href="/aktuelles" className="service-back-link">
              ← Alle Beiträge ansehen
            </Link>

            <div style={{ display: 'flex', flexWrap: 'wrap', gap: '10px' }}>
              {contactPersons.length === 0 ? (
                <Link href="/kontakt" className="service-cta-primary">
                  Kontakt mit Carmen Sinkovicz aufnehmen →
                </Link>
              ) : (
                contactPersons.map((person, index) => {
                  const isPartner = person.is_owner !== true;
                  const href =
                    isPartner && person.Team_Slug
                      ? `/partner-im-haus/${person.Team_Slug}`
                      : '/kontakt';
                  const label = isPartner
                    ? `Kontakt: ${person.Team_Name}`
                    : `Kontakt: ${person.Team_Name || 'Carmen'}`;

                  return (
                    <Link
                      key={person.documentId || person.id || index}
                      href={href}
                      className="service-cta-primary"
                      style={
                        isPartner
                          ? { backgroundColor: 'var(--brand-flow-dark)' }
                          : undefined
                      }
                    >
                      {label} →
                    </Link>
                  );
                })
              )}
            </div>
          </footer>
        </article>
      </div>
    </main>
  );
}