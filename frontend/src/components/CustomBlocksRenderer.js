'use client';

import { BlocksRenderer } from '@strapi/blocks-react-renderer';
import { useEffect } from 'react';

function isSafeUrl(url) {
  if (!url || typeof url !== 'string') return false;
  const trimmed = url.trim().toLowerCase();
  return (
    trimmed.startsWith('https://') ||
    trimmed.startsWith('http://') ||
    trimmed.startsWith('mailto:') ||
    trimmed.startsWith('tel:') ||
    trimmed.startsWith('/') ||
    trimmed.startsWith('#')
  );
}

export default function CustomBlocksRenderer({ content }) {
  useEffect(() => {
    // Fix für die Anker-Sprünge (#lena-delfs etc.)
    if (!window.location.hash) return;

    const id = decodeURIComponent(window.location.hash.substring(1));
    const timer = setTimeout(() => {
      const el = document.getElementById(id);
      if (el) el.scrollIntoView({ behavior: 'smooth', block: 'start' });
    }, 400);

    return () => clearTimeout(timer);
  }, []);

  // Wenn gar kein Text in Strapi hinterlegt wurde
  if (!content || (Array.isArray(content) && content.length === 0)) {
    return null;
  }

  return (
    <div className="strapi-blocks-wrapper">
      <BlocksRenderer
        content={content}
        blocks={{
          paragraph: ({ children }) => <p className="content-p">{children}</p>,
          link: ({ children, url }) => {
            if (!isSafeUrl(url)) {
              return <span>{children}</span>;
            }
            const isExternal = url.startsWith('http://') || url.startsWith('https://');
            return (
              <a
                href={url}
                target={isExternal ? '_blank' : undefined}
                rel={isExternal ? 'noopener noreferrer' : undefined}
              >
                {children}
              </a>
            );
          },
        }}
      />
    </div>
  );
}