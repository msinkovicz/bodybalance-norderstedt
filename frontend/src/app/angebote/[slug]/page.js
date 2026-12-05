import CustomBlocksRenderer from '@/components/CustomBlocksRenderer';
import Image from 'next/image';
import Link from 'next/link';
import { notFound } from 'next/navigation';

export const revalidate = 60;

const STRAPI_URL = process.env.NEXT_PUBLIC_STRAPI_URL;

async function getService(slug) {
  const query = new URLSearchParams({
    'filters[Service_Slug][$eq]': slug,
    populate: '*',
  }).toString();

  try {
    const res = await fetch(`${STRAPI_URL}/api/services?${query}`, {
      next: { revalidate: 60 },
    });
    if (!res.ok) {
      console.error(`Strapi-Fehler bei Slug "${slug}": HTTP ${res.status}`);
      return null;
    }
    const json = await res.json();
    return json.data?.[0] || null;
  } catch (e) {
    console.error('Fehler beim Laden des Angebots:', e);
    return null;
  }
}

// Metadaten für die spezifische Landingpage generieren
export async function generateMetadata({ params }) {
  const { slug } = await params;
  const service = await getService(slug);

  if (!service) {
    return { title: 'Angebot nicht gefunden' };
  }

  const seo = Array.isArray(service.Seo) ? service.Seo[0] : service.Seo;

  return {
    title: seo?.metaTitle || service.Service_Title || 'Angebot',
    description: seo?.metaDescription || 'Entdecke unsere zertifizierten Gesundheitskurse bei bodybalance norderstedt.',
  };
}

export default async function ServiceLandingPage({ params }) {
  const { slug } = await params;
  const service = await getService(slug);

  if (!service) {
    notFound();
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
              <CustomBlocksRenderer content={service.Service_Description} />

              {/* Kursleiter-Liste */}
              {service.instructor && service.instructor.length > 0 && (
                <div className="instructor-list" style={{ marginTop: '30px' }}>
                  <h2 style={{ fontSize: '1.1rem', marginTop: 0 }}>Deine Kursleiter:</h2>
                  <ul style={{ listStyle: 'none', padding: 0 }}>
                    {service.instructor.map((teacher) => (
                      <li key={teacher.documentId || teacher.id} style={{ marginBottom: '10px' }}>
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