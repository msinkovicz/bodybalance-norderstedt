import CustomBlocksRenderer from '@/components/CustomBlocksRenderer';
import Image from 'next/image';
import Link from 'next/link';

export const revalidate = 60;

export const metadata = {
  title: 'Unsere Angebote',
  description: 'Entdecke unsere Yoga-Kurse, Massagen und Ausbildungen im Body Balance Studio in Norderstedt.',
};

const STRAPI_URL = process.env.NEXT_PUBLIC_STRAPI_URL;

async function getServices() {
  const query = new URLSearchParams({
    'sort[0]': 'Service_Order:asc',
    'populate[Service_Picture][populate]': '*',
    'populate[instructor][populate]': '*',
    'pagination[pageSize]': '100',
  }).toString();

  try {
    const res = await fetch(`${STRAPI_URL}/api/services?${query}`, {
      next: { revalidate: 60 },
    });
    if (!res.ok) return [];
    const json = await res.json();
    return json.data || [];
  } catch (e) {
    console.error('Fehler beim Laden der Angebote:', e);
    return [];
  }
}

export default async function AngebotePage() {
  const services = await getServices();

  return (
    <main style={{ paddingTop: '60px' }}>
      <div className="container">
        <header style={{ padding: '60px 0', textAlign: 'center' }}>
          <h1 style={{ fontSize: '3.5rem', color: 'var(--primary-color)' }}>
            Unsere Angebote
          </h1>
          <div
            style={{
              width: '60px',
              height: '4px',
              backgroundColor: 'var(--accent-color)',
              margin: '20px auto',
              borderRadius: '2px',
            }}
          ></div>
        </header>

        {services.length === 0 ? (
          <p style={{ textAlign: 'center', opacity: 0.7, padding: '40px 0' }}>
            Aktuell konnten keine Angebote geladen werden. Bitte versuche es später noch einmal.
          </p>
        ) : (
          services.map((service) => (
            <section
              key={service.documentId || service.id}
              id={service.Service_Slug}
              className="service-section-container"
              style={{ scrollMarginTop: '120px' }}
            >
              <h2 className="full-width-title">
                <Link
                  href={`/angebote/${service.Service_Slug}`}
                  style={{ color: 'inherit', textDecoration: 'none' }}
                >
                  {service.Service_Title}
                </Link>
              </h2>

              <div className="service-content-split">
                {/* 1. Bild Bereich */}
                <div
                  className="service-image"
                  style={{ minHeight: '300px', backgroundColor: '#f9f9f9', borderRadius: '15px' }}
                >
                  {service.Service_Picture?.url && (
                    <Image
                      src={`${STRAPI_URL}${service.Service_Picture.url}`}
                      alt={service.Service_Title}
                      width={800}
                      height={600}
                      style={{
                        width: '100%',
                        height: '100%',
                        objectFit: 'cover',
                        borderRadius: '15px',
                      }}
                      unoptimized
                    />
                  )}
                </div>

                {/* 2. Text Bereich */}
                <div className="service-text" style={{ minHeight: '150px' }}>
                  <CustomBlocksRenderer content={service.Service_Description} />

                  {service.instructor && service.instructor.length > 0 && (
                    <div className="instructor-list" style={{ marginTop: '20px' }}>
                      <h3 style={{ fontSize: '1.1rem', marginTop: 0 }}>Deine Kursleiter:</h3>
                      <ul>
                        {service.instructor.map((teacher) => (
                          <li key={teacher.documentId || teacher.id}>
                            <Link href={`/team#${teacher.Team_Slug}`} className="instructor-link">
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
          ))
        )}
      </div>
    </main>
  );
}