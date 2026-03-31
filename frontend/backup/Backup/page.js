import './globals.css'; // Wir importieren das Standard-Design

export default function Home() {
  return (
    <main style={{ 
      display: 'flex', 
      flexDirection: 'column', 
      alignItems: 'center', 
      padding: '4rem' 
    }}>
      <div style={{ 
        border: '2px solid #0070f3', 
        padding: '2rem', 
        borderRadius: '12px',
        textAlign: 'center' 
      }}>
        <h1 style={{ fontSize: '2.5rem', marginBottom: '1rem' }}>
          Pascal & Team: System Check
        </h1>
        <p style={{ fontSize: '1.2rem', color: '#666' }}>
          Die Verzeichnisstruktur <strong>src/app/</strong> wurde korrekt erkannt.
        </p>
        <div style={{ marginTop: '2rem', textAlign: 'left', display: 'inline-block' }}>
          <p>✅ Pfad: <code>/volume1/frontend/src/app/page.js</code></p>
          <p>✅ Umgebung: Raspberry Pi (Docker)</p>
          <p>✅ Modus: JavaScript (Standard)</p>
        </div>
      </div>
    </main>
  );
}