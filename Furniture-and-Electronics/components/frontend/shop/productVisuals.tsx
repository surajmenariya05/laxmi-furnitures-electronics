"use client";

import { useState } from 'react';
import type { ProductItem } from '@/data/frontend/shopData';

const STUDIO_IMAGE_MAP: Record<string, string> = {
  'furn-arc-chair': '/assets/images/furn_arc_chair_studio_1797358963155.jpg',
  'furn-monolith-table': '/assets/images/furn_monolith_table_studio_1797358965113.jpg',
  'furn-somnus-bed': '/assets/images/furn_somnus_bed_studio_1797358963798.jpg',
  'furn-atelier-desk': '/assets/images/furn_atelier_desk_studio_1797358964825.jpg',
  'elec-sound-column': '/assets/images/elec_acoustic_column_studio_1797358965761.jpg',
  'elec-gallery-oled': '/assets/images/elec_canvas_oled_studio_1797358967333.jpg',
};

export function getProductStudioImage(productId: string): string | null {
  return STUDIO_IMAGE_MAP[productId] ?? null;
}

interface ProductVisualStageProps {
  product: ProductItem;
  accentHex: string;
  deepHex: string;
  lightHex: string;
  compact?: boolean;
}

/**
 * Renders crisp studio product visuals inside the concentric arc stage.
 * Uses Vite-bundled studio images with multiply blend so clean white backdrops merge effortlessly
 * over color-reactive tonal arcs, plus bespoke industrial SVG renders for secondary electronics slots.
 */
