import CustomBlocksRenderer from '@/components/CustomBlocksRenderer';
import TwoClickMap from '@/components/TwoClickMap';

export const dynamic = "force-dynamic";

const STRAPI_URL = process.env.NEXT_PUBLIC_STRAPI_URL;

export async function generateMetadata() {
  try {
    const res = await fetch(`${STRAPI_URL}/api/contact?populate[Seo]=*`, { cache: 'no-store' });
    const json = await res.json();
    const data = json.data?.attributes || json.data;
    const seo = Array.isArray(data?.Seo) ? data.Seo[0] : data?.Seo;

    return {
      title: seo?.metaTitle || 'Kontakt | Body Balance Studio',
      description: seo?.metaDescription,
      alternates: {
        canonical: seo?.metaCanonical,
      },
    };
  } catch (e) {
    return { title: 'Kontakt | Body Balance Studio' };
  }
}

async function getContactData() {
  try {
    const res = await fetch(`${STRAPI_URL}/api/contact`, { cache: 'no-store' });
    const json = await res.json();
    return json.data || null;
  } catch (e) {
    console.error("Fehler beim Laden der Kontaktdaten:", e);
    return null;
  }
}

export default async function KontaktPage() {
  const data = await getContactData();

  if (!data) return <p className="container">Kontaktdaten werden geladen...</p>;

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
              <h3>Telefon</h3>
              <a href={`tel:${data.Phone_Number}`} className="cta-link">{data.Phone_Number}</a>
              <br />
              <h3>E-Mail</h3>
              <a href={`mailto:${data.Email_Address}`} className="cta-link">{data.Email_Address}</a>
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
            
            {/* HIER KOMMT DIE NEUE 2-KLICK LÖSUNG ZUM EINSATZ */}
            {data.Maps_Link && (
              <TwoClickMap googleMapsUrl={data.Maps_Link} />
            )}

          </div>
        </div>
      </div>
    </main>
  );
}