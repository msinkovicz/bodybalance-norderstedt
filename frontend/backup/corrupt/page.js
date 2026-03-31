import Image from 'next/image';
import { BlocksRenderer } from '@strapi/blocks-react-renderer';

const STRAPI_URL = 'http://192.168.1.2:1337';

function formatTitle(title) {
  if (!title) return null;
  const parts = title.split(/\[(.*?)\]/g);
  return parts.map((part, i) => 
    i % 2 === 1 ? <span key={i} className="text-gradient">{part}</span> : part
  );
}

async function getHomepageData() {
  try {
    const res = await fetch(`${STRAPI_URL}/api/homepage?populate=*`, { cache: 'no-store' });
    const json = await res.json();
    return json.data || null;
  } catch (e) {
    console.error("Fehler beim Laden:", e);
    return null;
  }
}


export default async function HomePage() {
  const data = await getHomepageData();
  if (!data) return null;

  return (
    <main>
      <section className="hero">
        <div className="container hero-layout">
          
          <div className="hero-text-content">
            <h1 className="hero-title">{formatTitle(data.hero_title)}</h1>
            <p className="hero-description">{data.hero_description}</p>
          </div>

          <div className="hero-image-wrapper">
            {data.hero_image?.url && (
              <Image 
                src={`${STRAPI_URL}${data.hero_image.url}`} 
                alt="Hero Image"
                width={600}
                height={450}
                unoptimized 
              />
            )}
          </div>

        </div>
      </section>
      
      {/* Restliche Sektionen (About etc.) */}
    </main>
  );
}