import CustomBlocksRenderer from '@/components/CustomBlocksRenderer';
import Image from 'next/image';
import Link from 'next/link';
import { notFound } from 'next/navigation';

export const revalidate = 60;

const STRAPI_URL = process.env.NEXT_PUBLIC_STRAPI_URL;

function renderExternalLink(url, label) {
  if (!url || typeof url !== 'string') return null;
  const trimmed = url.trim();
  const href =
    trimmed.startsWith('https://') || trimmed.startsWith('http://')
      ? trimmed
      : `https://${trimmed}`;
  const displayLabel = label || trimmed.replace(/^https?:\/\//, '');

  return (
    <a
      href={href}
      target="_blank"
      rel="noopener noreferrer"
      className="external-link-arrow"
    >
      {displayLabel}
    </a>
  );
}

async function getTeamMember(slug) {
  const query = new URLSearchParams({
    'filters[Team_Slug][$eq]': slug,
    populate: '*',
  }).toString();

  try {
    const res = await fetch(`${STRAPI_URL}/api/teams?${query}`, {
      next: { revalidate: 60 },
    });
    if (!res.ok) {
      console.error(`Strapi-Fehler bei Team-Slug "${slug}": HTTP ${res.status}`);
      return null;
    }
    const json = await res.json();
    return json.data?.[0] || null;
  } catch (err) {
    console.error('Fehler beim Laden des Teammitglieds:', err);
    return null;
  }
}

// SEO Metadaten generieren
export async function generateMetadata({ params }) {
  const { slug } = await params;
  const member = await getTeamMember(slug);

  if (!member) {
    return { title: 'Teammitglied nicht gefunden' };
  }

  const seo = Array.isArray(member.Seo) ? member.Seo[0] : member.Seo;

  return {
    title: seo?.metaTitle || `${member.Team_Name} – Team`,
    description:
      seo?.metaDescription ||
      `Lerne ${member.Team_Name} kennen – dein Team bei bodybalance norderstedt.`,
  };
}

export default async function TeamMemberLandingPage({ params }) {
  const { slug } = await params;
  const member = await getTeamMember(slug);

  if (!member) {
    notFound();
  }

  return (
    <main style={{ paddingTop: '60px' }}>
      <div className="container">
        {/* Zurück-Button mit Anker zur Position in der Liste */}
        <div className="back-button-wrapper" style={{ marginBottom: '40px' }}>
          <Link href={`/team#${member.Team_Slug}`} className="back-to-overview">
            <span className="arrow">←</span> Zurück zur Team-Übersicht
          </Link>
        </div>

        <section className="team-section-container">
          <h1 className="full-width-title">{member.Team_Name}</h1>

          <div className="service-content-split">
            {/* Bild-Bereich */}
            <div className="service-image">
              {member.Team_Picture?.url && (
                <Image
                  src={`${STRAPI_URL}${member.Team_Picture.url}`}
                  alt={member.Team_Name}
                  width={800}
                  height={800}
                  style={{ width: '100%', height: '100%', objectFit: 'cover' }}
                  unoptimized
                />
              )}
            </div>

            {/* Text- und Info-Bereich */}
            <div className="service-text">
              <CustomBlocksRenderer content={member.Team_Description} />

              {/* Liste der Kurse */}
              {member.services && member.services.length > 0 && (
                <div className="instructor-list" style={{ marginTop: '30px' }}>
                  <h2 style={{ fontSize: '1.1rem', marginTop: 0 }}>Meine Kurse & Angebote:</h2>
                  <ul style={{ listStyle: 'none', padding: 0 }}>
                    {member.services.map((service) => (
                      <li key={service.documentId || service.id} style={{ marginBottom: '10px' }}>
                        <Link
                          href={`/angebote/${service.Service_Slug}`}
                          className="instructor-link"
                        >
                          {service.Service_Title}
                          <span className="arrow"> →</span>
                        </Link>
                      </li>
                    ))}
                  </ul>
                </div>
              )}

              {/* Kontakt-Infos */}
              <div
                className="team-contact-info"
                style={{ marginTop: '30px', paddingTop: '20px', borderTop: '1px solid #eee' }}
              >
                {member.Team_Telefon && (
                  <div className="contact-item" style={{ marginBottom: '10px' }}>
                    <strong>Telefon: </strong>
                    <a href={`tel:${member.Team_Telefon.replace(/\s+/g, '')}`}>
                      {member.Team_Telefon}
                    </a>
                  </div>
                )}

                {member.Team_Email && (
                  <div className="contact-item" style={{ marginBottom: '10px' }}>
                    <strong>E-Mail: </strong>
                    <a href={`mailto:${member.Team_Email}`}>{member.Team_Email}</a>
                  </div>
                )}

                {member.Team_Website && (
                  <div className="contact-item">
                    <strong>Website: </strong>
                    {renderExternalLink(member.Team_Website)}
                  </div>
                )}
              </div>
            </div>
          </div>
        </section>
      </div>
    </main>
  );
}

/* --- PARTNER IM HAUS & ÜBER CARMEN (REDESIGN V2) --- */
.partner-profile-grid {
  display: grid;
  grid-template-columns: repeat(2, 1fr);
  gap: 24px;
}

.partner-profile-card {
  background: #FFFFFF;
  border: 1px solid var(--border-subtle);
  border-radius: var(--radius-md);
  padding: 24px;
  display: flex;
  gap: 20px;
  align-items: flex-start;
  transition: border-color 0.2s ease, box-shadow 0.2s ease;
}

.partner-profile-card:hover {
  border-color: var(--brand-flow-light);
  box-shadow: 0 8px 22px rgba(14, 53, 96, 0.07);
}

.partner-profile-photo {
  flex-shrink: 0;
  width: 110px;
  height: 110px;
  border-radius: 50%;
  overflow: hidden;
  background-color: var(--surface-color);
  border: 2px solid var(--border-subtle);
}

.partner-avatar-img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.partner-profile-content {
  flex: 1;
  display: flex;
  flex-direction: column;
}

.partner-status-badge {
  display: inline-block;
  align-self: flex-start;
  font-size: 0.72rem;
  font-weight: 600;
  background-color: #EBF4FA;
  color: var(--brand-flow-dark);
  padding: 3px 10px;
  border-radius: 9999px;
  margin-bottom: 8px;
}

.owner-badge {
  display: inline-block;
  font-size: 0.74rem;
  font-weight: 700;
  letter-spacing: 0.04em;
  background-color: var(--primary-color);
  color: #FFFFFF;
  padding: 5px 12px;
  border-radius: 6px;
  margin-bottom: 12px;
}

.partner-profile-content h2 {
  color: var(--brand-ocean);
  font-size: 1.3rem;
  margin: 0 0 4px 0;
}

.partner-role {
  font-size: 0.9rem;
  font-weight: 600;
  color: var(--brand-flow-light);
  margin: 0 0 10px 0;
}

.partner-teaser {
  font-size: 0.92rem;
  color: var(--text-muted);
  margin: 0 0 14px 0;
  line-height: 1.5;
}

.partner-service-tags {
  display: flex;
  flex-wrap: wrap;
  gap: 6px;
  margin-bottom: 16px;
}

.partner-service-tag {
  font-size: 0.78rem;
  background-color: var(--surface-color);
  color: var(--text-color);
  padding: 4px 10px;
  border-radius: 6px;
}

.partner-profile-btn {
  display: inline-block;
  font-size: 0.9rem;
  font-weight: 600;
  color: var(--brand-ocean);
  text-decoration: none;
}

.partner-profile-btn:hover {
  color: var(--primary-color);
}

/* Detail-Layout (Partner-Detail & Über Carmen) */
.profile-detail-layout {
  display: grid;
  grid-template-columns: 320px 1fr;
  gap: 48px;
  align-items: start;
}

.profile-detail-photo {
  border-radius: var(--radius-md);
  overflow: hidden;
  border: 1px solid var(--border-subtle);
  margin-bottom: 20px;
  background-color: var(--surface-color);
}

.profile-contact-card {
  background-color: var(--surface-color);
  border: 1px solid var(--border-subtle);
  border-radius: var(--radius-md);
  padding: 20px;
}

.profile-contact-card h3 {
  color: var(--brand-ocean);
  margin: 0 0 8px 0;
  font-size: 1.1rem;
}

.profile-contact-hint {
  font-size: 0.88rem;
  color: var(--text-muted);
  margin: 0 0 14px 0;
}

.profile-contact-card .contact-item {
  font-size: 0.92rem;
  margin-bottom: 8px;
}

.profile-contact-card a {
  color: var(--brand-ocean);
  font-weight: 500;
}

.profile-detail-name {
  font-size: clamp(2rem, 3.5vw, 2.6rem);
  color: var(--brand-ocean);
  margin: 0 0 6px 0;
}

.profile-detail-role {
  font-size: 1.05rem;
  color: var(--brand-flow-light);
  font-weight: 600;
  margin: 0 0 20px 0;
}

.studio-rental-box {
  margin-top: 40px;
  padding: 24px 28px;
  background-color: var(--surface-color);
  border: 1px solid var(--border-subtle);
  border-radius: var(--radius-md);
}

.studio-rental-box h2 {
  color: var(--brand-ocean);
  font-size: 1.3rem;
  margin: 0 0 8px 0;
}

.studio-rental-box p {
  color: var(--text-muted);
  margin: 0;
  line-height: 1.6;
}

@media (max-width: 900px) {
  .partner-profile-grid {
    grid-template-columns: 1fr;
  }
  .profile-detail-layout {
    grid-template-columns: 1fr;
    gap: 32px;
  }
}

@media (max-width: 540px) {
  .partner-profile-card {
    flex-direction: column;
    align-items: center;
    text-align: center;
  }
  .partner-status-badge {
    align-self: center;
  }
  .partner-service-tags {
    justify-content: center;
  }
}