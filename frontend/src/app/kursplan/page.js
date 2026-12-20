import { Suspense } from 'react';
import WeeklySchedule from '@/components/WeeklySchedule';
import PartnerDisclaimer from '@/components/PartnerDisclaimer';

export const revalidate = 60;

const STRAPI_URL = process.env.NEXT_PUBLIC_STRAPI_URL;

export async function generateMetadata() {
  try {
    const res = await fetch(`${STRAPI_URL}/api/global-seo?populate[Seo]=*`, {
      next: { revalidate: 60 },
    });

    if (!res.ok) {
      console.error(`Fetch für Kursplan SEO fehlgeschlagen. Status: ${res.status}`);
      return { title: 'Kursplan' };
    }

    const json = await res.json();
    const data = json.data?.attributes || json.data;
    const seo = Array.isArray(data?.Seo) ? data.Seo[0] : data?.Seo;

    const metadata = {
      title: seo?.metaTitle || 'Kursplan',
      description:
        seo?.metaDescription ||
        'Unser aktueller Kursplan für Yoga, Massage und Balance bei bodybalance norderstedt.',
    };

    if (seo?.metaCanonical) {
      metadata.alternates = { canonical: seo.metaCanonical };
    }

    return metadata;
  } catch (error) {
    console.error('Fehler bei Kursplan generateMetadata:', error);
    return { title: 'Kursplan' };
  }
}

async function getSchedule() {
  const query = new URLSearchParams({
    'sort[0]': 'Time_Start:asc',
    populate: '*',
    'pagination[pageSize]': '100',
  }).toString();

  try {
    const res = await fetch(`${STRAPI_URL}/api/schedule-entries?${query}`, {
      next: { revalidate: 60 },
    });

    if (!res.ok) {
      console.error('Strapi Response Not OK. Status:', res.status);
      return [];
    }

    const json = await res.json();
    return json.data || [];
  } catch (e) {
    console.error('Netzwerkfehler beim Laden des Kursplans:', e.message);
    return [];
  }
}

export default async function KursplanPage() {
  const scheduleEntries = await getSchedule();

  return (
    <main style={{ paddingTop: '110px', paddingBottom: '80px', minHeight: '100vh' }}>
      <div className="container-wide">
        <header style={{ marginBottom: '24px' }}>
          <h1
            style={{
              fontSize: 'clamp(2rem, 4vw, 2.8rem)',
              color: 'var(--brand-ocean)',
              margin: '0 0 10px 0',
              fontWeight: 700,
            }}
          >
            Aktueller Kursplan
          </h1>
          <p style={{ color: 'var(--text-muted)', fontSize: '1.05rem', margin: 0, maxWidth: '720px' }}>
            Alle wöchentlichen Kurse im Überblick – wähle einfach deinen Wunschtag aus.
          </p>
        </header>

        <PartnerDisclaimer
          title="Hinweis zu Kursanmeldungen"
          compact
        />

        {scheduleEntries.length === 0 ? (
          <p className="offers-empty-note" style={{ textAlign: 'center', padding: '40px 0' }}>
            Aktuell sind keine Kurse eingetragen.
          </p>
        ) : (
          <Suspense fallback={<p style={{ textAlign: 'center', padding: '40px 0' }}>Kursplan wird geladen …</p>}>
           <WeeklySchedule entries={scheduleEntries} />
          </Suspense>
        )}
      </div>
    </main>
  );
}