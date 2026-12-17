"use client";

import { useState } from 'react';
import Image from 'next/image';
import Link from 'next/link';
import PartnerDisclaimer from '@/components/PartnerDisclaimer';

const CATEGORY_LABELS = {
  Yoga_Bewegung: 'Yoga & Bewegung',
  Therapie_Coaching: 'Therapie & Coaching',
  Massagen_Wellness: 'Massagen & Wellness',
  Tanz: 'Tanz',
};

export default function PartnerExplorer({ partners = [], strapiUrl }) {
  const [selectedCategory, setSelectedCategory] = useState('ALL');

  // Ermittelt alle Kategorien, die ein Partner über seine verknüpften Angebote abdeckt
  const getPartnerCategories = (partner) => {
    const cats = (partner.services || [])
      .map((s) => s.Service_Category)
      .filter(Boolean);
    return [...new Set(cats)];
  };

  // Partner nach gewählter Kategorie filtern
  const filteredPartners = partners.filter((partner) => {
    if (selectedCategory === 'ALL') return true;
    return getPartnerCategories(partner).includes(selectedCategory);
  });

  return (
    <div>
      <PartnerDisclaimer title="Selbstständige Partner & Praxen im Haus" />

      {/* KATEGORIE-FILTER */}
      <div className="offers-filter-bar" style={{ marginBottom: '32px' }}>
        <div className="filter-pills">
          <button
            type="button"
            className={`filter-pill ${selectedCategory === 'ALL' ? 'active' : ''}`}
            onClick={() => setSelectedCategory('ALL')}
          >
            Alle Partner ({partners.length})
          </button>

          {Object.entries(CATEGORY_LABELS).map(([key, label]) => (
            <button
              key={key}
              type="button"
              className={`filter-pill ${selectedCategory === key ? 'active' : ''}`}
              onClick={() => setSelectedCategory(key)}
            >
              {label}
            </button>
          ))}
        </div>
      </div>

      {/* 2-SPALTEN PARTNER-GRID */}
      {filteredPartners.length === 0 ? (
        <p className="offers-empty-note">
          In dieser Kategorie sind aktuell keine Partner hinterlegt.
        </p>
      ) : (
        <div className="partner-profile-grid">
          {filteredPartners.map((partner) => (
            <article key={partner.documentId || partner.id} className="partner-profile-card">
              <div className="partner-profile-photo">
                {partner.Team_Picture?.url ? (
                  <Image
                    src={`${strapiUrl}${partner.Team_Picture.url}`}
                    alt={partner.Team_Name}
                    width={400}
                    height={400}
                    className="partner-avatar-img"
                    unoptimized
                  />
                ) : (
                  <div className="partner-avatar-placeholder" />
                )}
              </div>

              <div className="partner-profile-content">
                <span className="partner-status-badge">Selbstständige:r Partner:in</span>
                <h2>{partner.Team_Name}</h2>
                {partner.Team_Role && (
                  <p className="partner-role">{partner.Team_Role}</p>
                )}

                {partner.Team_Short_Teaser && (
                  <p className="partner-teaser">{partner.Team_Short_Teaser}</p>
                )}

                {partner.services && partner.services.length > 0 && (
                  <div className="partner-service-tags">
                    {partner.services.slice(0, 3).map((service) => (
                      <span key={service.documentId || service.id} className="partner-service-tag">
                        {service.Service_Title}
                      </span>
                    ))}
                  </div>
                )}

                <div className="partner-card-actions">
                  <Link
                    href={`/partner-im-haus/${partner.Team_Slug}`}
                    className="partner-profile-btn"
                  >
                    Profil &amp; Kurse ansehen →
                  </Link>
                </div>
              </div>
            </article>
          ))}
        </div>
      )}
    </div>
  );
}