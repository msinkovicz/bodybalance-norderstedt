"use client";

import { useState } from 'react';
import Image from 'next/image';
import Link from 'next/link';
import PartnerDisclaimer from '@/components/PartnerDisclaimer';

export default function PartnerExplorer({ partners = [], categories = [], strapiUrl }) {
  const [selectedCategory, setSelectedCategory] = useState('ALL');

  // Sammelt alle Category_Slugs, die ein Partner über seine verknüpften Angebote abdeckt
  const getPartnerCategorySlugs = (partner) => {
    const slugs = (partner.services || []).flatMap((service) =>
      (service.categories || []).map((cat) => cat.Category_Slug)
    );
    return [...new Set(slugs)];
  };

  // Nur Kategorien anzeigen, in denen es mindestens einen Partner gibt
  const activeCategories = categories
    .map((cat) => {
      const count = partners.filter((p) =>
        getPartnerCategorySlugs(p).includes(cat.Category_Slug)
      ).length;
      return { ...cat, count };
    })
    .filter((cat) => cat.count > 0);

  // Partner nach gewählter Kategorie filtern
  const filteredPartners = partners.filter((partner) => {
    if (selectedCategory === 'ALL') return true;
    return getPartnerCategorySlugs(partner).includes(selectedCategory);
  });

  return (
    <div>
      <PartnerDisclaimer title="Selbstständige Partner & Praxen im Haus" />

      {/* KATEGORIE-FILTER (100 % dynamisch aus Strapi) */}
      <div className="offers-filter-bar" style={{ marginBottom: '32px' }}>
        <div className="filter-pills">
          <button
            type="button"
            className={`filter-pill ${selectedCategory === 'ALL' ? 'active' : ''}`}
            onClick={() => setSelectedCategory('ALL')}
          >
            Alle Partner ({partners.length})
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
      </div>

      {/* 3-SPALTEN PARTNER-GRID */}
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