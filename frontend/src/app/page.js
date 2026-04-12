import Image from 'next/image';
import CustomBlocksRenderer from '@/components/CustomBlocksRenderer';
import Link from 'next/link';
import NewsSlider from '@/components/NewsSlider';

export const dynamic = "force-dynamic";

const STRAPI_URL = process.env.NEXT_PUBLIC_STRAPI_URL; 

// 1. Metadaten Generierung
export async function generateMetadata() {
  try {
    const res = await fetch(`${STRAPI_URL}/api/homepage?populate[Seo]=*`, { cache: 'no-store' });
    const json = await res.json();
    
    const data = json.data?.attributes || json.data;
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

// 2. Daten-Abrufe
async function getHomepageData() {
  try {
    const res = await fetch(`${STRAPI_URL}/api/homepage?populate=*`, { cache: 'no-store' });
    const json = await res.json();
    return json.data || null;
  } catch (e) {
    console.error("Fehler beim Laden der Strapi-Daten:", e);
    return null;
  }
}

async function getServices() {
  // Wir nutzen URLSearchParams für eine saubere Strukturierung der Anfrage
  const query = new URLSearchParams({
    'populate': '*',
    'sort[0]': 'Service_Order:asc',
    'sort[1]': 'createdAt:desc',
    'pagination[pageSize]': '100', // Hier setzen wir das Limit hoch
  }).toString();

  try {
    const res = await fetch(
      `${STRAPI_URL}/api/services?${query}`, 
      { cache: 'no-store' }
    );
    const json = await res.json();
    return Array.isArray(json.data) ? json.data : [];
  } catch (e) {
    console.error("Fehler beim Laden der Services:", e);
    return [];
  }
}

async function getLatestNews() {
  const today = new Date().toISOString();
  const query = new URLSearchParams({
    'sort[0]': 'SortIndex:desc',
    'filters[$or][0][ExpirationDate][$gte]': today,
    'filters[$or][1][ExpirationDate][$null]': 'true',
    'populate': '*',
    'pagination[pageSize]': '6', 
  }).toString();

  try {
    const res = await fetch(`${STRAPI_URL}/api/news?${query}`, { cache: 'no-store' });
    const json = await res.json();
    return json.data || [];
  } catch (e) {
    console.error("Fehler beim Laden der Slider-News:", e);
    return [];
  }
}

// 3. Haupt-Komponente
export default async function HomePage() {
  const data = await getHomepageData();
  const services = await getServices();
  const news = await getLatestNews();

  if (!data) return null;

  return (
    <main>
      {/* HERO SECTION */}
      <section className="hero" style={{ 
        background: `linear-gradient(180deg, var(--hero-gradient-top) 0%, var(--hero-gradient-bottom) 100%)`, 
        color: 'white',
        padding: '120px 0 100px 0',
        textAlign: 'center'
      }}>
        <div className="container" style={{ display: 'flex', flexDirection: 'column', alignItems: 'center', gap: '30px' }}>
          <h1 style={{ fontSize: 'clamp(2.5rem, 8vw, 4rem)', maxWidth: '900px', lineHeight: '1.1' }}>
            {data.hero_title}
          </h1>
          <div style={{ width: '100%', maxWidth: '400px' }}>
            {data.hero_image?.url && (
              <Image 
                src={`${STRAPI_URL}${data.hero_image.url}`} 
                alt="Hero Image"
                width={600}
                height={600}
                style={{ borderRadius: '16px', width: '100%', height: 'auto', boxShadow: '0 20px 40px rgba(0,0,0,0.15)' }}
                unoptimized
              />
            )}
          </div>
          <p style={{ fontSize: '1.4rem', maxWidth: '700px', opacity: 0.95, lineHeight: '1.6' }}>
            {data.hero_subtitle}
          </p>
        </div>
      </section>

      {/* ABOUT SECTION */}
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

      {/* NEWS SLIDER KÖNIGSLÖSUNG */}
      <NewsSlider news={news} strapiUrl={STRAPI_URL} />
      
      {/* CTA SECTION */}
      <div className="cta-container" style={{ marginTop: '40px' }}>
        <Link href="/kursplan" className="cta-button">
          Zum aktuellen Wochenplan
          <span className="icon">🗓️</span>
        </Link>
      </div>

      {/* SERVICES SECTION */}
      <section className="container" style={{ padding: '80px 0' }}>
        <h2 style={{ fontSize: '2.5rem', marginBottom: '30px', color: 'var(--primary-color)' }}>Unsere Angebote</h2>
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

      {/* CSS für saubere Hover-Effekte auf den Pfeilen & Ausblenden der Scrollbar */}
      <style dangerouslySetInnerHTML={{ __html: `
        #news-slider::-webkit-scrollbar { display: none; }
        .slider-nav a:hover { background-color: var(--accent-color) !important; color: white !important; border-color: var(--accent-color) !important; }
      `}} />
    </main>
  );
}