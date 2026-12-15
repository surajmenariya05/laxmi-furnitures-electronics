"use client";

import { useState, useRef, useEffect } from 'react';
import { motion, AnimatePresence } from 'framer-motion';
import { ArrowUpRight, ChevronLeft, ChevronRight, Sparkles } from 'lucide-react';
import { SPOTLIGHT_PRODUCTS, ProductItem } from '@/data/frontend/shopData';

export interface ArcCarouselProps {
  onSelectProduct?: (product: ProductItem) => void;
}

const ARC_ITEMS: ProductItem[] = Object.values(SPOTLIGHT_PRODUCTS);

export default function ArcCarousel({ onSelectProduct }: ArcCarouselProps) {
  const [activeIndex, setActiveIndex] = useState(0);
  const containerRef = useRef<HTMLDivElement>(null);
  const [isHovered, setIsHovered] = useState(false);

  const activeProduct = ARC_ITEMS[activeIndex] || ARC_ITEMS[0];
  const total = ARC_ITEMS.length;

  const handlePrev = () => {
    setActiveIndex((prev) => (prev - 1 + total) % total);
  };

  const handleNext = () => {
    setActiveIndex((prev) => (prev + 1) % total);
  };

  // Keyboard navigation
  useEffect(() => {
    const handleKeyDown = (e: KeyboardEvent) => {
      if (!isHovered) return;
      if (e.key === 'ArrowLeft') handlePrev();
      if (e.key === 'ArrowRight') handleNext();
    };
    window.addEventListener('keydown', handleKeyDown);
    return () => window.removeEventListener('keydown', handleKeyDown);
  }, [isHovered, total]);

  // Handle horizontal mouse wheel scrub over arc
  const handleWheel = (e: React.WheelEvent) => {
    if (Math.abs(e.deltaX) > 20 || Math.abs(e.deltaY) > 40) {
      if (e.deltaX > 0 || e.deltaY > 0) {
        handleNext();
      } else {
        handlePrev();
      }
    }
  };

  return (
    <div
      ref={containerRef}
      onMouseEnter={() => setIsHovered(true)}
      onMouseLeave={() => setIsHovered(false)}
      onWheel={handleWheel}
      className="w-full pt-12 pb-6 relative select-none"
    >
      {/* Top Editorial Header */}
      <div className="flex flex-col md:flex-row md:items-end justify-between mb-8 gap-4 border-b border-[#292420] pb-6">
        <div>
          <div className="flex items-center gap-2 text-xs uppercase tracking-[0.25em] text-[#C9A982] font-mono mb-2">
            <Sparkles className="w-3.5 h-3.5" />
            <span>Interactive Arc Gallery</span>
          </div>
          <h2 className="text-3xl sm:text-4xl md:text-5xl font-light text-[#F4EFEA] tracking-tight">
            THE ARCHITECTURAL <span className="italic font-serif">INDEX.</span>
          </h2>
          <p className="text-xs sm:text-sm text-[#A89D90] font-light mt-1">
            Hover over the orbital tiles to explore pieces. Click any card for comprehensive specifications.
          </p>
        </div>

        {/* Controls & Active Index */}
        <div className="flex items-center gap-4 self-start md:self-end">
          <span className="text-xs font-mono tracking-widest text-[#94897B]">
            {String(activeIndex + 1).padStart(2, '0')} / {String(total).padStart(2, '0')}
          </span>

          <div className="flex items-center gap-1.5">
            <button
              type="button"
              onClick={handlePrev}
              aria-label="Previous arc tile"
              className="w-9 h-9 rounded-full border border-[#3A332D] hover:border-[#C9A982] bg-[#1E1B18] flex items-center justify-center text-[#B0A597] hover:text-[#FFFFFF] transition-colors cursor-pointer shadow-md"
            >
              <ChevronLeft className="w-4 h-4" />
            </button>
            <button
              type="button"
              onClick={handleNext}
              aria-label="Next arc tile"
              className="w-9 h-9 rounded-full border border-[#3A332D] hover:border-[#C9A982] bg-[#1E1B18] flex items-center justify-center text-[#B0A597] hover:text-[#FFFFFF] transition-colors cursor-pointer shadow-md"
            >
              <ChevronRight className="w-4 h-4" />
            </button>
          </div>
        </div>
      </div>

      {/* Dynamic Active Product Header Bar */}
      <div className="text-center mb-10 h-24 flex flex-col items-center justify-center">
        <AnimatePresence mode="wait">
          <motion.div
            key={activeProduct.id}
            initial={{ opacity: 0, y: 14 }}
            animate={{ opacity: 1, y: 0 }}
            exit={{ opacity: 0, y: -14 }}
            transition={{ duration: 0.3, ease: 'easeOut' }}
            className="flex flex-col items-center gap-1"
          >
            <span className="text-[11px] uppercase tracking-[0.3em] text-[#C9A982] font-mono">
              {activeProduct.tagline}
            </span>
            <h3 className="text-2xl sm:text-3xl md:text-4xl font-light text-[#FFFFFF] tracking-tight">
              {activeProduct.title}
            </h3>
            <div className="flex items-center gap-3 text-xs text-[#ABA092]">
              <span>{activeProduct.material}</span>
              <span className="text-[#594E44]">·</span>
              <span className="font-sans font-medium text-[#E3DAC9]">{activeProduct.price}</span>
            </div>
          </motion.div>
        </AnimatePresence>
      </div>

      {/* Curved Arc Stage Viewport */}
      <div className="relative w-full h-[460px] sm:h-[500px] md:h-[540px] flex items-center justify-center overflow-hidden">
        {/* Soft radial background depth */}
        <div className="absolute inset-0 bg-radial from-[#3A2A1E]/15 via-transparent to-transparent pointer-events-none" />

        {/* Outer orbital arc guide line */}
        <div className="absolute top-[380px] sm:top-[420px] md:top-[450px] w-[900px] sm:w-[1100px] md:w-[1300px] h-[700px] border border-[#2E2823]/40 rounded-[50%] pointer-events-none" />

        {/* Render Arc Tiles */}
        <div className="relative w-full h-full flex items-center justify-center">
          {ARC_ITEMS.map((item, index) => {
            // Calculate distance offset relative to active index
            let offset = index - activeIndex;
            if (offset > total / 2) offset -= total;
            if (offset < -total / 2) offset += total;

            const isCenter = offset === 0;
            const isVisible = Math.abs(offset) <= 3; // Keep nearby cards in view

            if (!isVisible) return null;

            // Compute curved arc geometry
            // Spacing angle: 14 degrees per step
            const angleDeg = offset * 13;
            const angleRad = (angleDeg * Math.PI) / 180;

            // Arc radius
            const radius = 620;
            const x = Math.sin(angleRad) * radius;
            const y = (1 - Math.cos(angleRad)) * radius * 0.45;

            // Depth calculation: Center is closest, sides recede
            const zIndex = 30 - Math.abs(offset) * 5;
            const scale = isCenter ? 1.05 : Math.max(0.72, 1 - Math.abs(offset) * 0.1);
            const opacity = isCenter ? 1 : Math.max(0.4, 1 - Math.abs(offset) * 0.22);
            const rotateZ = angleDeg * 0.85;

            return (
              <motion.div
                key={item.id}
                onMouseEnter={() => setActiveIndex(index)}
                onClick={() => onSelectProduct?.(item)}
                role="button"
                tabIndex={0}
                aria-label={`View ${item.title}`}
                onKeyDown={(e) => {
                  if (e.key === 'Enter' || e.key === ' ') {
                    e.preventDefault();
                    onSelectProduct?.(item);
                  }
                }}
                animate={{
                  x,
                  y,
                  rotateZ,
                  scale,
                  opacity,
                }}
                transition={{
                  type: 'spring',
                  stiffness: 170,
                  damping: 24,
                }}
                style={{
                  zIndex,
                  transformOrigin: '50% 120%',
                }}
                className={`absolute w-44 sm:w-52 md:w-60 aspect-[3/4] rounded-2xl md:rounded-3xl p-2.5 bg-[#1C1916] border cursor-pointer transition-shadow duration-300 flex flex-col justify-between ${
                  isCenter
                    ? 'border-[#C9A982] shadow-[0_25px_60px_-15px_rgba(0,0,0,0.9),0_0_35px_rgba(201,169,130,0.18)]'
                    : 'border-[#302A25] hover:border-[#52473E] shadow-xl'
                }`}
              >
                {/* Tile Cover Image with Luxury Matte Frame */}
                <div className="relative w-full flex-1 rounded-xl md:rounded-2xl overflow-hidden bg-[#151210]">
                  <img
                    src={item.image}
                    alt={item.title}
                    referrerPolicy="no-referrer"
                    className="w-full h-full object-cover transition-transform duration-700 hover:scale-108"
                  />
                  <div className="absolute inset-0 bg-gradient-to-t from-[#141210] via-black/20 to-transparent" />

                  {/* Category Pill Tag */}
                  <div className="absolute top-2.5 left-2.5 px-2 py-0.5 rounded-full bg-black/60 backdrop-blur-md border border-white/10 text-[9px] uppercase tracking-wider text-[#E3DAC9] font-mono">
                    {item.category}
                  </div>

                  {/* Center Pop-in Indicator */}
                  {isCenter && (
                    <div className="absolute top-2.5 right-2.5 w-6 h-6 rounded-full bg-[#E3DAC9] text-[#141210] flex items-center justify-center shadow-lg">
                      <ArrowUpRight className="w-3.5 h-3.5" />
                    </div>
                  )}
                </div>

                {/* Bottom Tile Info Block */}
                <div className="pt-2 px-1 flex items-center justify-between">
                  <div className="overflow-hidden pr-2">
                    <h4 className="text-xs md:text-sm font-medium text-[#F4EFEA] truncate">
                      {item.title}
                    </h4>
                    <p className="text-[10px] text-[#9E9387] truncate">
                      {item.material}
                    </p>
                  </div>
                  <span className="text-xs font-semibold text-[#E3DAC9] shrink-0 font-sans">
                    {item.price}
                  </span>
                </div>
              </motion.div>
            );
          })}
        </div>
      </div>

      {/* Bottom Hint */}
      <div className="text-center mt-4">
        <p className="text-[11px] text-[#7A7064] uppercase tracking-widest font-mono">
          Hover to spin carousel · Click tile to inspect detailed specifications
        </p>
      </div>
    </div>
  );
}
