"use client";

import { useState, useEffect } from 'react';
import { useSearchParams } from 'next/navigation';
import Image from 'next/image';
import Link from 'next/link';
import PartnerDisclaimer from '@/components/PartnerDisclaimer';

// Hilfsfunktion: erzeugt aus einem Hex-Code (z. B. #114D89) eine zarte Hintergrundfarbe (~10 % Deckkraft)
function getPillColors(hexColor) {
  const color = hexColor && hexColor.startsWith('#') ? hexColor : '#114D89';
  return {
    color,
    backgroundColor: `${color}1A`,
  };
}

export default function OffersExplorer({ services = [], categories = [], strapiUrl }) {
  const searchParams = useSearchParams();
  const [selectedCategory, setSelectedCategory] = useState('ALL');
  const [onlyCarmen, setOnlyCarmen] = useState(false);
  const [onlyPartner, setOnlyPartner] = useState(false);

  // Reagiert auf Klicks aus dem Navbar-Dropdown (?anbieter=carmen oder ?anbieter=partner)
  useEffect(() => {
    const anbieter = searchParams.get('anbieter');
    if (anbieter === 'carmen') {
      setOnlyCarmen(true);
      setOnlyPartner(false);
    } else if (anbieter === 'partner') {
      setOnlyCarmen(false);
      setOnlyPartner(true);
    } else {
      setOnlyCarmen(false);
      setOnlyPartner(false);
    }
  }, [searchParams]);

  // Nur Kategorien als Filter-Button anzeigen, denen mindestens ein Angebot zugeordnet ist
  const activeCategories = categories
    .map((cat) => {
      const count = services.filter((s) =>
        s.categories?.some((c) => c.Category_Slug === cat.Category_Slug)
      ).length;
      return { ...cat, count };
    })
    .filter((cat) => cat.count > 0);

  // 1. Angebote nach gewählter Kategorie filtern (manyToMany-Prüfung mit .some())
  const filteredByCategory = services.filter((service) => {
    if (selectedCategory === 'ALL') return true;
    return service.categories?.some((c) => c.Category_Slug === selectedCategory);
  });

  // 2. Aufteilen in Block 1 (Carmen) und Block 2 (Partner)
  const carmenOffers = filteredByCategory.filter((s) => s.is_carmen_offer === true);

  const partnerOffers = filteredByCategory.filter((s) => {
    const hasPartnerInstructor = s.instructor?.some((t) => !t.is_owner);
    return !s.is_carmen_offer || hasPartnerInstructor;
  });

  const getPartnerNames = (service) => {
    const partners = service.instructor?.filter((t) => !t.is_owner) || [];
    if (partners.length === 0) return 'Praxis im Haus';
    return partners.map((p) => p.Team_Name).join(', ');
  };

  return (
    <div>
      {/* FILTERLEISTE (100 % dynamisch aus Strapi) */}
      <div className="offers-filter-bar">
        <div className="filter-pills">
          <button
            type="button"
            className={`filter-pill ${selectedCategory === 'ALL' ? 'active' : ''}`}
            onClick={() => setSelectedCategory('ALL')}
          >
            Alle Angebote ({services.length})
          </button>

          {activeCategories.map((cat) => (
            <button
              key={cat.documentId || cat.id}
              type="button"
              className={`filter-pill ${selectedCategory === cat.Category_Slug ? 'active' : ''}`}
              onClick={() => setSelectedCategory(cat.Category_Slug)}
            >
              {cat.Category_Name} ({cat.count})
            </button>
          ))}
        </div>

        <label className="carmen-toggle">
          <input
            type="checkbox"
            checked={onlyCarmen}
            onChange={(e) => {
              setOnlyCarmen(e.target.checked);
              if (e.target.checked) setOnlyPartner(false);
            }}
          />
          <span>
            <strong>Nur Angebote von Carmen anzeigen</strong>
            <small>Direkt bei bodybalance</small>
          </span>
        </label>
      </div>

      {/* BLOCK 1: ANGEBOTE VON CARMEN SINKOVICZ */}
      {!onlyPartner && (
        <section className="offers-section">
          <div className="offers-section-header">
            <h2>1. Angebote von Carmen Sinkovicz (bodybalance)</h2>
            <p>Direkt bei der Gründerin &amp; Inhaberin · Krankenkassen-zertifiziert · Ganzheitliche Begleitung</p>
          </div>

          {carmenOffers.length === 0 ? (
            <p className="offers-empty-note">
              In dieser Kategorie sind aktuell keine eigenen Angebote von Carmen hinterlegt.
            </p>
          ) : (
            <div className="carmen-offers-grid">
              {carmenOffers.map((service) => (
                <article key={service.documentId || service.id} className="carmen-card">
                  <div className="carmen-card-media">
                    <span className="carmen-badge">ANGEBOT VON CARMEN SINKOVICZ</span>
                    {service.Service_Picture?.url ? (
                      <Image
                        src={`${strapiUrl}${service.Service_Picture.url}`}
                        alt={service.Service_Title}
                        width={600}
                        height={400}
                        className="carmen-card-img"
                        unoptimized
                      />
                    ) : (
                      <div className="carmen-card-placeholder" />
                    )}
                  </div>

                  <div className="carmen-card-body">
                    <h3>{service.Service_Title}</h3>
                    {service.Service_Short_Teaser && (
                      <p className="carmen-card-teaser">{service.Service_Short_Teaser}</p>
                    )}
                    {service.Service_Meta && (
                      <p className="carmen-card-meta">{service.Service_Meta}</p>
                    )}
                    <Link
                      href={`/angebote/${service.Service_Slug}`}
                      className="carmen-card-btn"
                    >
                      {service.Service_CTA_Label || 'Details & Termin'}
                    </Link>
                  </div>
                </article>
              ))}
            </div>
          )}
        </section>
      )}

      {/* BLOCK 2: ANGEBOTE DER SELBSTSTÄNDIGEN PARTNER */}
      {!onlyCarmen && (
        <section className="offers-section" style={{ marginTop: onlyPartner ? '24px' : '64px' }}>
          <PartnerDisclaimer title="2. Angebote unserer selbstständigen Partner & Einmieter im Haus" />

          {partnerOffers.length === 0 ? (
            <p className="offers-empty-note">
              In dieser Kategorie sind aktuell keine Partner-Angebote hinterlegt.
            </p>
          ) : (
            <div className="partner-offers-grid">
              {partnerOffers.map((service) => (
                <article key={service.documentId || service.id} className="partner-service-card">
                  <div>
                    {service.categories && service.categories.length > 0 && (
                      <div style={{ display: 'flex', flexWrap: 'wrap', gap: '6px', marginBottom: '12px' }}>
                        {service.categories.map((cat) => (
                          <span
                            key={cat.documentId || cat.id}
                            className="partner-cat-pill"
                            style={{ ...getPillColors(cat.Category_Color), marginBottom: 0 }}
                          >
                            {cat.Category_Name}
                          </span>
                        ))}
                      </div>
                    )}

                    <h3>{service.Service_Title}</h3>
                    {service.Service_Short_Teaser && (
                      <p className="partner-service-teaser">{service.Service_Short_Teaser}</p>
                    )}
                  </div>

                  <div className="partner-service-footer">
                    <span className="partner-provider-line">
                      Durchgeführt von: <strong>{getPartnerNames(service)}</strong> · Selbstständiges Partner-Angebot
                    </span>
                    <Link
                      href={`/angebote/${service.Service_Slug}`}
                      className="partner-detail-link"
                    >
                      Details &amp; Kontakt →
                    </Link>
                  </div>
                </article>
              ))}
            </div>
          )}
        </section>
      )}
    </div>
  );
}