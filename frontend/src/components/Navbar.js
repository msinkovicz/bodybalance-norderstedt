"use client";

import { useState, useEffect } from 'react';
import Link from 'next/link';
import Image from 'next/image';
import { usePathname } from 'next/navigation';

export default function Navbar() {
  const pathname = usePathname();
  const [isScrolled, setIsScrolled] = useState(false);
  const [isOpen, setIsOpen] = useState(false);
  const [openDropdown, setOpenDropdown] = useState(null);

  // Header-Schatten beim Scrollen aktivieren
  useEffect(() => {
    const handleScroll = () => {
      setIsScrolled(window.scrollY > 10);
    };
    window.addEventListener('scroll', handleScroll);
    return () => window.removeEventListener('scroll', handleScroll);
  }, []);

  // Hilfsfunktion: schließt alle Menüs nach einem Klick
  const closeAll = () => {
    setIsOpen(false);
    setOpenDropdown(null);
  };

  // Prüft, ob ein Link gerade aktiv ist
  const isActive = (path) => {
    if (path === '/') return pathname === '/';
    return pathname.startsWith(path);
  };

  return (
    <header className={`main-header ${isScrolled ? 'header-scrolled' : ''}`}>
      <div className="container-wide header-flex">

        {/* LOGO LINKS */}
        <Link href="/" className="logo-link" onClick={closeAll}>
          <Image
            src="/logo.png"
            alt="bodybalance Norderstedt Logo"
            width={180}
            height={60}
            priority
            style={{
              width: 'auto',
              height: isScrolled ? '44px' : '54px',
              objectFit: 'contain',
              display: 'block',
              transition: 'height 0.3s ease',
            }}
            unoptimized
          />
        </Link>

        {/* DESKTOP-NAVIGATION (sichtbar ab 1024px) */}
        <nav className="desktop-nav" aria-label="Hauptnavigation">
          <Link
            href="/"
            className={`nav-item ${isActive('/') ? 'active' : ''}`}
            onClick={closeAll}
          >
            Startseite
          </Link>

          {/* DROPDOWN FÜR ANGEBOTE */}
          <div
            className="nav-dropdown"
            onMouseEnter={() => setOpenDropdown('angebote')}
            onMouseLeave={() => setOpenDropdown(null)}
          >
            <button
              type="button"
              className={`nav-item nav-dropdown-trigger ${isActive('/angebote') ? 'active' : ''}`}
              onClick={() =>
                setOpenDropdown(openDropdown === 'angebote' ? null : 'angebote')
              }
              aria-expanded={openDropdown === 'angebote'}
            >
              Angebote <span className="dropdown-arrow">▾</span>
            </button>

            {openDropdown === 'angebote' && (
              <div className="nav-dropdown-menu">
                <Link href="/angebote" onClick={closeAll} className="dropdown-link">
                  → Alle Angebote im Überblick
                </Link>
                <Link
                  href="/angebote?anbieter=carmen"
                  onClick={closeAll}
                  className="dropdown-link dropdown-highlight"
                >
                  ★ Von Carmen Sinkovicz (bodybalance)
                </Link>
                <Link
                  href="/angebote?anbieter=partner"
                  onClick={closeAll}
                  className="dropdown-link"
                >
                  ✦ Von Partnern &amp; Einmietern im Haus
                </Link>
              </div>
            )}
          </div>

          {/* DROPDOWN FÜR ÜBER CARMEN & STUDIO (+ GALERIE) */}
          <div
            className="nav-dropdown"
            onMouseEnter={() => setOpenDropdown('studio')}
            onMouseLeave={() => setOpenDropdown(null)}
          >
            <button
              type="button"
              className={`nav-item nav-dropdown-trigger ${
                isActive('/ueber-carmen') || isActive('/galerie') ? 'active' : ''
              }`}
              onClick={() =>
                setOpenDropdown(openDropdown === 'studio' ? null : 'studio')
              }
              aria-expanded={openDropdown === 'studio'}
            >
              Über Carmen &amp; Studio <span className="dropdown-arrow">▾</span>
            </button>

            {openDropdown === 'studio' && (
              <div className="nav-dropdown-menu">
                <Link href="/ueber-carmen" onClick={closeAll} className="dropdown-link">
                  → Über Carmen &amp; Philosophie
                </Link>
                <Link href="/galerie" onClick={closeAll} className="dropdown-link">
                  ✦ Einblicke &amp; Galerie
                </Link>
              </div>
            )}
          </div>

          <Link
            href="/partner-im-haus"
            className={`nav-item ${isActive('/partner-im-haus') ? 'active' : ''}`}
            onClick={closeAll}
          >
            Partner im Haus
          </Link>

          <Link
            href="/kursplan"
            className={`nav-item ${isActive('/kursplan') ? 'active' : ''}`}
            onClick={closeAll}
          >
            Kursplan
          </Link>

          <Link
            href="/aktuelles"
            className={`nav-item ${isActive('/aktuelles') ? 'active' : ''}`}
            onClick={closeAll}
          >
            Aktuelles
          </Link>

          <Link href="/kontakt" className="nav-cta-btn" onClick={closeAll}>
            Jetzt anfragen
          </Link>
        </nav>

        {/* BURGER-BUTTON (nur sichtbar unter 1024px) */}
        <button
          type="button"
          aria-label={isOpen ? 'Menü schließen' : 'Menü öffnen'}
          aria-expanded={isOpen}
          className={`burger-menu ${isOpen ? 'open' : ''}`}
          onClick={() => setIsOpen(!isOpen)}
        >
          <span></span>
          <span></span>
          <span></span>
        </button>

        {/* MOBILE SLIDE-IN OVERLAY */}
        <nav className={`mobile-nav ${isOpen ? 'nav-open' : ''}`} aria-label="Mobile Navigation">
          <div className="mobile-nav-links">
            <Link
              href="/"
              className={`mobile-link ${isActive('/') ? 'active' : ''}`}
              onClick={closeAll}
            >
              Startseite
            </Link>

            <div className="mobile-group">
              <Link
                href="/angebote"
                className={`mobile-link ${isActive('/angebote') ? 'active' : ''}`}
                onClick={closeAll}
              >
                Angebote
              </Link>
              <div className="mobile-sublinks">
                <Link href="/angebote?anbieter=carmen" onClick={closeAll}>
                  - Von Carmen Sinkovicz
                </Link>
                <Link href="/angebote?anbieter=partner" onClick={closeAll}>
                  - Partner-Angebote im Haus
                </Link>
              </div>
            </div>

            <div className="mobile-group">
              <Link
                href="/ueber-carmen"
                className={`mobile-link ${
                  isActive('/ueber-carmen') || isActive('/galerie') ? 'active' : ''
                }`}
                onClick={closeAll}
              >
                Über Carmen &amp; Studio
              </Link>
              <div className="mobile-sublinks">
                <Link href="/ueber-carmen" onClick={closeAll}>
                  - Über Carmen &amp; Philosophie
                </Link>
                <Link href="/galerie" onClick={closeAll}>
                  - Einblicke &amp; Galerie
                </Link>
              </div>
            </div>

            <Link
              href="/partner-im-haus"
              className={`mobile-link ${isActive('/partner-im-haus') ? 'active' : ''}`}
              onClick={closeAll}
            >
              Partner im Haus
            </Link>
            <Link
              href="/kursplan"
              className={`mobile-link ${isActive('/kursplan') ? 'active' : ''}`}
              onClick={closeAll}
            >
              Kursplan
            </Link>
            <Link
              href="/aktuelles"
              className={`mobile-link ${isActive('/aktuelles') ? 'active' : ''}`}
              onClick={closeAll}
            >
              Aktuelles
            </Link>

            <Link href="/kontakt" className="mobile-cta-btn" onClick={closeAll}>
              Jetzt anfragen
            </Link>
          </div>

          {/* DIREKTKONTAKT-BOX UNTEN IM MOBILEN MENÜ */}
          <div className="mobile-contact-box">
            <div>📞 <a href="tel:+4915117690225">+49 1511 7690225</a></div>
            <div>📍 Oststraße 73c, 22844 Norderstedt</div>
            <div className="mobile-claim">Gesundheit · Bewegung · Achtsamkeit</div>
          </div>
        </nav>
      </div>
    </header>
  );
}