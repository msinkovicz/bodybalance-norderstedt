"use client";
import { useState, useEffect } from 'react';
import Link from 'next/link';
import Image from 'next/image';

export default function Navbar() {
  const [isScrolled, setIsScrolled] = useState(false);
  const [isOpen, setIsOpen] = useState(false);

  useEffect(() => {
    const handleScroll = () => setIsScrolled(window.scrollY > 20);
    window.addEventListener('scroll', handleScroll);
    return () => window.removeEventListener('scroll', handleScroll);
  }, []);

  return (
    <header className={`main-header ${isScrolled ? 'header-scrolled' : ''}`}>
      <div className="container header-flex">
        
        {/* LOGO LINKS */}
        <Link href="/" className="logo-link" onClick={() => setIsOpen(false)}>
          <Image 
            src="/logo.png" 
            alt="Logo" 
            width={180} height={60} 
            priority
            className={isScrolled ? 'logo-small' : 'logo-large'}
            style={{ width: 'auto', objectFit: 'contain', display: 'block' }}
            unoptimized 
          />
        </Link>
                
        {/* BURGER MENU RECHTS */}
        <button 
          className={`burger-menu ${isOpen ? 'open' : ''}`} 
          onClick={() => setIsOpen(!isOpen)}
          aria-label="Menü öffnen"
        >
          <span></span>
          <span></span>
          <span></span>
        </button>

        {/* DAS AUFKLAPPBARE MENÜ */}
        <nav className={`nav-overlay ${isOpen ? 'nav-visible' : ''}`}>
          <div className="nav-content">
            <Link href="/" onClick={() => setIsOpen(false)}>Startseite</Link>
            <Link href="/blog" onClick={() => setIsOpen(false)}>Blog</Link>
          </div>
        </nav>

      </div>
    </header>
  );
}