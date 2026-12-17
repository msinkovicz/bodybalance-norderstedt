import CustomBlocksRenderer from '@/components/CustomBlocksRenderer';
import PartnerDisclaimer from '@/components/PartnerDisclaimer';
import Image from 'next/image';
import Link from 'next/link';
import { notFound, redirect } from 'next/navigation';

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
    <a href={href} target="_blank" rel="noopener noreferrer" className="external-link-arrow">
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
    if (!res.ok) return null;
    const json = await res.json();
    return json.data?.[0] || null;
  } catch (err) {
    console.error('Fehler beim Laden des Partners:', err);
    return null;
  }
}

export async function generateMetadata({ params }) {
  const { slug } = await params;
  const member = await getTeamMember(slug);

  if (!member) {
    return { title: 'Partner nicht gefunden' };
  }

  const seo = Array.isArray(member.Seo) ? member.Seo[0] : member.Seo;

  return {
    title: seo?.metaTitle || `${member.Team_Name} – Partner im Haus`,
    description:
      seo?.metaDescription ||
      `${member.Team_Name} – selbstständige:r Partner:in in den Räumen der bodybalance Norderstedt.`,
  };
}

export default async function PartnerDetailPage({ params }) {
  const { slug } = await params;
  const member = await getTeamMember(slug);

  if (!member) {
    notFound();
  }

  if (member.is_owner) {
    redirect('/ueber-carmen');
  }

  return (
    <main style={{ paddingTop: '110px', paddingBottom: '80px' }}>
      <div className="container-wide">
        {/* Zurück-Button */}
        <div style={{ marginBottom: '28px' }}>
          <Link href="/partner-im-haus" className="back-to-overview">
            <span className="arrow">←</span> Zurück zu Partner im Haus
          </Link>
        </div>

        <article className="partner-detail-article">
          {/* Kopfbereich über volle Breite */}
          <span className="partner-status-badge">Selbstständige:r Partner:in im Haus</span>
          <h1 className="profile-detail-name">{member.Team_Name}</h1>
          {member.Team_Role && <p className="profile-detail-role">{member.Team_Role}</p>}

          <PartnerDisclaimer title="Buchungs- & Vertragshinweis" compact />

          {/* Bild links + umfließender Text */}
          <div className="profile-float-wrapper">
            {member.Team_Picture?.url && (
              <div className="profile-float-image">
                <Image
                  src={`${STRAPI_URL}${member.Team_Picture.url}`}
                  alt={member.Team_Name}
                  width={800}
                  height={800}
                  style={{ width: '100%', height: '100%', objectFit: 'cover' }}
                  unoptimized
                />
              </div>
            )}

            <div className="profile-detail-bio">
              <CustomBlocksRenderer content={member.Team_Description} />
            </div>
          </div>

          {/* Untere Bereiche wieder über volle Breite (clear: both) */}
          <div className="profile-detail-bottom">
            {member.services && member.services.length > 0 && (
              <div className="instructor-list" style={{ marginTop: 0 }}>
                <h2 style={{ fontSize: '1.15rem', marginTop: 0, color: 'var(--brand-ocean)' }}>
                  Angebote von {member.Team_Name}
                </h2>
                <ul style={{ listStyle: 'none', padding: 0, margin: '12px 0 0 0' }}>
                  {member.services.map((service) => (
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
              <h3>Direktkontakt &amp; Buchung</h3>
              <p className="profile-contact-hint">
                Bitte wende dich für Kursanmeldungen und Termine direkt an {member.Team_Name}:
              </p>

              {member.Team_Telefon && (
                <div className="contact-item">
                  <strong>Telefon:</strong>{' '}
                  <a href={`tel:${member.Team_Telefon.replace(/\s+/g, '')}`}>
                    {member.Team_Telefon}
                  </a>
                </div>
              )}

              {member.Team_Email && (
                <div className="contact-item">
                  <strong>E-Mail:</strong>{' '}
                  <a href={`mailto:${member.Team_Email}`}>{member.Team_Email}</a>
                </div>
              )}

              {member.Team_Website && (
                <div className="contact-item">
                  <strong>Website:</strong> {renderExternalLink(member.Team_Website)}
                </div>
              )}
            </div>
          </div>
        </article>
      </div>
    </main>
  );
}