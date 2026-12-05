'use client';

import { useRouter } from 'next/navigation';

export default function BackButton({ fallbackHref = '/', label = 'Zurück' }) {
  const router = useRouter();

const handleBack = () => {
    if (window.history.length > 1) {
      router.back();
    } else {
      router.push(fallbackHref);
    }
  };

  return (
    <button
      type="button"
      onClick={handleBack}
      className="back-to-overview"
      style={{ background: 'none', border: 'none', cursor: 'pointer', font: 'inherit', padding: 0 }}
    >
      <span className="arrow">←</span> {label}
    </button>
  );
}