"use client";

import { ArrowRight } from 'lucide-react';
import { CategoryInfo } from '@/data/frontend/shopData';

export interface CategorySelectorProps {
  categories: CategoryInfo[];
  activeCategoryId: string;
  onHoverCategory: (id: string) => void;
  onSelectCategory?: (id: string) => void;
}

export default function CategorySelector({
  categories,
  activeCategoryId,
  onHoverCategory,
  onSelectCategory,
}: CategorySelectorProps) {
  return (
    <div className="w-full">
      {/* Editorial Header */}
      <div className="flex flex-col md:flex-row md:items-end justify-between mb-8 gap-4">
        <div>
          <span className="text-xs uppercase tracking-[0.25em] text-[#A69B8D] font-medium block mb-2">
            CORE COLLECTION
          </span>
          <h2 className="text-3xl sm:text-4xl md:text-5xl font-light text-[#F3EFEA] tracking-tight leading-tight">
            DESIGNED FOR <span className="italic font-serif">MODERN LIVING.</span>
          </h2>
        </div>

        <button
          type="button"
          onClick={() => onSelectCategory?.(activeCategoryId)}
          className="flex items-center gap-2 text-xs uppercase tracking-widest text-[#C8BFB3] hover:text-[#FFFFFF] transition-colors self-start md:self-end group cursor-pointer"
        >
          <span>VIEW ALL COLLECTIONS</span>
          <ArrowRight className="w-3.5 h-3.5 transition-transform group-hover:translate-x-1" />
        </button>
      </div>

      {/* 4 Cards Grid */}
      <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-4 md:gap-5">
        {categories.map((cat) => {
          const isActive = cat.id === activeCategoryId;
          return (
            <div
              key={cat.id}
              onMouseEnter={() => onHoverCategory(cat.id)}
              onClick={() => {
                onHoverCategory(cat.id);
                onSelectCategory?.(cat.id);
              }}
              role="button"
              tabIndex={0}
              aria-label={`Select ${cat.name} category`}
              onKeyDown={(e) => {
                if (e.key === 'Enter' || e.key === ' ') {
                  e.preventDefault();
                  onHoverCategory(cat.id);
                  onSelectCategory?.(cat.id);
                }
              }}
              className={`group relative rounded-2xl md:rounded-3xl overflow-hidden cursor-pointer transition-all duration-300 border ${
                isActive
                  ? 'border-[#C8BFB3]/60 ring-2 ring-[#C8BFB3]/30 shadow-2xl scale-[1.01]'
                  : 'border-[#2D2824] hover:border-[#4A423C] opacity-85 hover:opacity-100'
              }`}
            >
              {/* Card Thumbnail Image */}
              <div className="relative aspect-[4/3] w-full overflow-hidden bg-[#181513]">
                <img
                  src={cat.image}
                  alt={cat.name}
                  referrerPolicy="no-referrer"
                  className="w-full h-full object-cover transition-transform duration-700 ease-out group-hover:scale-108"
                />
                <div className="absolute inset-0 bg-gradient-to-t from-[#141210] via-black/30 to-transparent" />

                {/* Subtle active category glow badge */}
                {isActive && (
                  <div className="absolute top-3 left-3 px-2.5 py-1 rounded-full bg-black/60 backdrop-blur-md border border-[#E3DAC9]/40 text-[10px] text-[#E3DAC9] tracking-wider uppercase font-medium">
                    Active Spotlight
                  </div>
                )}
              </div>

              {/* Card Meta Content */}
              <div className="p-4 md:p-5 bg-[#1B1816] flex items-center justify-between border-t border-[#2A2521]">
                <div>
                  <h3 className="text-sm md:text-base font-medium tracking-wider text-[#F2ECE4]">
                    {cat.name}
                  </h3>
                  <p className="text-xs text-[#9E9387] mt-0.5 font-light">
                    {cat.tagline}
                  </p>
                </div>

                <div
                  className={`w-7 h-7 rounded-full flex items-center justify-center transition-all ${
                    isActive
                      ? 'bg-[#E3DAC9] text-[#141210]'
                      : 'bg-[#292420] text-[#A69B8D] group-hover:bg-[#E3DAC9] group-hover:text-[#141210]'
                  }`}
                >
                  <ArrowRight className="w-3.5 h-3.5 transition-transform group-hover:translate-x-0.5" />
                </div>
              </div>
            </div>
          );
        })}
      </div>
    </div>
  );
}