export default function ProductVisualStage({
  product,
  accentHex,
  deepHex,
  lightHex,
  compact = false,
}: ProductVisualStageProps) {
  const [imgFailed, setImgFailed] = useState(false);
  const studioSrc = getProductStudioImage(product.id);

  // Bespoke precision hardware render for Circadian Halo Pendant
  if (product.id === 'elec-lumina-halo') {
    return (
      <div className="relative w-full h-full flex items-center justify-center p-4">
        <svg
          viewBox="0 0 420 320"
          className="w-full h-full max-w-[380px] drop-shadow-[0_24px_30px_rgba(0,0,0,0.22)]"
          aria-label={product.title}
          role="img"
        >
          <defs>
            <linearGradient id="haloMetal" x1="0" y1="0" x2="1" y2="1">
              <stop offset="0%" stopColor={lightHex} />
              <stop offset="50%" stopColor={accentHex} />
              <stop offset="100%" stopColor={deepHex} />
            </linearGradient>
            <radialGradient id="haloGlow" cx="50%" cy="55%" r="50%">
              <stop offset="0%" stopColor="#FFF7E6" stopOpacity="0.92" />
              <stop offset="60%" stopColor={lightHex} stopOpacity="0.32" />
              <stop offset="100%" stopColor={accentHex} stopOpacity="0" />
            </radialGradient>
          </defs>

          {/* Soft ambient light aura */}
          <ellipse cx="210" cy="192" rx="150" ry="70" fill="url(#haloGlow)" />

          {/* Twin ultra-fine suspension cables */}
          <line x1="115" y1="0" x2="115" y2="152" stroke="#3A3835" strokeWidth="1.6" opacity="0.65" />
          <line x1="305" y1="0" x2="305" y2="152" stroke="#3A3835" strokeWidth="1.6" opacity="0.65" />
          <rect x="202" y="0" width="16" height="8" rx="3" fill="#2A2826" />
          <line x1="210" y1="8" x2="210" y2="124" stroke="#4D4A45" strokeWidth="1.2" strokeDasharray="3 3" opacity="0.5" />

          {/* Outer sculpted metallic halo ring */}
          <ellipse
            cx="210"
            cy="172"
            rx="156"
            ry="54"
            fill="none"
            stroke="url(#haloMetal)"
            strokeWidth="22"
          />
          {/* Inner glowing optical silicone diffuser */}
          <ellipse
            cx="210"
            cy="175"
            rx="145"
            ry="46"
            fill="none"
            stroke="#FFF8EA"
            strokeWidth="7"
            opacity="0.95"
          />
          {/* Top chamfer highlight */}
          <ellipse
            cx="210"
            cy="167"
            rx="156"
            ry="52"
            fill="none"
            stroke="#FFFFFF"
            strokeWidth="1.5"
            opacity="0.55"
          />
          {/* Floor subtle reflection shadow */}
          <ellipse cx="210" cy="276" rx="115" ry="12" fill={deepHex} opacity="0.16" />
        </svg>
      </div>
    );
  }

  // Bespoke precision hardware render for Zenith Acoustic Purifier
  if (product.id === 'elec-pure-zenith') {
    return (
      <div className="relative w-full h-full flex items-center justify-center p-4">
        <svg
          viewBox="0 0 380 340"
          className="w-full h-full max-w-[330px] drop-shadow-[0_26px_28px_rgba(0,0,0,0.2)]"
          aria-label={product.title}
          role="img"
        >
          <defs>
            <linearGradient id="zenithBody" x1="0" y1="0" x2="1" y2="0">
              <stop offset="0%" stopColor={deepHex} />
              <stop offset="40%" stopColor={accentHex} />
              <stop offset="82%" stopColor={lightHex} />
              <stop offset="100%" stopColor={deepHex} />
            </linearGradient>
            <linearGradient id="zenithTop" x1="0" y1="0" x2="1" y2="1">
              <stop offset="0%" stopColor="#3B3D40" />
              <stop offset="100%" stopColor="#1B1C1E" />
            </linearGradient>
            <pattern id="acousticWeave" width="6" height="6" patternUnits="userSpaceOnUse">
              <circle cx="2" cy="2" r="0.9" fill="#FFFFFF" opacity="0.16" />
              <circle cx="5" cy="5" r="0.9" fill="#000000" opacity="0.14" />
            </pattern>
          </defs>

          {/* Soft studio contact shadow */}
          <ellipse cx="190" cy="296" rx="88" ry="14" fill="#181614" opacity="0.22" />

          {/* Brushed steel pedestal plinth */}
          <rect x="116" y="268" width="148" height="22" rx="10" fill="#27282A" />
          <ellipse cx="190" cy="290" rx="74" ry="8" fill="#1D1E20" />

          {/* Main cylindrical acoustic fabric body */}
          <rect x="110" y="64" width="160" height="212" rx="16" fill="url(#zenithBody)" />
          <rect x="110" y="64" width="160" height="212" rx="16" fill="url(#acousticWeave)" />

          {/* Subtle recessed air intake band */}
          <rect x="110" y="232" width="160" height="10" fill="#18181A" opacity="0.45" />

          {/* Sculpted top metallic exhaust grille */}
          <ellipse cx="190" cy="64" rx="80" ry="19" fill="url(#zenithTop)" />
          <ellipse cx="190" cy="64" rx="64" ry="13" fill="none" stroke="#6E7075" strokeWidth="1.2" opacity="0.55" />
          <ellipse cx="190" cy="64" rx="46" ry="8.5" fill="none" stroke="#6E7075" strokeWidth="1" opacity="0.45" />
          <ellipse cx="190" cy="64" rx="22" ry="4" fill="#0D0E10" />

          {/* Micro OLED status ring on front top bevel */}
          <circle cx="190" cy="96" r="10" fill="#121417" stroke="#E5E1D8" strokeWidth="1.6" />
          <circle cx="190" cy="96" r="5" fill={lightHex} opacity="0.9" />
        </svg>
      </div>
    );
  }

  if (studioSrc && !imgFailed) {
    return (
      <div className="relative w-full h-full flex items-center justify-center p-2 sm:p-4">
        <img
          src={studioSrc}
          alt={product.title}
          referrerPolicy="no-referrer"
          onError={() => setImgFailed(true)}
          style={{
            WebkitMaskImage:
              'radial-gradient(ellipse 72% 70% at 50% 50%, #000 54%, transparent 94%)',
            maskImage:
              'radial-gradient(ellipse 72% 70% at 50% 50%, #000 54%, transparent 94%)',
          }}
          className={`w-full h-full object-contain mix-blend-multiply brightness-[1.11] contrast-[1.08] select-none transition-transform duration-500 ease-out group-hover/card:scale-[1.03] ${
            compact ? 'max-h-[220px]' : 'max-h-[340px] md:max-h-[385px]'
          }`}
        />
      </div>
    );
  }

  // Fallback styled card placeholder (zero broken images)
  return (
    <div
      className="w-full h-full flex flex-col items-center justify-center p-8 text-center"
      style={{ color: deepHex }}
    >
      <div
        className="w-24 h-24 rounded-full mb-3 flex items-center justify-center border"
        style={{ backgroundColor: lightHex, borderColor: accentHex }}
      >
        <span className="font-serif text-2xl">{product.displayWord.slice(0, 2)}</span>
      </div>
      <span className="text-xs font-mono uppercase tracking-widest opacity-80">
        {product.title}
      </span>
    </div>
  );
}
