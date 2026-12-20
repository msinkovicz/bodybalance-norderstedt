"use client";

import { useState } from 'react';
import Image from 'next/image';

// Extrahiert die 11-stellige Video-ID aus allen gängigen YouTube-URLs
function extractYouTubeId(url) {
  if (!url) return null;
  const match = url.match(
    /(?:youtube\.com\/(?:watch\?v=|embed\/|shorts\/)|youtu\.be\/)([a-zA-Z0-9_-]{11})/
  );
  return match ? match[1] : null;
}

export default function YouTubeEmbed({ url, title = 'Video abspielen', posterUrl = null }) {
  const [isLoaded, setIsLoaded] = useState(false);
  const videoId = extractYouTubeId(url);

  if (!videoId) return null;

  return (
    <div className="yt-embed-wrapper">
      {isLoaded ? (
        <iframe
          className="yt-embed-iframe"
          src={`https://www.youtube-nocookie.com/embed/${videoId}?autoplay=1&rel=0`}
          title={title}
          allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture"
          allowFullScreen
        />
      ) : (
        <div className="yt-embed-placeholder">
          {/* Optionales Vorschaubild aus Strapi (100 % DSGVO-konform, da vom eigenen Server) */}
          {posterUrl && (
            <Image
              src={posterUrl}
              alt={title}
              fill
              className="yt-embed-poster"
              unoptimized
            />
          )}

          <div className="yt-embed-overlay">
            <button
              type="button"
              className="yt-embed-play-btn"
              onClick={() => setIsLoaded(true)}
              aria-label={`${title} – YouTube-Video laden`}
            >
              ▶
            </button>
            <p className="yt-embed-title">{title}</p>
            <p className="yt-embed-privacy">
                        Um deine Privatsphäre zu schützen, wird das Video erst nach deiner Einwilligung geladen.
          Mit einem Klick auf den Play-Button ▶ willigst du ein, dass eine Verbindung zu den Servern
          von Google (Google Ireland Limited / Google LLC, USA) hergestellt wird und dabei
          personenbezogene Daten (z. B. deine IP-Adresse) übertragen werden.
            </p>
          </div>
        </div>
      )}
    </div>
  );
}