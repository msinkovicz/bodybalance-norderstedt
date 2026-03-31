import Image from 'next/image';
// import { BlocksRenderer } from '@strapi/blocks-react-renderer';
import CustomBlocksRenderer from '@/components/CustomBlocksRenderer';
import Link from 'next/link';

export const dynamic = "force-dynamic";

const STRAPI_URL = process.env.NEXT_PUBLIC_STRAPI_URL; 

export async function generateMetadata() {
  try {
    const res = await fetch(`${STRAPI_URL}/api/homepage?populate[Seo]=*`, { cache: 'no-store' });
    const json = await res.json();
    
    // Bei Single Types liegen die Daten in attributes (Strapi v4) oder direkt (v5)
    const data = json.data?.attributes || json.data;
    // Falls Maya Seo als "Repeatable Component" angelegt hat, brauchen wir [0]
    const seo = Array.isArray(data?.Seo) ? data.Seo[0] : data?.Seo;

    return {
      title: seo?.metaTitle || 'Body Balance Studio | Yoga & Wellness',
      description: seo?.metaDescription,
      alternates: {
        canonical: seo?.metaCanonical || 'https://bodybalance-norderstedt.de',
      },
    };
  } catch (e) {
    return { title: 'Body Balance Studio' };
  }
}

async function getHomepageData() {
  try {
    const res = await fetch(`${STRAPI_URL}/api/homepage?populate=*`, { 
      cache: 'no-store' 
    });
    const json = await res.json();
    return json.data || null;
  } catch (e) {
    console.error("Fehler beim Laden der Strapi-Daten:", e);
    return null;
  }
}

async function getServices() {
  try {
    const res = await fetch(
      `${STRAPI_URL}/api/services?populate=*&sort[0]=Service_Order:asc&sort[1]=createdAt:desc`, 
      { cache: 'no-store' }
    );
    const json = await res.json();
    return Array.isArray(json.data) ? json.data : [];
  } catch (e) {
    console.error("Fehler beim Laden der sortierten Homepage-Services:", e);
    return [];
  }
}

export default async function HomePage() {
  const data = await getHomepageData();
  const services = await getServices();

  if (!data) return null;

  return (
    <main>
      {/* HERO SECTION - Mit neuem Farbverlauf */}
      <section className="hero" style={{ 
        /* Verlauf: Lila -> Blau -> Weiß */
        background: `linear-gradient(180deg, 
          var(--hero-gradient-top) 0%, 
          var(--hero-gradient-bottom) 100%)`, 
        color: 'white',
        padding: '120px 0 100px 0',
        textAlign: 'center'
      }}>
        <div className="container" style={{ 
          display: 'flex', 
          flexDirection: 'column', 
          alignItems: 'center',    
          gap: '30px'              
        }}>
          
          {/* 1. Hero Titel oben */}
          <h1 style={{ 
            fontSize: 'clamp(2.5rem, 8vw, 4rem)', 
            maxWidth: '900px',
            lineHeight: '1.1',
            textShadow: '0 2px 10px rgba(0,0,0,0.1)' // Leichte Tiefe für bessere Lesbarkeit auf Verlauf
          }}>
            {data.hero_title}
          </h1>

          {/* 2. Hero Bild in der Mitte */}
          <div style={{ width: '100%', maxWidth: '400px' }}>
            {data.hero_image?.url && (
              <Image 
                src={`${STRAPI_URL}${data.hero_image.url}`} 
                alt="Hero Image"
                width={600}
                height={600}
                style={{ 
                  borderRadius: '16px', 
                  width: '100%', 
                  height: 'auto',
                  boxShadow: '0 20px 40px rgba(0,0,0,0.15)' 
                }}
                unoptimized
              />
            )}
          </div>

          {/* 3. Hero Subtitle/Text unten */}
          <p style={{ 
            fontSize: '1.4rem', 
            maxWidth: '700px', 
            opacity: 0.95,
            lineHeight: '1.6'
          }}>
            {data.hero_subtitle}
          </p>
          
        </div>
      </section>

      <div className="cta-container">
        <Link href="/kursplan" className="cta-button">
          Zum aktuellen Wochenplan
          <span className="icon">🗓️</span>
        </Link>
      </div>

      {/* ABOUT SECTION - Startet jetzt direkt auf dem weißen Ende des Verlaufs */}
      <section style={{ padding: '80px 0', backgroundColor: '#ffffff' }}>
        <div className="container">
          <h2 style={{ fontSize: '2.5rem', marginBottom: '30px', color: 'var(--primary-color)' }}>
            {data.section_about_headline}
          </h2>
          <div className="about-text">
            {data.section_about_text ? (
              <CustomBlocksRenderer content={data.section_about_text} />
            ) : (
              <p>Inhalt folgt...</p>
            )}
          </div>
        </div>
      </section>

      <section className="container" style={{ paddingBottom: '80px' }}>
        <h2 style={{ marginBottom: '30px' }}>Unsere Angebote</h2>
        
        <div className="services-grid" style={{ display: 'flex', gap: '20px', flexWrap: 'wrap' }}>
          {services.length > 0 ? (
            services.map((service) => (
              <div key={service.id} className="service-card" style={{ 
                border: '1px solid #eee', 
                padding: '30px', 
                borderRadius: '12px',
                flex: '1 1 300px',
                backgroundColor: 'var(--card-bg, #f9f9f9)',
                boxShadow: '0 4px 12px rgba(0,0,0,0.05)'
              }}>
                <h3 style={{ color: 'var(--primary-color)', marginBottom: '15px' }}>{service.Service_Title}</h3>
                <p style={{ marginBottom: '20px', lineHeight: '1.5' }}>{service.Service_Short_Teaser}</p>
                <a href={`/angebote#${service.Service_Slug}`} style={{ fontWeight: '600', color: 'var(--accent-color, #3b82f6)' }}>
                  Mehr erfahren →
                </a>
              </div>
            ))
          ) : (
            <p>Momentan sind keine Services in Strapi veröffentlicht.</p>
          )}
        </div>
      </section>
    </main>
  );
}