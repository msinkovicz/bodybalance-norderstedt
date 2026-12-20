import Image from 'next/image';
import Link from 'next/link';
import NewsSlider from '@/components/NewsSlider';
import HeroSlider from '@/components/HeroSlider';

export const revalidate = 60;

const STRAPI_URL = process.env.NEXT_PUBLIC_STRAPI_URL;

// Die vier Marken-Säulen (aus dem Brand-Guide)
const PILLARS = [
  {
    title: 'Gesundheit',
    text: 'Zertifizierte Präventionskurse und ganzheitliche Begleitung für dein Wohlbefinden.',
    accent: 'purple',
  },
  {
    title: 'Bewegung',
    text: 'Hatha Yoga, Vinyasa Flows, Yin Yoga, Aerial Yoga und freier Tanz.',
    accent: 'blue',
  },
  {
    title: 'Achtsamkeit',
    text: 'Raum zum Innehalten, tiefen Durchatmen und bewussten Ankommen.',
    accent: 'purple',
  },
  {
    title: 'Balance',
    text: 'Harmonie für Körper, Geist und Nervensystem mitten im Alltag.',
    accent: 'blue',
  },
];

// 1. Daten-Abrufe
async function getHomepageData() {
  try {
    const res = await fetch(`${STRAPI_URL}/api/homepage?populate=*`, {
      next: { revalidate: 60 },
    });
    if (!res.ok) {
      console.error(`Strapi-Fehler beim Laden der Startseite: HTTP ${res.status}`);
      return null;
    }
    const json = await res.json();
    return json.data?.attributes || json.data || null;
  } catch (e) {
    console.error('Fehler beim Laden der Startseiten-Daten:', e);
    return null;
  }
}

async function getServices() {
  const query = new URLSearchParams({
    populate: '*',
    'sort[0]': 'Service_Order:asc',
    'sort[1]': 'createdAt:desc',
    'pagination[pageSize]': '100',
  }).toString();

  try {
    const res = await fetch(`${STRAPI_URL}/api/services?${query}`, {
      next: { revalidate: 60 },
    });
    if (!res.ok) {
      console.error(`Strapi-Fehler beim Laden der Services: HTTP ${res.status}`);
      return [];
    }
    const json = await res.json();
    return Array.isArray(json.data) ? json.data : [];
  } catch (e) {
    console.error('Fehler beim Laden der Services:', e);
    return [];
  }
}

async function getLatestNews() {
  const today = new Date().toISOString();
  const query = new URLSearchParams({
    'sort[0]': 'SortIndex:desc',
    'filters[$or][0][ExpirationDate][$gte]': today,
    'filters[$or][1][ExpirationDate][$null]': 'true',
    populate: '*',
    'pagination[pageSize]': '6',
  }).toString();

  try {
    const res = await fetch(`${STRAPI_URL}/api/news?${query}`, {
      next: { revalidate: 60 },
    });
    if (!res.ok) {
      console.error(`Strapi-Fehler beim Laden der Slider-News: HTTP ${res.status}`);
      return [];
    }
    const json = await res.json();
    return Array.isArray(json.data) ? json.data : [];
  } catch (e) {
    console.error('Fehler beim Laden der Slider-News:', e);
    return [];
  }
}

// Hilfsfunktion: Strapi-Bild-URL sicher auslesen (unterstützt v4 & v5 Struktur)
function getMediaUrl(media) {
  const url = media?.url || media?.data?.attributes?.url || media?.data?.url;
  if (!url) return null;
  return url.startsWith('http') ? url : `${STRAPI_URL}${url}`;
}

// Hilfsfunktion: Strapi Single- oder Multiple-Media sicher als Array auslesen
function getMediaList(media, fallbackAlt = 'bodybalance norderstedt') {
  if (!media) return [];
  const rawList = Array.isArray(media)
    ? media
    : Array.isArray(media.data)
      ? media.data
      : [media];

  return rawList
    .map((item) => {
      const attrs = item?.attributes || item;
      const url = getMediaUrl(attrs);
      if (!url) return null;
      return {
        url,
        alt: attrs?.alternativeText || fallbackAlt,
      };
    })
    .filter(Boolean);
}

// Hilfsfunktion: Datum lesbar auf Deutsch formatieren
function formatDate(dateString) {
  if (!dateString) return null;
  const date = new Date(dateString);
  if (Number.isNaN(date.getTime())) return null;
  return date.toLocaleDateString('de-DE', {
    day: 'numeric',
    month: 'long',
    year: 'numeric',
  });
}

