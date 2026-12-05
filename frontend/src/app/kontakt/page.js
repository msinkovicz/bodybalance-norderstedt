import CustomBlocksRenderer from '@/components/CustomBlocksRenderer';
import TwoClickMap from '@/components/TwoClickMap';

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
      <main style={{ paddingTop: '80px' }}>
        <div className="container">
          <p style={{ textAlign: 'center', opacity: 0.7, padding: '40px 0' }}>
            Aktuell konnten keine Kontaktdaten geladen werden. Bitte versuche es später noch einmal.
          </p>
        </div>
      </main>
    );
  }

  return (
    <main style={{ paddingTop: '80px' }}>
      <div className="container">
        <header style={{ marginBottom: '60px' }}>
          <h1 className="full-width-title">Kontakt</h1>
        </header>

        <div className="contact-split">
          <div className="contact-info">
            <div className="info-block">
              <h2>Deine Ansprechperson</h2>
              <p>{data.Contact_Person}</p>
            </div>

            <div className="info-block">
              {data.Phone_Number && (
                <>
                  <h3>Telefon</h3>
                  <a
                    href={`tel:${data.Phone_Number.replace(/\s+/g, '')}`}
                    className="cta-link"
                  >
                    {data.Phone_Number}
                  </a>
                  <br />
                </>
              )}
              {data.Email_Address && (
                <>
                  <h3>E-Mail</h3>
                  <a href={`mailto:${data.Email_Address}`} className="cta-link">
                    {data.Email_Address}
                  </a>
                </>
              )}
            </div>

            <div className="info-block">
              <h3>Anfahrt</h3>
              {data.Directions_Text ? (
                <div className="rich-text-container">
                  <CustomBlocksRenderer content={data.Directions_Text} />
                </div>
              ) : (
                <p>Anfahrt folgt...</p>
              )}
            </div>
          </div>

          <div className="contact-map-side">
            <div className="address-box">
              <h2>Unsere Adresse</h2>
              {data.Adress_Line ? (
                <p style={{ whiteSpace: 'pre-line', lineHeight: '1.8' }}>
                  {data.Adress_Line}
                </p>
              ) : (
                <p>Adresse folgt...</p>
              )}
            </div>

            {data.Maps_Link && <TwoClickMap googleMapsUrl={data.Maps_Link} />}
          </div>
        </div>
      </div>
    </main>
  );
}