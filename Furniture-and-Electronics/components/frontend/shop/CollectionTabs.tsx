"use client";

import { Armchair, Sparkles } from 'lucide-react';

export interface CollectionTabsProps {
  activeCollection: 'furniture' | 'electronics';
  onSelectCollection: (col: 'furniture' | 'electronics') => void;
  isDarkBackdrop?: boolean;
}

export default function CollectionTabs({
  activeCollection,
  onSelectCollection,
  isDarkBackdrop = true,
}: CollectionTabsProps) {
  return (
    <div className="flex items-center justify-center px-3 max-w-full">
      <div
        role="tablist"
        aria-label="Product collections"
        className={`inline-flex flex-wrap sm:flex-nowrap items-center justify-center gap-1 sm:gap-0 max-w-full p-1.5 rounded-2xl sm:rounded-full border shadow-lg transition-colors duration-500 ${
          isDarkBackdrop
            ? 'bg-black/25 backdrop-blur-md border-white/15'
            : 'bg-white/65 backdrop-blur-md border-black/10'
        }`}
      >
        <button
          type="button"
          role="tab"
          aria-selected={activeCollection === 'furniture'}
          onClick={() => onSelectCollection('furniture')}
          className={`flex items-center justify-center gap-1.5 sm:gap-2 px-3.5 sm:px-5 py-2 rounded-full text-[11px] sm:text-xs md:text-sm font-medium tracking-wide transition-all cursor-pointer whitespace-nowrap ${
            activeCollection === 'furniture'
              ? isDarkBackdrop
                ? 'bg-[#FDFCFB] text-[#141210] shadow-md font-semibold'
                : 'bg-[#171614] text-[#FDFCFB] shadow-md font-semibold'
              : isDarkBackdrop
              ? 'text-white/80 hover:text-white'
              : 'text-[#3B3630] hover:text-[#141210]'
          }`}
        >
          <Armchair className="w-3.5 h-3.5 sm:w-4 sm:h-4 shrink-0" />
          <span>FURNITURE ARCHITECTURE</span>
        </button>

        <button
          type="button"
          role="tab"
          aria-selected={activeCollection === 'electronics'}
          onClick={() => onSelectCollection('electronics')}
          className={`flex items-center justify-center gap-1.5 sm:gap-2 px-3.5 sm:px-5 py-2 rounded-full text-[11px] sm:text-xs md:text-sm font-medium tracking-wide transition-all cursor-pointer whitespace-nowrap ${
            activeCollection === 'electronics'
              ? isDarkBackdrop
                ? 'bg-[#FDFCFB] text-[#141210] shadow-md font-semibold'
                : 'bg-[#171614] text-[#FDFCFB] shadow-md font-semibold'
              : isDarkBackdrop
              ? 'text-white/80 hover:text-white'
              : 'text-[#3B3630] hover:text-[#141210]'
          }`}
        >
          <Sparkles className="w-3.5 h-3.5 sm:w-4 sm:h-4 shrink-0" />
          <span>ELECTRONICS &amp; SMART LIVING</span>
        </button>
      </div>
    </div>
  );
}
