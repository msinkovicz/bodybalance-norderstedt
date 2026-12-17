import CustomBlocksRenderer from '@/components/CustomBlocksRenderer';
import Image from 'next/image';
import Link from 'next/link';

export const revalidate = 60;

export const metadata = {
  title: 'Über Carmen & Studio',
  description:
    'Lerne Carmen Sinkovicz kennen – Gründerin und Inhaberin der bodybalance Norderstedt für Hatha Yoga, Shiatsu, Ayurveda und Paartherapie.',
};

const STRAPI_URL = process.env.NEXT_PUBLIC_STRAPI_URL;

async function getOwnerProfile() {
  const query = new URLSearchParams({
    'filters[is_owner][$eq]': 'true',
    'populate[Team_Picture][populate]': '*',
    'populate[services][populate]': '*',
  }).toString();

  try {
    const res = await fetch(`${STRAPI_URL}/api/teams?${query}`, {
      next: { revalidate: 60 },
    });
    if (!res.ok) return null;
    const json = await res.json();
    return json.data?.[0] || null;
  } catch (e) {
    console.error('Fehler beim Laden des Inhaberinnen-Profils:', e);
    return null;
  }
}

export default async function UeberCarmenPage() {
  const carmen = await getOwnerProfile();

  return (
    <main style={{ paddingTop: '110px', paddingBottom: '80px' }}>
      <div className="container-wide">
        {!carmen ? (
          <div style={{ padding: '40px 0' }}>
            <h1 style={{ color: 'var(--brand-ocean)' }}>Über Carmen Sinkovicz &amp; Studio</h1>
            <p style={{ color: 'var(--text-muted)' }}>
              Hinweis für die Einrichtung: Bitte setze in Strapi unter <strong>Team</strong> bei
              Carmen Sinkovicz das Feld <code>is_owner</code> auf <code>true</code>.
            </p>
          </div>
        ) : (
          <article className="partner-detail-article">
            {/* Kopfbereich über volle Breite */}
            <span className="owner-badge">GRÜNDERIN &amp; INHABERIN · BODYBALANCE</span>
            <h1 className="profile-detail-name">{carmen.Team_Name}</h1>
            <p className="profile-detail-role">
              {carmen.Team_Role || 'Gründerin & Gastgeberin der bodybalance Norderstedt'}
            </p>

            {/* Bild links + umfließender Text */}
            <div className="profile-float-wrapper">
              {carmen.Team_Picture?.url && (
                <div className="profile-float-image">
                  <Image
                    src={`${STRAPI_URL}${carmen.Team_Picture.url}`}
                    alt={carmen.Team_Name}
                    width={800}
                    height={800}
                    style={{ width: '100%', height: '100%', objectFit: 'cover' }}
                    unoptimized
                  />
                </div>
              )}

              <div className="profile-detail-bio">
                <CustomBlocksRenderer content={carmen.Team_Description} />
              </div>
            </div>

            {/* Untere Bereiche wieder über volle Breite (clear: both) */}
            <div className="profile-detail-bottom">
              {carmen.services && carmen.services.length > 0 && (
                <div className="instructor-list" style={{ marginTop: 0 }}>
                  <h2 style={{ fontSize: '1.15rem', marginTop: 0, color: 'var(--brand-ocean)' }}>
                    Meine Angebote direkt bei bodybalance
                  </h2>
                  <ul style={{ listStyle: 'none', padding: 0, margin: '12px 0 0 0' }}>
                    {carmen.services.map((service) => (
                      <li key={service.documentId || service.id} style={{ marginBottom: '10px' }}>
                        <Link
                          href={`/angebote/${service.Service_Slug}`}
                          className="partner-detail-link"
                        >
                          {service.Service_Title} →
                        </Link>
                      </li>
                    ))}
                  </ul>
                </div>
              )}

              <div className="profile-contact-card">
                <h3>Direkt zu Carmen</h3>
                <p className="profile-contact-hint">
                  Fragen zu meinen Kursen, Einzelterminen oder zur Raumvermietung?
                </p>
                {carmen.Team_Telefon && (
                  <div className="contact-item">
                    <strong>Telefon:</strong>{' '}
                    <a href={`tel:${carmen.Team_Telefon.replace(/\s+/g, '')}`}>
                      {carmen.Team_Telefon}
                    </a>
                  </div>
                )}
                {carmen.Team_Email && (
                  <div className="contact-item">
                    <strong>E-Mail:</strong>{' '}
                    <a href={`mailto:${carmen.Team_Email}`}>{carmen.Team_Email}</a>
                  </div>
                )}
                <Link
                  href="/kontakt"
                  className="carmen-card-btn"
                  style={{ marginTop: '16px' }}
                >
                  Nachricht an Carmen senden
                </Link>
              </div>
            </div>

            {/* Raumvermietung B2B-Teaser über volle Breite */}
            <div className="studio-rental-box">
              <h2>Räume für dein eigenes Angebot?</h2>
              <p>
                Du bist selbstständige:r Yogalehrer:in, Therapeut:in oder Coach und suchst helle,
                ruhige Räume in Norderstedt? Sprich mich gerne unverbindlich auf freie Zeitfenster
                an.
              </p>
              <div style={{ display: 'flex', gap: '12px', flexWrap: 'wrap', marginTop: '16px' }}>
                <Link href="/kontakt" className="carmen-card-btn" style={{ padding: '10px 20px' }}>
                  Raumvermietung anfragen
                </Link>
                <Link href="/galerie" className="nav-cta-btn">
                  Räume ansehen
                </Link>
              </div>
            </div>
          </article>
        )}
      </div>
    </main>
  );
}