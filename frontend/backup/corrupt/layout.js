// src/app/layout.js
import './globals.css'
import Navbar from './Navbar' // Hier importieren wir die neue Komponente

export default function RootLayout({ children }) {
  return (
    <html lang="de">
      <body>
        <Navbar />
        <div style={{ paddingTop: '80px' }}>
          {children}
        </div>
      </body>
    </html>
  )
}