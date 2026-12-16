// frontend/src/components/PartnerDisclaimer.js

export default function PartnerDisclaimer({ title = 'Transparenz-Hinweis', compact = false }) {
  return (
    <div
      style={{
        backgroundColor: 'var(--surface-color)',
        border: '1px solid var(--border-subtle)',
        borderLeft: '4px solid var(--brand-indigo)',
        borderRadius: 'var(--radius-md)',
        padding: compact ? '14px 18px' : '20px 24px',
        margin: compact ? '16px 0' : '24px 0 32px 0',
        display: 'flex',
        gap: '14px',
        alignItems: 'flex-start',
      }}
    >
      <span
        aria-hidden="true"
        style={{
          color: 'var(--brand-indigo)',
          fontWeight: 700,
          fontSize: '1.1rem',
          lineHeight: 1.4,
        }}
      >
        ⓘ
      </span>
      <div style={{ fontSize: compact ? '0.88rem' : '0.95rem', color: 'var(--text-color)' }}>
        <strong style={{ color: 'var(--brand-ocean)', display: 'block', marginBottom: '4px' }}>
          {title}
        </strong>
        <p style={{ margin: 0, color: 'var(--text-muted)', lineHeight: 1.55 }}>
          Die hier aufgeführten Partner:innen und Praxen nutzen die Räume der bodybalance als
          eigenständige, freiberufliche Anbieter auf eigene Rechnung. Vertragspartner für
          Anmeldung, Buchung und Durchführung ist ausschließlich die jeweilige Kursleitung oder
          Therapeut:in.
        </p>
      </div>
    </div>
  );
}