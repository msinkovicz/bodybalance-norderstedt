import CustomBlocksRenderer from '@/components/CustomBlocksRenderer';
import PartnerDisclaimer from '@/components/PartnerDisclaimer';
import Image from 'next/image';
import Link from 'next/link';
import { notFound } from 'next/navigation';

export const revalidate = 60;

const STRAPI_URL = process.env.NEXT_PUBLIC_STRAPI_URL;

// Hilfsfunktion für die Kategorie-Pills (identisch zu OffersExplorer)
function getPillColors(hexColor) {
  const color = hexColor && hexColor.startsWith('#') ? hexColor : '#114D89';
  return {
    color,
    backgroundColor: `${color}1A`,
  };
}

async function getService(slug) {
  const query = new URLSearchParams({
    'filters[Service_Slug][$eq]': slug,
    populate: '*',
  }).toString();

  try {
    const res = await fetch(`${STRAPI_URL}/api/services?${query}`, {
      next: { revalidate: 60 },
    });
    if (!res.ok) {
      console.error(`Strapi-Fehler bei Slug "${slug}": HTTP ${res.status}`);
      return null;
    }
    const json = await res.json();
    return json.data?.[0] || null;
  } catch (e) {
    console.error('Fehler beim Laden des Angebots:', e);
    return null;
  }
}

async function hasScheduleEntries(slug) {
  const query = new URLSearchParams({
    'filters[Service][Service_Slug][$eq]': slug,
    'pagination[pageSize]': '1',
  }).toString();

  try {
    const res = await fetch(`${STRAPI_URL}/api/schedule-entries?${query}`, {
      next: { revalidate: 60 },
    });
    if (!res.ok) return false;
    const json = await res.json();
    return Array.isArray(json.data) && json.data.length > 0;
  } catch {
    return false;
  }
}

export async function generateMetadata({ params }) {
  const { slug } = await params;
  const service = await getService(slug);

  if (!service) {
    return { title: 'Angebot nicht gefunden' };
  }

  const seo = Array.isArray(service.Seo) ? service.Seo[0] : service.Seo;

  return {
    title: seo?.metaTitle || service.Service_Title || 'Angebot',
    description:
      seo?.metaDescription ||
      service.Service_Short_Teaser ||
      'Entdecke unsere Kurse, Massagen und Therapien bei bodybalance norderstedt.',
  };
}

