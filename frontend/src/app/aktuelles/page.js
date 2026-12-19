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
    return Array.isArray(json.data) ? json.data : [];
  } catch (e) {
    console.error('Fehler beim Laden der Beiträge:', e);
    return [];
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

export default async function AktuellesPage() {
  const newsPosts = await getNews();

  return (
    <main style={{ paddingTop: '110px', paddingBottom: '80px' }}>
      <div className="container-wide">
        <header style={{ marginBottom: '32px' }}>
          <h1
            style={{
              fontSize: 'clamp(2rem, 4vw, 2.8rem)',
              color: 'var(--brand-ocean)',
              margin: '0 0 10px 0',
              fontWeight: 700,
            }}
          >
            Aktuelles
          </h1>
          <p
            style={{
              color: 'var(--text-muted)',
              fontSize: '1.05rem',
              margin: 0,
              maxWidth: '720px',
            }}
          >
            Neuigkeiten, Workshops, neue Kursstarts und aktuelle Hinweise aus der bodybalance
            Norderstedt.
          </p>
        </header>

        {newsPosts.length === 0 ? (
          <p className="offers-empty-note" style={{ textAlign: 'center', padding: '40px 0' }}>
            Momentan gibt es keine neuen Beiträge.
          </p>
        ) : (
          <div className="news-list-stack" style={{ maxWidth: '880px' }}>
            {newsPosts.map((post) => {
              const d = post.attributes || post;
              const formattedDate = formatDate(d.PublishedDate);

              const rawTeams = Array.isArray(d.teams) ? d.teams : d.teams?.data || [];
              const contactPersons = rawTeams.map((t) => t.attributes || t);
              const isPartnerOnly =
                contactPersons.length > 0 && !contactPersons.some((p) => p.is_owner === true);

              return (
                <article
                  key={post.documentId || post.id}
                  id={d.News_slug}
                  className="gallery-section-card"
                  style={{
                    scrollMarginTop: '110px',
                    borderTop: `4px solid ${
                      isPartnerOnly ? 'var(--brand-flow-dark)' : 'var(--primary-color)'
                    }`,
                  }}
                >
                  <header style={{ marginBottom: '24px' }}>
                    {formattedDate && (
                      <div style={{ marginBottom: '12px' }}>
                        <time
                          dateTime={d.PublishedDate}
                          className={`news-date-badge ${isPartnerOnly ? 'is-partner' : ''}`}
                        >
                          {formattedDate}
                        </time>
                      </div>
                    )}

                    <h2 className="news-article-title" style={{ margin: 0 }}>
                      <Link href={`/aktuelles/${d.News_slug}`}>{d.Title}</Link>
                    </h2>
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

                  <footer
                    className="news-article-footer"
                    style={{
                      display: 'flex',
                      flexWrap: 'wrap',
                      justifyContent: 'space-between',
                      alignItems: 'center',
                      gap: '16px',
                      marginTop: '28px',
                    }}
                  >
                    {d.News_slug ? (
                      <Link href={`/aktuelles/${d.News_slug}`} className="news-read-more">
                        Einzelansicht öffnen →
                      </Link>
                    ) : (
                      <span />
                    )}

                    <div style={{ display: 'flex', flexWrap: 'wrap', gap: '10px' }}>
                      {contactPersons.length === 0 ? (
                        <Link href="/kontakt" className="service-cta-primary">
                          Fragen? Kontakt aufnehmen →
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
                            : `Anfragen bei ${person.Team_Name || 'Carmen'}`;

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
              );
            })}
          </div>
        )}
      </div>
    </main>
  );
}