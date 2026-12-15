"use client";

import { useState } from 'react';
import { motion } from 'framer-motion';
import { Star, Plus, X, Volume2, ShieldCheck, ArrowRight } from 'lucide-react';
import { MARSHALL_HOTSPOT, HotspotItem } from '@/data/frontend/aboutData';

interface AboutBrandHeroProps {
  onExploreProduct?: (product: HotspotItem) => void;
}

export default function AboutBrandHero({ onExploreProduct }: AboutBrandHeroProps) {
  const [showTooltip, setShowTooltip] = useState(true);
  const [activeModal, setActiveModal] = useState<HotspotItem | null>(null);

  const handleHotspotClick = () => {
    setShowTooltip((prev) => !prev);
  };

  const handleOpenDetails = (item: HotspotItem) => {
    setActiveModal(item);
    onExploreProduct?.(item);
  };

  return (
    <section className="relative w-full overflow-hidden bg-[#FAF8F5] pt-12 md:pt-16 pb-16 md:pb-24 border-b border-[#ECE7DF]">
      <div className="max-w-[1536px] mx-auto px-6 md:px-12">
        {/* Background Canvas & Hero Container */}
        <div className="relative rounded-[2rem] md:rounded-[2.5rem] overflow-hidden bg-[#F3EFEA] border border-[#E5DFD5] shadow-sm min-h-[560px] md:min-h-[640px] flex items-center">
          {/* High-Key Architectural Interior Image */}
          <img
            src="https://images.unsplash.com/photo-1594026112284-02bb6f3352fe?auto=format&fit=crop&w=2000&q=85"
            alt="Laxmi Scandinavian Credenza with Marshall Sound System"
            className="absolute inset-0 w-full h-full object-cover object-[70%] md:object-center z-0"
            referrerPolicy="no-referrer"
          />

          {/* Subtle Warm Vignette Overlay to maintain pristine text contrast */}
          <div className="absolute inset-0 bg-gradient-to-r from-[#FAF8F5]/90 via-[#FAF8F5]/70 to-transparent z-10 w-full md:w-3/4 pointer-events-none" />

          {/* Left Editorial Narrative */}
          <div className="relative z-20 max-w-xl p-8 md:p-14 lg:p-20 space-y-5">
            <motion.div
              initial={{ opacity: 0, y: 15 }}
              animate={{ opacity: 1, y: 0 }}
              transition={{ duration: 0.6 }}
              className="inline-flex items-center gap-2 text-xs font-mono uppercase tracking-[0.2em] text-[#8A7F73]"
            >
              <span className="w-2 h-2 rounded-full bg-[#E5B537]" />
              <span>Est. 1984 • Signature Curation</span>
            </motion.div>

            <motion.h1
              initial={{ opacity: 0, y: 20 }}
              animate={{ opacity: 1, y: 0 }}
              transition={{ duration: 0.7, delay: 0.1 }}
              className="text-4xl sm:text-5xl lg:text-6xl font-light text-[#1E1E1E] tracking-tight leading-[1.1]"
            >
              About Our Brand
            </motion.h1>

            <motion.p
              initial={{ opacity: 0, y: 20 }}
              animate={{ opacity: 1, y: 0 }}
              transition={{ duration: 0.7, delay: 0.2 }}
              className="text-sm sm:text-base md:text-lg text-[#5A554E] font-light leading-relaxed max-w-md"
            >
              At Laxmi Furnitures and Electronics, design is an intimate dialogue between timeless architectural joinery and modern electronic living. We curate bespoke environments where form and acoustic clarity exist in effortless harmony.
            </motion.p>

            <motion.div
              initial={{ opacity: 0, y: 15 }}
              animate={{ opacity: 1, y: 0 }}
              transition={{ duration: 0.6, delay: 0.3 }}
              className="pt-2 flex items-center gap-4 text-xs font-medium text-[#2C2926]"
            >
              <span className="px-3.5 py-1.5 rounded-full bg-white/80 backdrop-blur-sm border border-[#E2DBD1] shadow-xs">
                Solid Certified Hardwoods
              </span>
              <span className="px-3.5 py-1.5 rounded-full bg-white/80 backdrop-blur-sm border border-[#E2DBD1] shadow-xs">
                Discrete Audio Integration
              </span>
            </motion.div>
          </div>

          {/* Interactive Hotspot Marker & Floating Preview Card */}
          <div
            className="absolute z-30"
            style={{
              top: `${MARSHALL_HOTSPOT.yPercent}%`,
              left: `${MARSHALL_HOTSPOT.xPercent}%`,
              transform: 'translate(-50%, -50%)',
            }}
          >
            {/* The Hotspot Button (Purple/Violet pulse with plus icon matching the screenshot) */}
            <div className="relative group">
              <button
                type="button"
                onClick={handleHotspotClick}
                aria-label={`Inspect ${MARSHALL_HOTSPOT.title}`}
                className="relative flex items-center justify-center w-9 h-9 md:w-11 md:h-11 rounded-full bg-[#8E44EC] text-white shadow-lg hover:scale-110 active:scale-95 transition-all duration-200 cursor-pointer"
              >
                {/* Ripple radar wave animation */}
                <span className="absolute -inset-1.5 rounded-full bg-[#8E44EC]/40 animate-ping pointer-events-none" />
                <Plus className="w-5 h-5 transition-transform duration-300 group-hover:rotate-90" />
              </button>

              {/* Glowing Pointer Line / Dot */}
              <div className="hidden md:block absolute -top-2 left-1/2 -translate-x-1/2 w-1.5 h-1.5 bg-[#8E44EC] rounded-full" />
            </div>

            {/* The Floating Preview Card (Matches the white card with thumbnail and 5 stars from the image) */}
            {showTooltip && (
              <motion.div
                initial={{ opacity: 0, y: -10, scale: 0.95 }}
                animate={{ opacity: 1, y: 0, scale: 1 }}
                transition={{ duration: 0.25 }}
                className="absolute right-0 sm:left-1/2 -top-4 sm:-top-6 -translate-y-full sm:-translate-x-1/2 w-64 md:w-72 bg-white rounded-2xl p-3 shadow-xl border border-[#E8E2D8] z-40 text-left"
              >
                {/* Card Header & Thumbnail */}
                <div className="relative rounded-xl overflow-hidden aspect-[16/9] bg-[#F5F2ED] mb-2.5">
                  <img
                    src={MARSHALL_HOTSPOT.thumbnail}
                    alt={MARSHALL_HOTSPOT.title}
                    className="w-full h-full object-cover"
                    referrerPolicy="no-referrer"
                  />
                  <div className="absolute top-2 right-2 px-2 py-0.5 rounded-full bg-black/70 backdrop-blur-sm text-[10px] font-mono text-white">
                    {MARSHALL_HOTSPOT.price}
                  </div>
                </div>

                {/* Content details */}
                <div className="space-y-1">
                  <div className="flex items-center justify-between">
                    <h2 className="text-xs font-semibold text-[#1F1E1D] tracking-tight truncate">
                      {MARSHALL_HOTSPOT.title}
                    </h2>
                    <span className="text-[10px] text-[#8A8177] font-mono">
                      {MARSHALL_HOTSPOT.category}
                    </span>
                  </div>

                  {/* Rating Stars & View Details */}
                  <div className="flex items-center justify-between pt-1">
                    <div className="flex items-center gap-0.5 text-[#E5B537]">
                      {[...Array(5)].map((_, i) => (
                        <Star key={i} className="w-3 h-3 fill-current" />
                      ))}
                      <span className="text-[10px] text-[#7A7268] ml-1 font-mono">
                        ({MARSHALL_HOTSPOT.reviewsCount})
                      </span>
                    </div>

                    <button
                      type="button"
                      onClick={() => handleOpenDetails(MARSHALL_HOTSPOT)}
                      className="text-[11px] font-semibold text-[#8E44EC] hover:text-[#6F29C5] hover:underline flex items-center gap-0.5 cursor-pointer"
                    >
                      <span>View Details</span>
                      <ArrowRight className="w-3 h-3" />
                    </button>
                  </div>
                </div>

                {/* Card pointer arrow pointing to the hotspot button */}
                <div className="absolute left-1/2 -bottom-2 -translate-x-1/2 w-4 h-4 bg-white rotate-45 border-r border-b border-[#E8E2D8]" />
              </motion.div>
            )}
          </div>
        </div>
      </div>

      {/* Quick Spec Modal when clicking "View Details" */}
      {activeModal && (
        <div className="fixed inset-0 z-50 flex items-center justify-center p-4 bg-black/60 backdrop-blur-sm">
          <div className="relative w-full max-w-lg bg-white rounded-3xl p-6 md:p-8 shadow-2xl border border-[#E5DFD5] space-y-5 animate-in fade-in zoom-in-95 duration-200">
            <button
              type="button"
              onClick={() => setActiveModal(null)}
              className="absolute top-5 right-5 p-2 rounded-full hover:bg-[#F2ECE4] text-[#6E675E] transition-colors"
            >
              <X className="w-5 h-5" />
            </button>

            <div className="flex items-start gap-4">
              <div className="w-20 h-20 rounded-2xl overflow-hidden bg-[#F2ECE4] shrink-0">
                <img
                  src={activeModal.thumbnail}
                  alt={activeModal.title}
                  className="w-full h-full object-cover"
                />
              </div>
              <div className="space-y-1">
                <span className="text-[11px] uppercase font-mono tracking-wider text-[#8A7F73]">
                  {activeModal.category}
                </span>
                <h3 className="text-xl font-medium text-[#1E1E1E]">
                  {activeModal.title}
                </h3>
                <div className="flex items-center gap-2">
                  <span className="text-base font-semibold text-[#1E1E1E]">
                    {activeModal.price}
                  </span>
                  <div className="flex items-center gap-0.5 text-[#E5B537]">
                    {[...Array(activeModal.rating)].map((_, i) => (
                      <Star key={i} className="w-3.5 h-3.5 fill-current" />
                    ))}
                  </div>
                </div>
              </div>
            </div>

            <p className="text-sm text-[#5A554E] font-light leading-relaxed">
              {activeModal.description}
            </p>

            <div className="space-y-2 border-t border-[#EAE4DC] pt-4">
              <h4 className="text-xs uppercase font-mono tracking-wider text-[#8A7F73]">
                Architectural Specifications
              </h4>
              <ul className="grid grid-cols-1 sm:grid-cols-2 gap-2 text-xs text-[#3E3A35]">
                {activeModal.specs.map((spec, i) => (
                  <li key={i} className="flex items-center gap-2">
                    <span className="w-1.5 h-1.5 rounded-full bg-[#8E44EC]" />
                    <span>{spec}</span>
                  </li>
                ))}
              </ul>
            </div>

            <div className="flex items-center gap-3 pt-3">
              <a
                href="#contact"
                onClick={() => setActiveModal(null)}
                className="flex-1 py-3 px-5 rounded-full bg-[#1E1E1E] text-white hover:bg-black font-medium text-xs text-center transition-colors shadow-sm"
              >
                Inquire With Showroom Concierge
              </a>
              <button
                type="button"
                onClick={() => setActiveModal(null)}
                className="py-3 px-5 rounded-full bg-[#F2ECE4] text-[#3E3A35] hover:bg-[#EAE4DC] font-medium text-xs transition-colors"
              >
                Close
              </button>
            </div>
          </div>
        </div>
      )}
    </section>
  );
}
