"use client";

import { useState, useEffect } from 'react';

export default function Navbar() {
  const [isScrolled, setIsScrolled] = useState(false);
  const [isOpen, setIsOpen] = useState(false); // Zustand für das Burger-Menü

  useEffect(() => {
    const handleScroll = () => {
      setIsScrolled(window.scrollY > 10);
    };
    window.addEventListener('scroll', handleScroll);
    return () => window.removeEventListener('scroll', handleScroll);
  }, []);

  return (
    <header className={`main-header ${isScrolled ? 'header-scrolled' : ''}`}>
      <div className="container header-flex">
        <div className="logo">Leaders of AI</div>
        
        <button 
          className={`burger-menu ${isOpen ? 'open' : ''}`} 
          onClick={() => setIsOpen(!isOpen)}
        >
          <span></span>
          <span></span>
          <span></span>
        </button>

        <nav className={`nav-links ${isOpen ? 'nav-open' : ''}`}>
          <a href="/" onClick={() => setIsOpen(false)}>Startseite</a>
          <a href="/blog" onClick={() => setIsOpen(false)}>KI-Blog</a>
        </nav>
      </div>
    </header>
  );
}