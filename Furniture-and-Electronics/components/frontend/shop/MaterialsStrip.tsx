"use client";

import { useState } from 'react';
import { ArrowRight, Sparkles, X } from 'lucide-react';
import { TACTILE_MATERIALS } from '@/data/frontend/shopData';

export interface MaterialsStripProps {
  onExploreMaterials?: () => void;
}

export default function MaterialsStrip({ onExploreMaterials }: MaterialsStripProps) {
  const [activeMaterial, setActiveMaterial] = useState<typeof TACTILE_MATERIALS[0] | null>(null);

  return (
    <div className="w-full pt-10">
      <div className="flex flex-col md:flex-row md:items-end justify-between mb-8 gap-4">
        <div>
          <h2 className="text-2xl sm:text-3xl md:text-4xl font-light text-[#F4EFEA] tracking-tight">
            MATERIALS MATTER.
          </h2>
          <p className="text-xs sm:text-sm text-[#A89D90] font-light mt-1">
            Texture. Strength. Timeless Beauty.
          </p>
        </div>

        <button
          type="button"
          onClick={() => {
            if (onExploreMaterials) {
              onExploreMaterials();
            } else {
              setActiveMaterial(TACTILE_MATERIALS[0]);
            }
          }}
          className="flex items-center gap-2 text-xs uppercase tracking-widest text-[#C8BFB3] hover:text-[#FFFFFF] transition-colors self-start md:self-end group cursor-pointer"
        >
          <span>EXPLORE MATERIALS</span>
          <ArrowRight className="w-3.5 h-3.5 transition-transform group-hover:translate-x-1" />
        </button>
      </div>

      {/* 5 Material Swatch Tiles */}
      <div className="grid grid-cols-2 sm:grid-cols-3 lg:grid-cols-5 gap-3 md:gap-4">
        {TACTILE_MATERIALS.map((mat) => (
          <div
            key={mat.name}
            onClick={() => setActiveMaterial(mat)}
            role="button"
            tabIndex={0}
            onKeyDown={(e) => {
              if (e.key === 'Enter' || e.key === ' ') {
                e.preventDefault();
                setActiveMaterial(mat);
              }
            }}
            className="group relative rounded-2xl overflow-hidden aspect-[4/5] bg-[#1F1C1A] border border-[#332C27] hover:border-[#8B6B4E] cursor-pointer transition-all duration-300"
          >
            <img
              src={mat.image}
              alt={mat.name}
              referrerPolicy="no-referrer"
              onError={(e) => {
                (e.currentTarget as HTMLImageElement).src =
                  'data:image/svg+xml;utf8,<svg xmlns="http://www.w3.org/2000/svg" width="400" height="500"><defs><linearGradient id="g" x1="0%" y1="0%" x2="100%" y2="100%"><stop offset="0%" stop-color="%235A4D40"/><stop offset="25%" stop-color="%239E8E7C"/><stop offset="50%" stop-color="%233D342B"/><stop offset="75%" stop-color="%23C2B4A1"/><stop offset="100%" stop-color="%232B241D"/></linearGradient></defs><rect width="100%" height="100%" fill="url(%23g)"/></svg>';
              }}
              className="w-full h-full object-cover transition-transform duration-500 group-hover:scale-110"
            />
            <div className="absolute inset-0 bg-gradient-to-t from-[#12100E] via-black/20 to-transparent" />

            <div className="absolute bottom-0 inset-x-0 p-3 text-center">
              <span className="text-[11px] md:text-xs tracking-wider uppercase font-medium text-[#F4EFEA] block group-hover:text-[#E3DAC9] transition-colors">
                {mat.name}
              </span>
              <span className="text-[9px] text-[#A69B8D] font-light opacity-0 group-hover:opacity-100 transition-opacity block truncate">
                {mat.origin}
              </span>
            </div>
          </div>
        ))}
      </div>

      {/* Material Detail Quick Modal */}
      {activeMaterial && (
        <div
          className="fixed inset-0 z-50 flex items-center justify-center p-4 bg-black/60 backdrop-blur-md animate-in fade-in duration-200"
          onClick={() => setActiveMaterial(null)}
        >
          <div
            onClick={(e) => e.stopPropagation()}
            className="w-full max-w-sm bg-[#1A1715] border border-[#3B342E] rounded-3xl p-6 shadow-2xl text-[#E8E2D9] relative"
          >
            <button
              type="button"
              onClick={() => setActiveMaterial(null)}
              className="absolute top-4 right-4 p-1 rounded-full text-[#A89D90] hover:text-white transition-colors"
              aria-label="Close material modal"
            >
              <X className="w-5 h-5" />
            </button>

            <div className="flex items-center gap-2 text-[#C9A982] text-xs uppercase tracking-widest font-mono mb-2">
              <Sparkles className="w-4 h-4" />
              <span>Material Provenance</span>
            </div>

            <h3 className="text-xl font-medium text-[#F4EFEA] mb-1">{activeMaterial.name}</h3>
            <p className="text-xs text-[#ABA092] mb-4">Origin: {activeMaterial.origin}</p>

            <div className="rounded-2xl overflow-hidden aspect-video mb-4 border border-[#3B342E]">
              <img
                src={activeMaterial.image}
                alt={activeMaterial.name}
                referrerPolicy="no-referrer"
                className="w-full h-full object-cover"
              />
            </div>

            <div className="p-3 rounded-xl bg-[#231F1C] border border-[#332C27] text-xs space-y-1">
              <div className="text-[#8C8174] uppercase text-[10px] tracking-wider">Surface Finishing</div>
              <div className="text-[#E8E2D9]">{activeMaterial.finish}</div>
            </div>
          </div>
        </div>
      )}
    </div>
  );
}
