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
