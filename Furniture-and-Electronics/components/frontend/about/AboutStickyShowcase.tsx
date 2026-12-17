"use client";

import { useState, useEffect, useRef } from 'react';
import { motion, useScroll, useTransform } from 'framer-motion';
import {
  Sparkles,
  ArrowRight,
  Layers,
  CheckCircle2,
  X,
  Compass,
  Palette,
} from 'lucide-react';
import {
  STICKY_FEATURE_CARDS,
  BACKGROUND_CONFIGS,
  StickyFeatureCard,
  BackgroundConfig,
} from '@/data/frontend/aboutData';

export default function AboutStickyShowcase() {
  const containerRef = useRef<HTMLDivElement>(null);
  const [activeThemeId, setActiveThemeId] = useState<string>('alabaster');
  const [selectedDetailsCard, setSelectedDetailsCard] = useState<StickyFeatureCard | null>(null);

  // Monitor scroll progression through the section
  const { scrollYProgress } = useScroll({
    target: containerRef,
    offset: ['start start', 'end end'],
  });

  // Track scroll position to automatically shift background themes smoothly
  useEffect(() => {
    const unsubscribe = scrollYProgress.on('change', (latest) => {
      if (latest < 0.45) {
        setActiveThemeId('alabaster');
      } else if (latest < 0.8) {
        setActiveThemeId('warm-sand');
      } else {
        setActiveThemeId('nordic-stone');
      }
    });
    return () => unsubscribe();
  }, [scrollYProgress]);

  const activeTheme =
    BACKGROUND_CONFIGS.find((c) => c.id === activeThemeId) ||
    BACKGROUND_CONFIGS[0];

  return (
    <section
      ref={containerRef}
      className={`relative w-full transition-colors duration-700 ease-in-out ${activeTheme.bgColor} py-20 md:py-32 px-6 md:px-12`}
    >
      <div className="max-w-[1536px] mx-auto">
        {/* Feature Cards Container with Sticky Flow */}
        <div className="space-y-32 md:space-y-48">
          {STICKY_FEATURE_CARDS.map((card, index) => {
            const isImageRight = card.imagePosition === 'right';

            return (
              <div
                key={card.id}
                className="grid grid-cols-1 lg:grid-cols-12 gap-12 lg:gap-16 items-center"
              >
                {/* Column 1 (Left on desktop) */}
                <div
                  className={`lg:col-span-5 space-y-6 ${
                    isImageRight ? 'order-1' : 'order-2 lg:order-2'
                  }`}
                >
                  <motion.div
                    initial={{ opacity: 0, y: 20 }}
                    whileInView={{ opacity: 1, y: 0 }}
                    viewport={{ once: true, margin: '-100px' }}
                    transition={{ duration: 0.6 }}
                    className="space-y-4"
                  >
                    <div className="inline-flex items-center gap-2 text-xs font-mono uppercase tracking-[0.2em] text-[#8C8276]">
                      <Compass className="w-3.5 h-3.5 text-[#C9A982]" />
                      <span>{card.badge}</span>
                    </div>

                    <h3 className="text-3xl sm:text-4xl md:text-5xl font-light text-[#1E1E1E] tracking-tight leading-[1.15]">
                      {card.title}
                    </h3>

                    <p className="text-sm sm:text-base md:text-lg text-[#5E5850] font-light leading-relaxed">
                      {card.description}
                    </p>

                    {/* Distinctive Warm Yellow CTA Button matching the reference image */}
                    <div className="pt-2">
                      {card.buttonLink.startsWith('/') ? (
                        <a
                          href={card.buttonLink}
                          className="inline-flex items-center justify-center px-8 py-3.5 rounded-full bg-[#FEE500] hover:bg-[#F0D800] text-[#1E1E1E] font-medium text-sm tracking-wide shadow-xs hover:shadow-md hover:scale-[1.02] active:scale-[0.98] transition-all duration-200 cursor-pointer"
                        >
                          {card.buttonText}
                        </a>
                      ) : (
                        <button
                          type="button"
                          onClick={() => setSelectedDetailsCard(card)}
                          className="inline-flex items-center justify-center px-8 py-3.5 rounded-full bg-[#FEE500] hover:bg-[#F0D800] text-[#1E1E1E] font-medium text-sm tracking-wide shadow-xs hover:shadow-md hover:scale-[1.02] active:scale-[0.98] transition-all duration-200 cursor-pointer"
                        >
                          {card.buttonText}
                        </button>
                      )}
                    </div>
                  </motion.div>
                </div>

                {/* Column 2: Distinctive Asymmetrical Curved Media Frame */}
                <div
                  className={`lg:col-span-7 ${
                    isImageRight ? 'order-2' : 'order-1 lg:order-1'
                  }`}
                >
                  <motion.div
                    initial={{ opacity: 0, scale: 0.96 }}
                    whileInView={{ opacity: 1, scale: 1 }}
                    viewport={{ once: true, margin: '-100px' }}
                    transition={{ duration: 0.7 }}
                    className="relative group"
                  >
                    {/* The Asymmetric Curved Card Container */}
                    <div
                      className={`relative overflow-hidden aspect-[4/3] sm:aspect-[16/10] bg-[#E8E2D8] shadow-2xl border border-[#E0D9CE] transition-all duration-500 ${
                        card.cornerCurve === 'top-left'
                          ? 'rounded-tl-[80px] sm:rounded-tl-[120px] lg:rounded-tl-[150px] rounded-br-[28px] rounded-tr-[24px] rounded-bl-[24px]'
                          : 'rounded-tr-[80px] sm:rounded-tr-[120px] lg:rounded-tr-[150px] rounded-bl-[28px] rounded-tl-[24px] rounded-br-[24px]'
                      }`}
                    >
                      <img
                        src={card.imageUrl}
                        alt={card.imageAlt}
                        className="w-full h-full object-cover group-hover:scale-105 transition-transform duration-700 ease-out"
                        referrerPolicy="no-referrer"
                      />

                      {/* Subtle floating spec badge in bottom corner */}
                      <div className="absolute bottom-5 left-5 right-5 p-4 rounded-2xl bg-white/80 backdrop-blur-md border border-white/40 shadow-xs flex items-center justify-between">
                        <div>
                          <span className="text-[10px] font-mono uppercase tracking-wider text-[#8A7F73] block">
                            Material Architecture
                          </span>
                          <span className="text-xs md:text-sm text-[#1E1E1E] font-medium block truncate">
                            {card.details.materials}
                          </span>
                        </div>
                        <span className="text-[11px] font-mono text-[#5E5850] shrink-0 bg-black/5 px-2.5 py-1 rounded-lg">
                          {card.details.dimensions}
                        </span>
                      </div>
                    </div>
                  </motion.div>
                </div>
              </div>
            );
          })}
        </div>
      </div>

      {/* Learn More Details Modal */}
      {selectedDetailsCard && (
        <div className="fixed inset-0 z-50 flex items-center justify-center p-4 bg-black/60 backdrop-blur-sm">
          <div className="relative w-full max-w-lg bg-white rounded-3xl p-6 md:p-8 shadow-2xl border border-[#E5DFD5] space-y-5 animate-in fade-in zoom-in-95 duration-200">
            <button
              type="button"
              onClick={() => setSelectedDetailsCard(null)}
              className="absolute top-5 right-5 p-2 rounded-full hover:bg-[#F2ECE4] text-[#6E675E] transition-colors"
            >
              <X className="w-5 h-5" />
            </button>

            <div className="space-y-2">
              <span className="text-[11px] uppercase font-mono tracking-wider text-[#8A7F73]">
                {selectedDetailsCard.badge}
              </span>
              <h3 className="text-2xl font-light text-[#1E1E1E]">
                {selectedDetailsCard.title}
              </h3>
            </div>

            <p className="text-sm text-[#5A554E] font-light leading-relaxed">
              {selectedDetailsCard.description}
            </p>

            <div className="space-y-3 border-t border-[#EAE4DC] pt-4">
              <h4 className="text-xs uppercase font-mono tracking-wider text-[#8A7F73]">
                Artisanal Notes & Specifications
              </h4>
              <div className="space-y-2 text-xs text-[#3E3A35]">
                <div className="flex justify-between py-1.5 border-b border-[#F0EAE1]">
                  <span className="text-[#8A8177]">Materiality</span>
                  <span className="font-medium text-[#1E1E1E]">
                    {selectedDetailsCard.details.materials}
                  </span>
                </div>
                <div className="flex justify-between py-1.5 border-b border-[#F0EAE1]">
                  <span className="text-[#8A8177]">Dimensions</span>
                  <span className="font-mono text-[#1E1E1E]">
                    {selectedDetailsCard.details.dimensions}
                  </span>
                </div>
                <div className="flex justify-between py-1.5 border-b border-[#F0EAE1]">
                  <span className="text-[#8A8177]">Surface Treatment</span>
                  <span className="font-medium text-[#1E1E1E]">
                    {selectedDetailsCard.details.finish}
                  </span>
                </div>
              </div>
            </div>

            <div className="flex items-center gap-3 pt-3">
              <a
                href="/shop"
                className="flex-1 py-3 px-5 rounded-full bg-[#FEE500] hover:bg-[#F0D800] text-[#1E1E1E] font-medium text-xs text-center transition-colors shadow-xs"
              >
                Explore In Shop
              </a>
              <button
                type="button"
                onClick={() => setSelectedDetailsCard(null)}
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
