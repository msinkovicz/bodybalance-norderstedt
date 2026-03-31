// src/app/layout.js
import './globals.css'
import { Maven_Pro } from 'next/font/google'; // Import des Fonts
import Navbar from '@/components/Navbar' // Hier importieren wir die neue Komponente
import Footer from '@/components/Footer' // Hier importieren wir die neue Komponente
import BackToTop from '@/components/BackToTop'; // Import der BackToTop-Komponente

export const metadata = {
  title: 'Body Balance Studio',
  description: 'Dein Ort für Yoga, Massage und innere Balance',
};

// Konfiguration des Fonts
const mavenPro = Maven_Pro({
  subsets: ['latin'],
  display: 'swap',
  weight: ['400', '500', '600', '700', '800', '900'], // Alle Gewichte, die du brauchst
});

export default function RootLayout({ children }) {
  return (
    <html lang="de" className={mavenPro.className}>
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