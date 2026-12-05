import WeeklySchedule from '@/components/WeeklySchedule';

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
    <main style={{ paddingTop: '100px', minHeight: '100vh' }}>
      <div className="container">
        <header style={{ marginBottom: '40px', textAlign: 'center' }}>
          <h1 className="full-width-title">Kursplan</h1>
        </header>

        <p style={{ textAlign: 'left', marginBottom: '30px' }}>
          Bitte beachte, dass alle Kursleiterinnen und Kursleiter selbstständig ihre Kurse verwalten.
          Wenn Du Informationen zu einem bestimmten Kurs benötigst, wende Dich bitte direkt an die Kursleitung.
          Die Kontaktdaten findest du, wenn du dem Link mit dem Kursleitungsnamen folgst. Vielen Dank für dein Verständnis!
        </p>

        {scheduleEntries.length === 0 ? (
          <p style={{ textAlign: 'center', opacity: 0.7, padding: '40px 0' }}>
            Aktuell sind keine Kurse eingetragen.
          </p>
        ) : (
          <WeeklySchedule entries={scheduleEntries} />
        )}
      </div>
    </main>
  );
}