import CustomBlocksRenderer from '@/components/CustomBlocksRenderer';
import Image from 'next/image';
import Link from 'next/link';

export const dynamic = "force-dynamic";

const STRAPI_URL = process.env.NEXT_PUBLIC_STRAPI_URL;

function renderExternalLink(url, label) {
  if (!url) return null;
  const href = url.startsWith('http') ? url : `https://${url}`;
  const displayLabel = label || url.replace(/^https?:\/\//, '');
  return (
    <a href={href} target="_blank" rel="noopener noreferrer" className="external-link-arrow">
      {displayLabel}
    </a>
  );
}

async function getTeamMembers() {
  const query = new URLSearchParams({
    'sort[0]': 'Team_Order:asc',
    'populate[Team_Picture][populate]': '*',
    'populate[services][populate]': '*',
    'pagination[pageSize]': '100',
  }).toString();

  try {
    const res = await fetch(`${STRAPI_URL}/api/teams?${query}`, { cache: 'no-store' });
    if (!res.ok) return [];
    const json = await res.json();
    return json.data || [];
  } catch (e) {
    console.error("Fehler beim Laden des Teams:", e);
    return [];
  }
}

export default async function TeamPage() {
  const teamMembers = await getTeamMembers();

  return (
    <main style={{ paddingTop: '60px' }}>
      {/* suppressHydrationWarning hilft gegen Browser-Extensions und Anker-Konflikte */}
      <div className="container" suppressHydrationWarning={true}>
        <header style={{ padding: '60px 0', textAlign: 'center' }}>
          <h1 style={{ fontSize: '3.5rem', color: 'var(--primary-color)' }}>
            Unser Team
          </h1>
          <div style={{ width: '60px', height: '4px', backgroundColor: 'var(--accent-color)', margin: '20px auto', borderRadius: '2px' }}></div>
        </header>
        
        {teamMembers.map((member) => (
          <section 
            key={member.documentId || member.id}
            id={member.Team_Slug}               
            className="team-section-container"
            style={{ scrollMarginTop: '120px' }}
          >
            <h2 className="full-width-title">
              <Link href={`/team/${member.Team_Slug}`} style={{ color: 'inherit', textDecoration: 'none' }}>
                {member.Team_Name}
              </Link>
            </h2>
            
            <div className="service-content-split">
              {/* 1. Bild Bereich */}
              <div className="service-image" style={{ minHeight: '300px', backgroundColor: '#f9f9f9', borderRadius: '15px' }}>
                {member.Team_Picture?.url && (
                  <Image 
                    src={`${STRAPI_URL}${member.Team_Picture.url}`} 
                    alt={member.Team_Name}
                    width={800}
                    height={800}
                    style={{ width: '100%', height: '100%', objectFit: 'cover', borderRadius: '15px' }}
                    unoptimized
                  />
                )}
              </div>

              {/* 2. Text Bereich - HIER LAG DER FEHLER */}
              <div className="service-text" style={{ minHeight: '150px' }}>
                <CustomBlocksRenderer content={member.Team_Description} />

                {/* Die folgenden Infos liegen UNTER der Beschreibung, aber noch in service-text */}
                {member.services && member.services.length > 0 && (
                  <div className="instructor-list" style={{ marginTop: '20px' }}>
                    <h4>Meine Kurse & Angebote:</h4>
                    <ul>
                      {member.services.map((service) => (
                        <li key={service.id}>
                          <a href={`/angebote#${service.Service_Slug}`} className="instructor-link">
                            {service.Service_Title} <span className="arrow">→</span>
                          </a>
                        </li>
                      ))}
                    </ul>
                  </div>
                )}
                
                <div className="team-contact-info" style={{ marginTop: '20px' }}>
                  {member.Team_Telefon && (
                    <div className="contact-item">
                      <strong>Telefon:</strong> <a href={`tel:${member.Team_Telefon.replace(/\s+/g, '')}`}>{member.Team_Telefon}</a>
                    </div>
                  )}
                  {member.Team_Email && (
                    <div className="contact-item">
                      <strong>E-Mail:</strong> <a href={`mailto:${member.Team_Email}`}>{member.Team_Email}</a>
                    </div>
                  )}
                  {member.Team_Website && (
                    <div className="contact-item">
                      <strong>Website:</strong> {renderExternalLink(member.Team_Website)}
                    </div>
                  )}
                </div>
              </div> {/* Ende service-text */}
            </div> {/* Ende service-content-split */}
          </section>
        ))}
      </div>
    </main>
  );
}