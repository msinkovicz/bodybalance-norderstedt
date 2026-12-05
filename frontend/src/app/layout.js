// src/app/layout.js
import './globals.css';
import { Maven_Pro } from 'next/font/google';
import Navbar from '@/components/Navbar';
import Footer from '@/components/Footer';
import BackToTop from '@/components/BackToTop';

export const metadata = {
  title: {
    default: 'bodybalance norderstedt',
    template: '%s | bodybalance norderstedt',
  },
  description: 'Dein Ort für Yoga, Massage und innere Balance in Norderstedt',
};

// Konfiguration des Fonts
const mavenPro = Maven_Pro({
  subsets: ['latin'],
  display: 'swap',
  weight: ['400', '500', '600', '700', '800', '900'],
});

export default function RootLayout({ children }) {
  return (
    <html lang="de" className={mavenPro.className} data-scroll-behavior="smooth">
      <body>
        {/* Die Navbar bleibt immer oben fixiert */}
        <Navbar />

        {/* 'children' ist der dynamische Inhalt der jeweiligen Seite */}
        <div className="main-wrapper">
          {children}
          {/* Der BackToTop-Button wird hier platziert, damit er über dem gesamten Inhalt liegt */}
          <BackToTop />
        </div>

        {/* Der Footer erscheint immer am Ende des Inhalts */}
        <Footer />
      </body>
    </html>
  );
}