export default async function ServiceLandingPage({ params }) {
  const { slug } = await params;
  const [service, hasSchedule] = await Promise.all([
    getService(slug),
    hasScheduleEntries(slug),
  ]);

  if (!service) {
    notFound();
  }

  const instructors = service.instructor || [];
  const carmenInstructors = instructors.filter((t) => t.is_owner === true);
  const partnerInstructors = instructors.filter((t) => t.is_owner !== true);

  const isCarmenOffer = service.is_carmen_offer === true;
  const hasPartnerInstructors = partnerInstructors.length > 0;

  return (
    <main style={{ paddingTop: '110px', paddingBottom: '80px' }}>
      <div className="container-wide">
        {/* Zurück-Navigation */}
        <div style={{ marginBottom: '24px' }}>
          <Link href="/angebote" className="service-back-link">
            ← Zurück zu allen Angeboten
          </Link>
        </div>

        {/* HEADER: Kategorien, Badges & Titel */}
        <header className="service-detail-header">
          <div className="service-detail-badges">
            {isCarmenOffer && (
              <span className="service-owner-badge">
                Angebot von Carmen Sinkovicz (bodybalance)
              </span>
            )}

            {isCarmenOffer && hasPartnerInstructors && (
              <span className="service-partner-badge">
                Auch bei selbstständigen Partnern im Haus
              </span>
            )}

            {!isCarmenOffer && (
              <span className="service-partner-badge">
                Selbstständiges Partner-Angebot im Haus
              </span>
            )}

            {service.categories &&
              service.categories.map((cat) => (
                <span
                  key={cat.documentId || cat.id}
                  className="partner-cat-pill"
                  style={{ ...getPillColors(cat.Category_Color), marginBottom: 0 }}
                >
                  {cat.Category_Name}
                </span>
              ))}
          </div>

          <h1 className="service-detail-title">{service.Service_Title}</h1>

          {service.Service_Short_Teaser && (
            <p className="service-detail-lead">{service.Service_Short_Teaser}</p>
          )}
        </header>

        {/* HAUPTBEREICH: 2-Spalten-Grid (Inhalt links, Info/Kursleitung rechts) */}
        <div className="service-detail-grid">
          {/* LINKE SPALTE: Bild & Beschreibung */}
          <div className="service-detail-main">
            {service.Service_Picture?.url && (
              <div className="service-detail-media">
                <Image
                  src={`${STRAPI_URL}${service.Service_Picture.url}`}
                  alt={service.Service_Title}
                  width={900}
                  height={560}
                  className="service-detail-img"
                  unoptimized
                />
              </div>
            )}

            <div className="service-detail-prose">
              <CustomBlocksRenderer content={service.Service_Description} />
            </div>

            {/* Rechtlicher Hinweis, wenn Partner dieses Angebot (mit) durchführen */}
            {(!isCarmenOffer || hasPartnerInstructors) && (
              <div style={{ marginTop: '36px' }}>
                <PartnerDisclaimer
                  title="Hinweis zur Durchführung & Anmeldung"
                  compact
                />
              </div>
            )}
          </div>

          {/* RECHTE SPALTE: Sticky Info-Box & Kursleitung */}
          <aside className="service-detail-sidebar">
            <div className={`service-info-card ${isCarmenOffer ? 'info-card-carmen' : 'info-card-partner'}`}>
              {service.Service_Meta && (
                <div className="service-info-meta">
                  <span className="service-info-label">Auf einen Blick</span>
                  <p>{service.Service_Meta}</p>
                </div>
              )}

              {/* Kursleitung */}
              {instructors.length > 0 && (
                <div className="service-info-instructors">
                  <span className="service-info-label">
                    {instructors.length === 1 ? 'Deine Kursleitung' : 'Deine Kursleiter:innen'}
                  </span>

                  <ul className="service-instructor-list">
                    {/* Carmen immer zuerst anzeigen, falls sie dabei ist */}
                    {carmenInstructors.map((teacher) => (
                      <li key={teacher.documentId || teacher.id}>
                        <Link href="/ueber-carmen" className="service-instructor-item is-carmen">
                          <div>
                            <strong>{teacher.Team_Name}</strong>
                            <small>Inhaberin · bodybalance</small>
                          </div>
                          <span className="arrow">→</span>
                        </Link>
                      </li>
                    ))}

                    {/* Selbstständige Partner */}
                    {partnerInstructors.map((teacher) => (
                      <li key={teacher.documentId || teacher.id}>
                        <Link
                          href={`/partner-im-haus/${teacher.Team_Slug}`}
                          className="service-instructor-item"
                        >
                          <div>
                            <strong>{teacher.Team_Name}</strong>
                            <small>Selbstständige:r Partner:in</small>
                          </div>
                          <span className="arrow">→</span>
                        </Link>
                      </li>
                    ))}
                  </ul>
                </div>
              )}

              {/* Call-to-Action Buttons */}
              <div className="service-info-actions">
                {hasSchedule && (
                  <Link
                    href={`/kursplan?kurs=${service.Service_Slug}`}
                    className="service-cta-primary"
                  >
                    Termine im Kursplan ansehen
                  </Link>
                )}
                {isCarmenOffer && (
                  <Link
                    href="/kontakt"
                    className={hasSchedule ? 'service-cta-secondary' : 'service-cta-primary'}
                  >
                    {service.Service_CTA_Label || 'Direkt bei Carmen anfragen'}
                  </Link>
                )}
              </div>
            </div>
          </aside>
        </div>
      </div>
    </main>
  );
}