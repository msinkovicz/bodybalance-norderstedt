"use client";

import { useState, useEffect } from 'react';
import { useSearchParams } from 'next/navigation';
import Image from 'next/image';
import Link from 'next/link';
import PartnerDisclaimer from '@/components/PartnerDisclaimer';

// Mapping der Strapi-Enumeration auf schöne deutsche Labels & Farben
const CATEGORY_CONFIG = {
  Yoga_Bewegung: { label: 'Yoga & Bewegung', bg: '#EBF4FA', color: '#114D89' },
  Therapie_Coaching: { label: 'Therapie & Coaching', bg: '#F3EDF7', color: '#6E1D8B' },
  Massagen_Wellness: { label: 'Massagen & Wellness', bg: '#EDF2F7', color: '#35428B' },
  Tanz: { label: 'Tanz', bg: '#FCE8F3', color: '#86198F' },
};

export default function OffersExplorer({ services = [], strapiUrl }) {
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

  // 1. Angebote nach gewählter Kategorie filtern
  const filteredByCategory = services.filter((service) => {
    if (selectedCategory === 'ALL') return true;
    return service.Service_Category === selectedCategory;
  });

  // 2. Aufteilen in Block 1 (Carmen) und Block 2 (Partner)
  const carmenOffers = filteredByCategory.filter((s) => s.is_carmen_offer === true);

  // Partner-Angebote: entweder nicht als Carmen-Angebot markiert ODER mind. ein Partner-Instructor verknüpft
  const partnerOffers = filteredByCategory.filter((s) => {
    const hasPartnerInstructor = s.instructor?.some((t) => !t.is_owner);
    return !s.is_carmen_offer || hasPartnerInstructor;
  });

  // Hilfsfunktion: Namen der Partner-Kursleitungen für die Karte ermitteln
  const getPartnerNames = (service) => {
    const partners = service.instructor?.filter((t) => !t.is_owner) || [];
    if (partners.length === 0) return 'Praxis im Haus';
    return partners.map((p) => p.Team_Name).join(', ');
  };

  return (
    <div>
      {/* FILTERLEISTE */}
      <div className="offers-filter-bar">
        <div className="filter-pills">
          <button
            type="button"
            className={`filter-pill ${selectedCategory === 'ALL' ? 'active' : ''}`}
            onClick={() => setSelectedCategory('ALL')}
          >
            Alle Angebote ({services.length})
          </button>

          {Object.entries(CATEGORY_CONFIG).map(([key, cfg]) => (
            <button
              key={key}
              type="button"
              className={`filter-pill ${selectedCategory === key ? 'active' : ''}`}
              onClick={() => setSelectedCategory(key)}
            >
              {cfg.label}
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

      {/* BLOCK 2: ANGEBOTE DER SELBSTSTÄNDIGEN PARTNER (OHNE FOTOS, LEISTUNGSZENTRIERT) */}
      {!onlyCarmen && (
        <section className="offers-section" style={{ marginTop: onlyPartner ? '24px' : '64px' }}>
          <PartnerDisclaimer title="2. Angebote unserer selbstständigen Partner & Einmieter im Haus" />

          {partnerOffers.length === 0 ? (
            <p className="offers-empty-note">
              In dieser Kategorie sind aktuell keine Partner-Angebote hinterlegt.
            </p>
          ) : (
            <div className="partner-offers-grid">
              {partnerOffers.map((service) => {
                const cat = CATEGORY_CONFIG[service.Service_Category];
                return (
                  <article key={service.documentId || service.id} className="partner-service-card">
                    <div>
                      {cat && (
                        <span
                          className="partner-cat-pill"
                          style={{ backgroundColor: cat.bg, color: cat.color }}
                        >
                          {cat.label}
                        </span>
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
                );
              })}
            </div>
          )}
        </section>
      )}
    </div>
  );
}