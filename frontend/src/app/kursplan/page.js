import WeeklySchedule from '@/components/WeeklySchedule';

export const dynamic = "force-dynamic";

const STRAPI_URL = process.env.NEXT_PUBLIC_STRAPI_URL;

export async function generateMetadata() {
  try {
    // Wir nutzen den von dir getesteten Endpunkt 'global-seo'
    const res = await fetch(`${STRAPI_URL}/api/global-seo?populate[Seo]=*`, { cache: 'no-store' });
    
    if (!res.ok) {
      console.error(`Fetch für Kursplan SEO fehlgeschlagen. Status: ${res.status}`);
      return { title: 'Kursplan | Body Balance Studio' };
    }

    const json = await res.json();
    
    // Daten-Extraktion (berücksichtigt Strapi v4 attributes oder v5 direkte Struktur)
    const data = json.data?.attributes || json.data;
    
    // Wir holen die Seo-Komponente (beachtet Single oder Repeatable)
    const seo = Array.isArray(data?.Seo) ? data.Seo[0] : data?.Seo;

    if (!seo) {
      console.warn("SEO-Daten für Kursplan in Strapi gefunden, aber das Feld 'Seo' scheint leer zu sein.");
    }

    return {
      title: seo?.metaTitle || 'Kursplan | Body Balance Studio',
      description: seo?.metaDescription || 'Unser aktueller Kursplan für Yoga und Balance.',
      alternates: {
        canonical: seo?.metaCanonical || null,
      },
    };
  } catch (error) {
    console.error("Fehler bei Kursplan generateMetadata:", error);
    return { title: 'Kursplan | Body Balance Studio' };
  }
}

async function getSchedule() {
  // 1. Wir definieren die Query mit ALLEN Parametern (Limit, Sortierung, Populate)
  const query = new URLSearchParams({
    'sort[0]': 'Time_Start:asc',
    'populate': '*',
    'pagination[pageSize]': '100', // Hier stellen wir sicher, dass alle 42+ Einträge kommen
  }).toString();

  try {
    // 2. WICHTIG: Die query Variable muss auch an die URL angehängt werden!
    const url = `${STRAPI_URL}/api/schedule-entries?${query}`;
    
    // console.log("Fetching all entries from:", url);

    const res = await fetch(url, { 
      cache: 'no-store'
    });

    if (!res.ok) {
      console.error("Strapi Response Not OK. Status:", res.status);
      return [];
    }

    const json = await res.json();
    // console.log("Gefundene Einträge gesamt:", json.data?.length); // Hier solltest du jetzt "42" sehen
    
    return json.data || [];
  } catch (e) {
    console.error("Netzwerkfehler:", e.message);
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
          <p style={{ textAlign: 'center' }}>Aktuell sind keine Kurse eingetragen.</p>
        ) : (
          <WeeklySchedule entries={scheduleEntries} />
        )}
      </div>
    </main>
  );
}