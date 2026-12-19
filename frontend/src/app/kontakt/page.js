import CustomBlocksRenderer from '@/components/CustomBlocksRenderer';
import TwoClickMap from '@/components/TwoClickMap';
import Link from 'next/link';

export const revalidate = 60;

const STRAPI_URL = process.env.NEXT_PUBLIC_STRAPI_URL;

async function getContactData() {
  try {
    const res = await fetch(`${STRAPI_URL}/api/contact?populate=*`, {
      next: { revalidate: 60 },
    });
    if (!res.ok) {
      console.error(`Strapi-Fehler beim Laden der Kontaktdaten: HTTP ${res.status}`);
      return null;
    }
    const json = await res.json();
    return json.data?.attributes || json.data || null;
  } catch (e) {
    console.error('Fehler beim Laden der Kontaktdaten:', e);
    return null;
  }
}

export async function generateMetadata() {
  const data = await getContactData();
  const seo = Array.isArray(data?.Seo) ? data.Seo[0] : data?.Seo;

  const metadata = {
    title: seo?.metaTitle || 'Kontakt',
    description:
      seo?.metaDescription ||
      'Kontaktiere bodybalance norderstedt – Adresse, Anfahrt, Telefonnummer und E-Mail.',
  };

  if (seo?.metaCanonical) {
    metadata.alternates = { canonical: seo.metaCanonical };
  }

  return metadata;
}

export default async function KontaktPage() {
  const data = await getContactData();

  if (!data) {
    return (
      <main style={{ paddingTop: '110px', paddingBottom: '80px' }}>
        <div className="container-wide">
          <p className="offers-empty-note" style={{ textAlign: 'center', padding: '40px 0' }}>
            Aktuell konnten keine Kontaktdaten geladen werden. Bitte versuche es später noch einmal.
          </p>
        </div>
      </main>
    );
  }

  return (
    <main style={{ paddingTop: '110px', paddingBottom: '80px' }}>
      <div className="container-wide">
        <header style={{ marginBottom: '36px' }}>
          <h1
            style={{
              fontSize: 'clamp(2rem, 4vw, 2.8rem)',
              color: 'var(--brand-ocean)',
              margin: '0 0 10px 0',
              fontWeight: 700,
            }}
          >
            Kontakt &amp; Anfahrt
          </h1>
          <p
            style={{
              color: 'var(--text-muted)',
              fontSize: '1.05rem',
              margin: 0,
              maxWidth: '720px',
            }}
          >
            Du hast Fragen zu unseren Kursen, Präventionsangeboten oder dem Studio? Wir freuen uns
            auf deine Nachricht oder deinen Anruf.
          </p>
        </header>

        <div className="contact-grid">
          {/* LINKE SPALTE: DIREKTER KONTAKT ZU CARMEN + PARTNER-HINWEIS */}
          <div className="contact-column">
            <section className="contact-card contact-card-carmen">
              <span className="contact-badge-carmen">bodybalance · Studio-Leitung</span>
              <h2 className="contact-card-title">Deine Ansprechperson</h2>

              {data.Contact_Person && (
                <p className="contact-person-name">{data.Contact_Person}</p>
              )}

              <div className="contact-methods">
                {data.Phone_Number && (
                  <a
                    href={`tel:${data.Phone_Number.replace(/\s+/g, '')}`}
                    className="contact-method-item"
                  >
                    <span className="contact-method-label">Telefon</span>
                    <span className="contact-method-value">{data.Phone_Number}</span>
                  </a>
                )}

                {data.Email_Address && (
                  <a
                    href={`mailto:${data.Email_Address}`}
                    className="contact-method-item"
                  >
                    <span className="contact-method-label">E-Mail</span>
                    <span className="contact-method-value">{data.Email_Address}</span>
                  </a>
                )}
              </div>
            </section>

            {/* HINWEIS FÜR SELBSTSTÄNDIGE PARTNER */}
            <aside className="contact-partner-note">
              <h3>Anfrage an einen Partner im Haus?</h3>
              <p>
                Unsere selbstständigen Partner:innen organisieren ihre Kurse und Termine
                eigenverantwortlich. Die jeweiligen Kontaktdaten findest du direkt auf den
                Partner-Profilen.
              </p>
              <Link href="/partner-im-haus" className="contact-partner-link">
                Zu den Partnern im Haus →
              </Link>
            </aside>
          </div>

          {/* RECHTE SPALTE: ADRESSE, KARTE & ANFAHRT */}
          <div className="contact-column">
            <section className="contact-card contact-card-location">
              <h2 className="contact-card-title">Studio-Adresse &amp; Karte</h2>

              {data.Adress_Line ? (
                <p className="contact-address-text">{data.Adress_Line}</p>
              ) : (
                <p className="contact-address-text">Adresse folgt...</p>
              )}

              {data.Maps_Link && (
                <div className="contact-map-wrapper">
                  <TwoClickMap googleMapsUrl={data.Maps_Link} />
                </div>
              )}

              {data.Directions_Text && (
                <div className="contact-directions">
                  <h3>Anfahrt &amp; Parken</h3>
                  <div className="news-article-prose">
                    <CustomBlocksRenderer content={data.Directions_Text} />
                  </div>
                </div>
              )}
            </section>
          </div>
        </div>
      </div>
    </main>
  );
}