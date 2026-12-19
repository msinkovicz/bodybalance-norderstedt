'use client';

import { useState } from 'react';
import Link from 'next/link';

function isValidGoogleMapsUrl(url) {
  if (!url || typeof url !== 'string') return false;
  try {
    const parsed = new URL(url);
    if (parsed.protocol !== 'https:') return false;
    const isGoogleMapsEmbed =
      parsed.hostname === 'www.google.com' && parsed.pathname.startsWith('/maps/embed');
    const isMapsSubdomain = parsed.hostname === 'maps.google.com';
    return isGoogleMapsEmbed || isMapsSubdomain;
  } catch {
    return false;
  }
}

export default function TwoClickMap({ googleMapsUrl }) {
  const [isLoaded, setIsLoaded] = useState(false);

  // Fallback, falls kein gültiger Google-Maps-Link übergeben wurde
  if (!isValidGoogleMapsUrl(googleMapsUrl)) return null;

  if (isLoaded) {
    // Erst nach aktivem Klick wird das iFrame geladen
    return (
      <div className="map-container active">
        <iframe
          src={googleMapsUrl}
          width="100%"
          height="100%"
          style={{ border: 0, filter: 'grayscale(0.3) sepia(0.1)' }}
          allowFullScreen
          loading="lazy"
          referrerPolicy="no-referrer-when-downgrade"
          title="Google Maps Standort"
        ></iframe>
      </div>
    );
  }

  // DSGVO-konformer Platzhalter vor der Einwilligung
  return (
    <div className="map-container placeholder">
      <div className="map-privacy-content">
        <svg
          xmlns="http://www.w3.org/2000/svg"
          width="42"
          height="42"
          viewBox="0 0 24 24"
          fill="none"
          stroke="var(--primary-color)"
          strokeWidth="2"
          strokeLinecap="round"
          strokeLinejoin="round"
          style={{ marginBottom: '12px' }}
          aria-hidden="true"
        >
          <path d="M21 10c0 7-9 13-9 13s-9-6-9-13a9 9 0 0 1 18 0z"></path>
          <circle cx="12" cy="10" r="3"></circle>
        </svg>

        <p style={{ margin: '0 0 10px 0', fontSize: '0.92rem', lineHeight: 1.55 }}>
          Um deine Privatsphäre zu schützen, wird die Karte erst nach deiner Einwilligung geladen.
          Mit einem Klick auf „Karte laden“ willigst du ein, dass eine Verbindung zu den Servern
          von Google (Google Ireland Limited / Google LLC, USA) hergestellt wird und dabei
          personenbezogene Daten (z. B. deine IP-Adresse) übertragen werden.
        </p>

        <p style={{ margin: '0 0 18px 0', fontSize: '0.86rem' }}>
          Weitere Informationen findest du in unserer{' '}
          <Link
            href="/datenschutz"
            style={{ color: 'var(--primary-color)', textDecoration: 'underline' }}
          >
            Datenschutzerklärung
          </Link>
          .
        </p>

        <button
          type="button"
          className="cta-button"
          onClick={() => setIsLoaded(true)}
        >
          Karte laden
        </button>
      </div>
    </div>
  );
}