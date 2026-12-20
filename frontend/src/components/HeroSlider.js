"use client";

import { useState, useEffect } from 'react';
import Image from 'next/image';

export default function HeroSlider({ images = [], interval = 5000 }) {
  const [activeIndex, setActiveIndex] = useState(0);
  const [isPaused, setIsPaused] = useState(false);

  const hasMultiple = images.length > 1;

  // Automatischer Bildwechsel (nur bei 2+ Bildern und wenn nicht pausiert)
  useEffect(() => {
    if (!hasMultiple || isPaused) return;

    // Barrierefreiheit: Wenn der Nutzer im OS "Bewegung reduzieren" aktiv hat, kein Auto-Play
    const prefersReducedMotion = window.matchMedia('(prefers-reduced-motion: reduce)').matches;
    if (prefersReducedMotion) return;

    const timer = setInterval(() => {
      setActiveIndex((prev) => (prev + 1) % images.length);
    }, interval);

    // Aufräumen, wenn die Komponente verlassen oder pausiert wird
    return () => clearInterval(timer);
  }, [hasMultiple, isPaused, images.length, interval]);

  if (!images || images.length === 0) return null;

  // Fall 1: Nur ein einziges Bild -> kein Slider-Overhead, keine Punkte
  if (!hasMultiple) {
    return (
      <div className="home-hero-media">
        <Image
          src={images[0].url}
          alt={images[0].alt}
          width={640}
          height={480}
          priority
          className="home-hero-img"
          unoptimized
        />
      </div>
    );
  }

  // Fall 2: Mehrere Bilder -> sanfter Crossfade-Slider
  return (
    <div
      className="home-hero-media hero-slider"
      onMouseEnter={() => setIsPaused(true)}
      onMouseLeave={() => setIsPaused(false)}
      aria-roledescription="carousel"
      aria-label="Impressionen von bodybalance Norderstedt"
    >
      <div className="hero-slider-track">
        {images.map((img, index) => (
          <div
            key={img.url}
            className={`hero-slider-slide ${index === activeIndex ? 'is-active' : ''}`}
            aria-hidden={index !== activeIndex}
          >
            <Image
              src={img.url}
              alt={img.alt}
              width={640}
              height={480}
              priority={index === 0} // Nur das erste Bild sofort priorisiert laden (LCP)
              className="home-hero-img"
              unoptimized
            />
          </div>
        ))}
      </div>

      {/* Dezente Navigationspunkte */}
      <div className="hero-slider-dots" role="tablist" aria-label="Bildauswahl">
        {images.map((img, index) => (
          <button
            key={img.url}
            type="button"
            role="tab"
            aria-selected={index === activeIndex}
            aria-label={`Bild ${index + 1} von ${images.length} anzeigen`}
            className={`hero-slider-dot ${index === activeIndex ? 'is-active' : ''}`}
            onClick={() => setActiveIndex(index)}
          />
        ))}
      </div>
    </div>
  );
}