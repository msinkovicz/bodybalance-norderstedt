import CustomBlocksRenderer from '@/components/CustomBlocksRenderer';
import Image from 'next/image';
import Link from 'next/link';

export const dynamic = "force-dynamic";

const STRAPI_URL = process.env.NEXT_PUBLIC_STRAPI_URL;

// Metadaten für die spezifische Landingpage generieren
export async function generateMetadata({ params }) {
  const { slug } = await params;
  try {
    const res = await fetch(`${STRAPI_URL}/api/services?filters[Service_Slug][$eq]=${slug}&populate[Seo]=*`, { cache: 'no-store' });
    const json = await res.json();
    const service = json.data?.[0];
    const seo = service?.Seo?.[0];

    return {
      title: seo?.metaTitle || `${service?.Service_Title || 'Angebot'} | Body Balance Studio`,
      description: seo?.metaDescription || 'Entdecke unsere zertifizierten Gesundheitskurse.',
    };
  } catch (error) {
    return { title: 'Angebot | Body Balance Studio' };
  }
}

export default async function ServiceLandingPage({ params }) {
  const { slug } = await params;
  
  // Daten laden (exakt wie in deiner page.js mit populate=*)
  const url = `${STRAPI_URL}/api/services?filters[Service_Slug][$eq]=${slug}&populate=*`;
  
  let service = null;
  try {
    const res = await fetch(url, { cache: 'no-store' });
    const json = await res.json();
    service = json.data?.[0];
  } catch (e) {
    console.error("Fehler beim Laden:", e);
  }

  if (!service) {
    return (
      <main className="kursplan-main">
        <div className="container" style={{ paddingTop: '100px' }}>
          <Link href="/angebote" className="back-to-overview">← Zurück zur Übersicht</Link>
          <p style={{ marginTop: '20px' }}>Angebot nicht gefunden.</p>
        </div>
      </main>
    );
  }

  return (
    <main style={{ paddingTop: '60px' }}>
      <div className="container">
        
        {/* Zurück-Button */}
        <div className="back-button-wrapper" style={{ marginBottom: '40px' }}>
          <Link href={`/angebote#${service.Service_Slug}`} className="back-to-overview">
            <span className="arrow">←</span> Zurück zur Übersicht
          </Link>
        </div>

        <section className="service-section-container">
          <h1 className="full-width-title">{service.Service_Title}</h1>
          
          <div className="service-content-split">
            {/* Bild-Bereich */}
            <div className="service-image">
              {service.Service_Picture?.url && (
                <Image 
                  src={`${STRAPI_URL}${service.Service_Picture.url}`} 
                  alt={service.Service_Title}
                  width={800}
                  height={600}
                  style={{ width: '100%', height: '100%', objectFit: 'cover' }}
                  unoptimized
                />
              )}
            </div>

            {/* Beschreibungs-Bereich */}
            <div className="service-text">
                {/* KEIN Wrapper mehr, einfach direkt aufrufen! */}
                <CustomBlocksRenderer content={service.Service_Description} />

              {/* Kursleiter-Liste (Exakt wie in deiner page.js) */}
              {service.instructor && service.instructor.length > 0 && (
                <div className="instructor-list" style={{ marginTop: '30px' }}>
                  <h4>Deine Kursleiter:</h4>
                  <ul style={{ listStyle: 'none', padding: 0 }}>
                    {service.instructor.map((teacher) => (
                      <li key={teacher.documentId || teacher.id} style={{ marginBottom: '10px' }}>
                        {/* WICHTIG: Hier nutzen wir den Team_Slug für die neue Landingpage */}
                        <Link href={`/team/${teacher.Team_Slug}`} className="instructor-link">
                          {teacher.Team_Name}
                          <span className="arrow"> →</span>
                        </Link>
                      </li>
                    ))}
                  </ul>
                </div>
              )}
            </div>
          </div>
        </section>
      </div>
    </main>
  );
}