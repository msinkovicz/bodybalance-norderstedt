import { BlocksRenderer } from '@strapi/blocks-react-renderer';
import Image from 'next/image';

// Daten von Strapi abrufen
async function getArticles() {
  const STRAPI_URL = 'http://192.168.1.2:1337';
  // populate=* ist wichtig für die Bilder!
  const res = await fetch(`${STRAPI_URL}/api/articles?populate=*`, { cache: 'no-store' });
  
  if (!res.ok) {
    throw new Error('Fehler beim Laden der Strapi-Daten');
  }
  return res.json();
}

export default async function BlogPage() {
  const response = await getArticles();
  const articles = response.data;
  const STRAPI_URL = 'http://192.168.1.2:1337';

  return (
    <main className="container" style={{ paddingTop: '40px', paddingBottom: '40px' }}>
      <h1>Leaders of AI - Blog</h1>
      <p>Aktuelle Einblicke in die Welt der Künstlichen Intelligenz.</p>
      
      <div className="blog-grid">
        {articles.map((article) => {
          // Bild-Logik für Strapi 4 & 5
          const cover = article.cover || article.attributes?.cover?.data?.attributes;
          const imageUrl = cover?.url;
          const title = article.title || article.attributes?.title;
          const content = article.content || article.attributes?.content;

          return (
            <article key={article.id} className="blog-card">
              {/* Bild-Bereich */}
              {imageUrl && (
                <div className="card-image-wrapper">
                  <Image 
                    src={`${STRAPI_URL}${imageUrl}`} 
                    alt={title || "Blog Bild"}
                    fill
                    unoptimized
                    className="card-image" // WICHTIG für den Zoom-Effekt
                    style={{ objectFit: 'cover' }}
                  />
                </div>
              )}

              {/* Text-Bereich */}
              <div className="card-content">
                <h2 className="card-title">{title}</h2>
                <div className="card-excerpt">
                  {content ? (
                    <BlocksRenderer content={content} />
                  ) : (
                    <p>Kein Inhalt vorhanden.</p>
                  )}
                </div>
                <button className="card-button">Beitrag lesen</button>
              </div>
            </article>
          );
        })}
      </div>
    </main>
  );
}