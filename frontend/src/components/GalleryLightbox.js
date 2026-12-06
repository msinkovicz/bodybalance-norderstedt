"use client";

import { useState, useEffect, useCallback } from 'react';
import Image from 'next/image';

export default function GalleryLightbox({ images, strapiUrl, galleryTitle, rowHeight = 260 }) {
  const [activeIndex, setActiveIndex] = useState(null);

  const normalizedImages = images
    .map((img) => {
      const imgData = img.attributes || img;
      if (!imgData?.url) return null;
      return {
        id: img.documentId || img.id,
        url: `${strapiUrl}${imgData.url}`,
        alt: imgData.alternativeText || galleryTitle || 'Galeriebild',
        caption: imgData.caption || '',
        width: imgData.width || 1200,
        height: imgData.height || 800,
      };
    })
    .filter(Boolean);

  const close = useCallback(() => setActiveIndex(null), []);

  const showPrev = useCallback(() => {
    setActiveIndex((prev) =>
      prev === null ? null : (prev - 1 + normalizedImages.length) % normalizedImages.length
    );
  }, [normalizedImages.length]);

  const showNext = useCallback(() => {
    setActiveIndex((prev) =>
      prev === null ? null : (prev + 1) % normalizedImages.length
    );
  }, [normalizedImages.length]);

  // Tastatursteuerung & Hintergrund-Scroll sperren
  useEffect(() => {
    if (activeIndex === null) return;

    const handleKeyDown = (e) => {
      if (e.key === 'Escape') close();
      if (e.key === 'ArrowLeft') showPrev();
      if (e.key === 'ArrowRight') showNext();
    };

    const previousOverflow = document.body.style.overflow;
    document.body.style.overflow = 'hidden';
    window.addEventListener('keydown', handleKeyDown);

    return () => {
      document.body.style.overflow = previousOverflow;
      window.removeEventListener('keydown', handleKeyDown);
    };
  }, [activeIndex, close, showPrev, showNext]);

  if (normalizedImages.length === 0) {
    return <p style={{ opacity: 0.7 }}>In dieser Galerie sind noch keine Bilder hinterlegt.</p>;
  }

  const activeImage = activeIndex !== null ? normalizedImages[activeIndex] : null;

  return (
    <>
      {/* Justified Grid */}
      <div
        style={{
          display: 'flex',
          flexWrap: 'wrap',
          gap: '16px',
        }}
      >
        {normalizedImages.map((img, index) => {
          const ratio = img.width / img.height;

          return (
            <figure
              key={img.id}
              onClick={() => setActiveIndex(index)}
              role="button"
              tabIndex={0}
              onKeyDown={(e) => {
                if (e.key === 'Enter' || e.key === ' ') {
                  e.preventDefault();
                  setActiveIndex(index);
                }
              }}
              aria-label={`Bild vergrößern: ${img.alt}`}
              style={{
                flexGrow: ratio,
                flexBasis: `${Math.round(ratio * rowHeight)}px`,
                margin: 0,
                borderRadius: '14px',
                overflow: 'hidden',
                backgroundColor: '#f9f9f9',
                boxShadow: '0 4px 12px rgba(0, 0, 0, 0.06)',
                cursor: 'zoom-in',
              }}
            >
              <Image
                src={img.url}
                alt={img.alt}
                width={img.width}
                height={img.height}
                style={{
                  width: '100%',
                  height: 'auto',
                  display: 'block',
                }}
                unoptimized
              />
              {img.caption && (
                <figcaption
                  style={{
                    fontSize: '0.9rem',
                    opacity: 0.8,
                    padding: '10px 14px',
                  }}
                >
                  {img.caption}
                </figcaption>
              )}
            </figure>
          );
        })}
        <div style={{ flexGrow: 10 }} aria-hidden="true" />
      </div>

      {/* Lightbox-Overlay */}
      {activeImage && (
        <div
          onClick={close}
          role="dialog"
          aria-modal="true"
          aria-label="Bildansicht"
          style={{
            position: 'fixed',
            inset: 0,
            zIndex: 9999,
            backgroundColor: 'rgba(0, 0, 0, 0.88)',
            display: 'flex',
            alignItems: 'center',
            justifyContent: 'center',
            padding: '24px',
          }}
        >
          {/* Schließen-Button */}
          <button
            type="button"
            onClick={close}
            aria-label="Schließen"
            style={{
              position: 'fixed',
              top: '20px',
              right: '24px',
              background: 'rgba(255, 255, 255, 0.14)',
              color: '#fff',
              border: 'none',
              borderRadius: '50%',
              width: '44px',
              height: '44px',
              fontSize: '1.8rem',
              lineHeight: 1,
              cursor: 'pointer',
              display: 'flex',
              alignItems: 'center',
              justifyContent: 'center',
            }}
          >
            ×
          </button>

          {/* Vorheriges Bild */}
          {normalizedImages.length > 1 && (
            <button
              type="button"
              onClick={(e) => {
                e.stopPropagation();
                showPrev();
              }}
              aria-label="Vorheriges Bild"
              style={{
                position: 'fixed',
                left: '16px',
                top: '50%',
                transform: 'translateY(-50%)',
                background: 'rgba(255, 255, 255, 0.14)',
                color: '#fff',
                border: 'none',
                borderRadius: '50%',
                width: '48px',
                height: '48px',
                fontSize: '1.8rem',
                cursor: 'pointer',
                display: 'flex',
                alignItems: 'center',
                justifyContent: 'center',
              }}
            >
              ‹
            </button>
          )}

          {/* Bild + Bildunterschrift */}
          <div
            onClick={(e) => e.stopPropagation()}
            style={{
              maxWidth: '90vw',
              maxHeight: '90vh',
              display: 'flex',
              flexDirection: 'column',
              alignItems: 'center',
            }}
          >
            <img
              src={activeImage.url}
              alt={activeImage.alt}
              style={{
                maxWidth: '90vw',
                maxHeight: '80vh',
                width: 'auto',
                height: 'auto',
                objectFit: 'contain',
                borderRadius: '10px',
                boxShadow: '0 10px 40px rgba(0, 0, 0, 0.5)',
              }}
            />
            <div
              style={{
                marginTop: '12px',
                color: '#fff',
                textAlign: 'center',
                fontSize: '0.95rem',
                opacity: 0.9,
              }}
            >
              {activeImage.caption && <div style={{ marginBottom: '4px' }}>{activeImage.caption}</div>}
              <div style={{ fontSize: '0.85rem', opacity: 0.7 }}>
                {activeIndex + 1} / {normalizedImages.length}
              </div>
            </div>
          </div>

          {/* Nächstes Bild */}
          {normalizedImages.length > 1 && (
            <button
              type="button"
              onClick={(e) => {
                e.stopPropagation();
                showNext();
              }}
              aria-label="Nächstes Bild"
              style={{
                position: 'fixed',
                right: '16px',
                top: '50%',
                transform: 'translateY(-50%)',
                background: 'rgba(255, 255, 255, 0.14)',
                color: '#fff',
                border: 'none',
                borderRadius: '50%',
                width: '48px',
                height: '48px',
                fontSize: '1.8rem',
                cursor: 'pointer',
                display: 'flex',
                alignItems: 'center',
                justifyContent: 'center',
              }}
            >
              ›
            </button>
          )}
        </div>
      )}
    </>
  );
}