// 2. Metadaten Generierung
export async function generateMetadata() {
  const data = await getHomepageData();
  const seo = Array.isArray(data?.Seo) ? data.Seo[0] : data?.Seo;

  return {
    title: {
      absolute: seo?.metaTitle || 'bodybalance norderstedt | Yoga, Massage & Balance',
    },
    description:
      seo?.metaDescription ||
      'Dein Ort für Yoga, Massage und innere Balance in Norderstedt.',
    alternates: {
      canonical: seo?.metaCanonical || 'https://bodybalance-norderstedt.de',
    },
  };
}

// 3. Haupt-Komponente
export default async function HomePage() {
  const [data, services, news] = await Promise.all([
    getHomepageData(),
    getServices(),
    getLatestNews(),
  ]);

  if (!data) {
    return (
      <main style={{ paddingTop: '120px' }}>
        <div className="container-wide">
          <p style={{ textAlign: 'center', opacity: 0.7, padding: '40px 0' }}>
            Aktuell konnten die Inhalte der Startseite nicht geladen werden. Bitte versuche es später noch einmal.
          </p>
        </div>
      </main>
    );
  }

  // Hero-Bilder erst aufbereiten, wenn sicher ist, dass "data" existiert
  const heroImages = getMediaList(
    data.hero_image,
    data.hero_title || 'bodybalance norderstedt'
  );

  // Angebote aufteilen für dynamische Zähler & Vorschaubilder
  const carmenServices = services.filter((s) => (s.attributes || s).is_carmen_offer === true);
  const partnerServices = services.filter((s) => (s.attributes || s).is_carmen_offer !== true);

  const carmenPreviewImg =
    getMediaUrl(data.path_carmen_image) ||
    getMediaUrl(
      carmenServices.find((s) => getMediaUrl((s.attributes || s).Service_Picture))?.Service_Picture
    );

  const partnerPreviewImg =
    getMediaUrl(data.path_partner_image) ||
    getMediaUrl(
      partnerServices.find((s) => getMediaUrl((s.attributes || s).Service_Picture))?.Service_Picture
    );

  // Einzelner News-Beitrag für die adaptive Highlight-Karte
  const singleNews = news.length === 1 ? news[0].attributes || news[0] : null;
  const singleNewsImg = singleNews
    ? getMediaUrl(singleNews.FeaturedImage || singleNews.Image)
    : null;
  const singleNewsSlug = singleNews?.News_slug || singleNews?.Slug;

  return (
    <main>
      {/* 1. ATMOSPHÄRISCHER HERO */}
      <section className="home-hero">
        <div className="container-wide home-hero-grid">
          <div className="home-hero-content">
            <span className="home-hero-eyebrow">bodybalance Norderstedt</span>
            <h1 className="home-hero-title">{data.hero_title}</h1>
            {data.hero_subtitle && (
              <p className="home-hero-subtitle">{data.hero_subtitle}</p>
            )}
            <div className="home-hero-actions">
              <Link href="/kursplan" className="home-btn-primary">
                Zum aktuellen Kursplan
              </Link>
              <Link href="/angebote" className="home-btn-ghost">
                Alle Angebote entdecken
              </Link>
            </div>
          </div>
          <HeroSlider images={heroImages} />

        </div>
      </section>

      {/* 2. DIE 4 SÄULEN (ORIENTIERUNG) */}
      <section className="home-section home-pillars-section">
        <div className="container-wide">
          <div className="home-center-header">
            <h2 className="home-section-title">
              {data.section_about_headline || 'Ganzheitlich. Achtsam. Professionell.'}
            </h2>
            <p className="home-section-lead">
              Die vier Säulen bei bodybalance Norderstedt
            </p>
          </div>

          <div className="home-pillars-grid">
            {PILLARS.map((pillar) => (
              <div
                key={pillar.title}
                className={`home-pillar-card pillar-${pillar.accent}`}
              >
                <h3>{pillar.title}</h3>
                <p>{pillar.text}</p>
              </div>
            ))}
          </div>
        </div>
      </section>

      {/* 3. ZWEI WEGE BEI BODYBALANCE (ERSETZT DIE 29-KARTEN-LISTE) */}
      <section className="home-section home-paths-section">
        <div className="container-wide">
          <div className="home-center-header">
            <h2 className="home-section-title">Zwei Wege bei bodybalance</h2>
            <p className="home-section-lead">
              Ob direkt bei Gründerin Carmen Sinkovicz oder bei unseren selbstständigen Partnern im Haus.
            </p>
          </div>

          <div className="home-paths-grid">
            {/* KARTE LINKS: CARMEN */}
            <article className="home-path-card path-carmen">
              <div className="home-path-media">
                {carmenPreviewImg ? (
                  <Image
                    src={carmenPreviewImg}
                    alt="Angebote von Carmen Sinkovicz"
                    width={640}
                    height={360}
                    className="home-path-img"
                    unoptimized
                  />
                ) : (
                  <div className="home-path-placeholder path-placeholder-carmen" />
                )}
                <span className="home-path-badge badge-carmen">
                  bodybalance · Carmen Sinkovicz
                </span>
              </div>

              <div className="home-path-body">
                <h3>Angebote von Carmen Sinkovicz</h3>
                <p>
                  ZPP-krankenkassenzertifizierte Hatha-Yoga-Kurse, Präventionskurse,
                  Ayurveda, Shiatsu, Massagen &amp; ganzheitliches Coaching.
                </p>
                <div className="home-path-footer">
                  <Link href="/angebote" className="home-path-btn btn-carmen">
                    Carmens Angebote entdecken →
                  </Link>
                  <Link href="/ueber-carmen" className="home-path-sublink">
                    Über Carmen
                  </Link>
                </div>
              </div>
            </article>

            {/* KARTE RECHTS: PARTNER IM HAUS */}
            <article className="home-path-card path-partner">
              <div className="home-path-media">
                {partnerPreviewImg ? (
                  <Image
                    src={partnerPreviewImg}
                    alt="Selbstständige Partner im Haus"
                    width={640}
                    height={360}
                    className="home-path-img"
                    unoptimized
                  />
                ) : (
                  <div className="home-path-placeholder path-placeholder-partner" />
                )}
                <span className="home-path-badge badge-partner">
                  Selbstständige Partner im Haus
                </span>
              </div>

              <div className="home-path-body">
                <h3>Selbstständige Partner im Haus</h3>
                <p>
                  Yin Yoga &amp; Klang, Aerial Yoga, Yoga für Senioren, Salsa &amp; Bachata,
                  Paarkurse und therapeutische Angebote unserer Partner
                  {partnerServices.length > 0 ? ` (${partnerServices.length} Angebote)` : ''}.
                </p>
                <div className="home-path-footer">
                  <Link href="/angebote?anbieter=partner" className="home-path-btn btn-partner">
                    Alle Partner &amp; Kurse ansehen →
                  </Link>
                  <Link href="/partner-im-haus" className="home-path-sublink">
                    Partner kennenlernen
                  </Link>
                </div>
              </div>
            </article>
          </div>
        </div>
      </section>

      {/* 4. AKTUELLES (ADAPTIV: 1 BEITRAG = HIGHLIGHT-KARTE, 2+ = SLIDER) */}
      {news.length === 1 && singleNews && (
        <section className="home-section home-news-single-section">
          <div className="container-wide">
            <div className="home-news-header">
              <h2 className="home-section-title" style={{ marginBottom: 0 }}>
                Aktuelles
              </h2>
              <Link href="/aktuelles" className="home-section-all-link">
                Alle Beiträge →
              </Link>
            </div>

            <article className={`home-news-highlight ${singleNewsImg ? 'has-image' : ''}`}>
              {singleNewsImg && (
                <div className="home-news-highlight-media">
                  <Image
                    src={singleNewsImg}
                    alt={singleNews.Title || 'Aktuelles'}
                    width={520}
                    height={320}
                    className="home-news-highlight-img"
                    unoptimized
                  />
                </div>
              )}

              <div className="home-news-highlight-body">
                <div className="home-news-meta">
                  {formatDate(singleNews.PublishedDate || singleNews.publishedAt) && (
                    <span>{formatDate(singleNews.Date || singleNews.publishedAt)}</span>
                  )}
                </div>
                <h3>{singleNews.Title}</h3>
                {singleNews.Teaser && <p>{singleNews.Teaser}</p>}
                {singleNewsSlug && (
                  <Link
                    href={`/aktuelles/${singleNewsSlug}`}
                    className="home-service-link"
                  >
                    Weiterlesen →
                  </Link>
                )}
              </div>
            </article>
          </div>
        </section>
      )}

      {news.length > 1 && (
        <section className="home-news-wrapper">
          <NewsSlider news={news} strapiUrl={STRAPI_URL} />
        </section>
      )}

      {/* 5. ABSCHLUSS-CTA */}
      <section className="home-cta-band">
        <div className="container-wide">
          <div className="home-cta-box-centered">
            <h2 className="home-cta-title">Bereit für deine Auszeit?</h2>
            <p className="home-cta-text">
              Finde deinen passenden Kurs im Wochenplan oder nimm ganz unverbindlich Kontakt zu uns auf.
            </p>
            <div className="home-cta-actions">
              <Link href="/kursplan" className="service-cta-primary">
                Zum Wochenplan
              </Link>
              <Link href="/kontakt" className="service-cta-secondary">
                Kontakt aufnehmen
              </Link>
            </div>
          </div>
        </div>
      </section>

      <style
        dangerouslySetInnerHTML={{
          __html: `
        #news-slider::-webkit-scrollbar { display: none; }
        .slider-nav a:hover { background-color: var(--accent-color) !important; color: white !important; border-color: var(--accent-color) !important; }
      `,
        }}
      />
    </main>
  );
}