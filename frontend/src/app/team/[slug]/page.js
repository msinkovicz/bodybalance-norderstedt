import CustomBlocksRenderer from '@/components/CustomBlocksRenderer';
import Image from 'next/image';
import Link from 'next/link';

export const dynamic = "force-dynamic";

const STRAPI_URL = process.env.NEXT_PUBLIC_STRAPI_URL;

// Helferfunktion für externe Links (identisch zu deiner team/page.js)
function renderExternalLink(url, label) {
  if (!url) return null;
  const href = url.startsWith('http') ? url : `https://${url}`;
  const displayLabel = label || url.replace(/^https?:\/\//, '');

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

// SEO Metadaten generieren
export async function generateMetadata({ params }) {
  const { slug } = await params;
  try {
    const res = await fetch(`${STRAPI_URL}/api/teams?filters[Team_Slug][$eq]=${slug}&populate[Seo]=*`, { cache: 'no-store' });
    const json = await res.json();
    const member = json.data?.[0];
    const seo = member?.Seo?.[0];

    return {
      title: seo?.metaTitle || `${member?.Team_Name} | Team Body Balance Studio`,
      description: seo?.metaDescription || `Lerne ${member?.Team_Name} kennen – deine Expertin im Body Balance Studio.`,
    };
  } catch (e) {
    return { title: 'Team Mitglied | Body Balance Studio' };
  }
}

export default async function TeamMemberLandingPage({ params }) {
  const { slug } = await params;
  
  // Daten laden (mit allen Relationen wie in der Übersicht)
  const query = new URLSearchParams({
    'filters[Team_Slug][$eq]': slug,
    'populate[Team_Picture][populate]': '*',
    'populate[services][populate]': '*',
    'populate[Seo]': '*',
  }).toString();

  let member = null;
  try {
    const res = await fetch(`${STRAPI_URL}/api/teams?${query}`, { cache: 'no-store' });
    const json = await res.json();
    member = json.data?.[0];
  } catch (err) {
    console.error("Fehler beim Laden des Teammitglieds:", err);
  }

  if (!member) {
    return (
      <main className="kursplan-main">
        <div className="container" style={{ paddingTop: '100px' }}>
          <Link href="/team" className="back-to-overview">← Zurück zur Übersicht</Link>
          <p style={{ marginTop: '20px' }}>Teammitglied nicht gefunden.</p>
        </div>
      </main>
    );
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
                {/* KEIN Wrapper mehr, einfach direkt aufrufen! */}
                <CustomBlocksRenderer content={member.Team_Description} />

              {/* Liste der Kurse (wie in deiner team/page.js) */}
              {member.services && member.services.length > 0 && (
                <div className="instructor-list" style={{ marginTop: '30px' }}>
                  <h4>Meine Kurse & Angebote:</h4>
                  <ul style={{ listStyle: 'none', padding: 0 }}>
                    {member.services.map((service) => (
                      <li key={service.id} style={{ marginBottom: '10px' }}>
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

              {/* Kontakt-Infos (wie in deiner team/page.js) */}
              <div className="team-contact-info" style={{ marginTop: '30px', paddingTop: '20px', borderTop: '1px solid #eee' }}>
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
                    <a href={`mailto:${member.Team_Email}`}>
                      {member.Team_Email}
                    </a>
                  </div>
                )}

                {member.Team_Website && (
                  <div className="contact-item">
                    <strong>Website: </strong>
                    {renderExternalLink(member.Team_Website)}
                  </div>
                )}
              </div>
            </div> {/* Ende service-text */}
          </div> {/* Ende service-content-split */}
        </section>
      </div>
    </main>
  );
}