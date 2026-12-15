"use client";

import { Compass, Gem, Sparkles, HeartHandshake } from 'lucide-react';
import { CRAFT_PILLARS } from '@/data/frontend/shopData';

const ICON_MAP = {
  Compass,
  Gem,
  Sparkles,
  HeartHandshake,
};

export default function PillarsStrip() {
  return (
    <div className="w-full border-y border-[#292420] py-8 my-6">
      <div className="grid grid-cols-2 md:grid-cols-4 gap-6 md:gap-8">
        {CRAFT_PILLARS.map((pillar) => {
          const Icon = ICON_MAP[pillar.iconName as keyof typeof ICON_MAP] || Sparkles;
          return (
            <div
              key={pillar.title}
              className="flex flex-col items-center text-center px-2 group cursor-default"
            >
              <div className="w-10 h-10 rounded-full bg-[#231F1C] border border-[#38312B] flex items-center justify-center text-[#C9A982] mb-3 transition-transform group-hover:scale-110 group-hover:border-[#C9A982]">
                <Icon className="w-4 h-4" />
              </div>

              <h4 className="text-xs md:text-sm font-medium tracking-[0.15em] uppercase text-[#F2ECE4]">
                {pillar.title}
              </h4>
              <p className="text-[11px] md:text-xs text-[#9E9387] mt-1 font-light">
                {pillar.subtitle}
              </p>
            </div>
          );
        })}
      </div>
    </div>
  );
}
