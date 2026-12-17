"use client";

import { useEffect, useRef, useState } from 'react';
import { Star, CheckCircle, Quote, ArrowUpRight } from 'lucide-react';
import {
  ROW_1_TESTIMONIALS,
  ROW_2_TESTIMONIALS,
  TestimonialItem,
} from '@/data/frontend/reviewsData';

interface OppositeMovingRowsProps {
  onSelectReview: (review: TestimonialItem) => void;
}

export default function OppositeMovingRows({ onSelectReview }: OppositeMovingRowsProps) {
  // Independent hover pause states for each row
  const [isHoveredRow1, setIsHoveredRow1] = useState(false);
  const [isHoveredRow2, setIsHoveredRow2] = useState(false);
  const [isInView, setIsInView] = useState(false);
  const containerRef = useRef<HTMLDivElement>(null);

  useEffect(() => {
    const el = containerRef.current;
    if (!el || typeof IntersectionObserver === 'undefined') {
      setIsInView(true);
      return;
    }
    const observer = new IntersectionObserver(
      ([entry]) => setIsInView(entry.isIntersecting),
      { rootMargin: '150px 0px' }
    );
    observer.observe(el);
    return () => observer.disconnect();
  }, []);

  // Duplicated arrays to ensure seamless infinite looping marquee
  const row1Items = [...ROW_1_TESTIMONIALS, ...ROW_1_TESTIMONIALS];
  const row2Items = [...ROW_2_TESTIMONIALS, ...ROW_2_TESTIMONIALS];

  return (
    <div ref={containerRef} className="relative w-full py-8 md:py-16 space-y-16 md:space-y-24 overflow-hidden">
      {/* =========================================================================
          ROW 1: Moves Left-to-Right / Marquee Left
          Independent hover pauses only Row 1, Row 2 keeps moving!
         ========================================================================= */}
      <div
        className="relative w-full overflow-hidden cursor-grab active:cursor-grabbing py-8"
        onMouseEnter={() => setIsHoveredRow1(true)}
        onMouseLeave={() => setIsHoveredRow1(false)}
      >
        {/* Soft edge blur vignettes */}
        <div className="absolute left-0 top-0 bottom-0 w-16 sm:w-32 bg-gradient-to-r from-[#FAF8F5] to-transparent z-20 pointer-events-none" />
        <div className="absolute right-0 top-0 bottom-0 w-16 sm:w-32 bg-gradient-to-l from-[#FAF8F5] to-transparent z-20 pointer-events-none" />

        <div
          className="flex items-center w-max animate-marquee-left will-change-transform"
          style={{
            animationPlayState: !isInView || isHoveredRow1 ? 'paused' : 'running',
          }}
        >
          {row1Items.map((item, index) => {
            return (
              <div
                key={`r1-${item.id}-${index}`}
                onClick={() => onSelectReview(item)}
                className={`relative shrink-0 ${item.messy.width} ${item.messy.marginRight} ${item.messy.yOffset} ${item.messy.rotation} group hover:rotate-0 hover:scale-105 hover:z-30 transition-all duration-300 cursor-pointer`}
              >
                {/* The Card with its distinctive, individual color */}
                <div
                  className={`p-6 sm:p-7 rounded-3xl ${item.colors.bg} border ${item.colors.border} shadow-md group-hover:shadow-2xl transition-all duration-300 relative overflow-hidden`}
                >
                  {/* Giant quotation watermark in background matching reference image */}
                  <div
                    className={`absolute right-4 top-2 text-7xl font-serif font-black select-none pointer-events-none ${item.colors.quoteWatermark} leading-none`}
                  >
                    ”
                  </div>

                  {/* Header: Avatar, Name & Role */}
                  <div className="flex items-start gap-3.5 mb-4 relative z-10">
                    <div className="w-12 h-12 rounded-2xl overflow-hidden shrink-0 border border-black/10 shadow-xs">
                      <img
                        src={item.avatar}
                        alt={item.name}
                        className="w-full h-full object-cover"
                      />
                    </div>

                    <div className="min-w-0 flex-1">
                      <div className="flex items-center justify-between">
                        <h4
                          className={`text-sm font-semibold truncate ${item.colors.nameColor}`}
                        >
                          {item.name}
                        </h4>
                        <ArrowUpRight className="w-3.5 h-3.5 text-[#8C8276] opacity-0 group-hover:opacity-100 transition-opacity" />
                      </div>
                      <p className={`text-xs ${item.colors.subtext} truncate`}>
                        {item.role}
                      </p>
                      <span className="text-[10px] font-mono text-[#8C8276] block truncate">
                        {item.company}
                      </span>
                    </div>
                  </div>

                  {/* Quote Text */}
                  <p
                    className={`text-xs sm:text-sm ${item.colors.text} font-light leading-relaxed mb-4 line-clamp-3 relative z-10`}
                  >
                    "{item.quote}"
                  </p>

                  {/* Rating Stars & Location */}
                  <div className="flex items-center justify-between pt-3 border-t border-black/5 relative z-10">
                    <div className="flex items-center gap-0.5 text-[#E5B537]">
                      {[...Array(item.rating)].map((_, i) => (
                        <Star key={i} className="w-3.5 h-3.5 fill-current" />
                      ))}
                    </div>
                    <span className="text-[10px] font-mono text-[#8C8276]">
                      {item.location}
                    </span>
                  </div>
                </div>
              </div>
            );
          })}
        </div>
      </div>

      {/* =========================================================================
          ROW 2: Moves in OPPOSITE direction (animate-marquee-right)
          Independent hover pauses only Row 2, Row 1 keeps moving!
         ========================================================================= */}
      <div
        className="relative w-full overflow-hidden cursor-grab active:cursor-grabbing py-8"
        onMouseEnter={() => setIsHoveredRow2(true)}
        onMouseLeave={() => setIsHoveredRow2(false)}
      >
        {/* Soft edge blur vignettes */}
        <div className="absolute left-0 top-0 bottom-0 w-16 sm:w-32 bg-gradient-to-r from-[#FAF8F5] to-transparent z-20 pointer-events-none" />
        <div className="absolute right-0 top-0 bottom-0 w-16 sm:w-32 bg-gradient-to-l from-[#FAF8F5] to-transparent z-20 pointer-events-none" />

        <div
          className="flex items-center w-max animate-marquee-right will-change-transform"
          style={{
            animationPlayState: !isInView || isHoveredRow2 ? 'paused' : 'running',
          }}
        >
          {row2Items.map((item, index) => {
            return (
              <div
                key={`r2-${item.id}-${index}`}
                onClick={() => onSelectReview(item)}
                className={`relative shrink-0 ${item.messy.width} ${item.messy.marginRight} ${item.messy.yOffset} ${item.messy.rotation} group hover:rotate-0 hover:scale-105 hover:z-30 transition-all duration-300 cursor-pointer`}
              >
                {/* The Card with its distinctive, individual color */}
                <div
                  className={`p-6 sm:p-7 rounded-3xl ${item.colors.bg} border ${item.colors.border} shadow-md group-hover:shadow-2xl transition-all duration-300 relative overflow-hidden`}
                >
                  {/* Giant quotation watermark in background matching reference image */}
                  <div
                    className={`absolute right-4 top-2 text-7xl font-serif font-black select-none pointer-events-none ${item.colors.quoteWatermark} leading-none`}
                  >
                    ”
                  </div>

                  {/* Header: Avatar, Name & Role */}
                  <div className="flex items-start gap-3.5 mb-4 relative z-10">
                    <div className="w-12 h-12 rounded-2xl overflow-hidden shrink-0 border border-black/10 shadow-xs">
                      <img
                        src={item.avatar}
                        alt={item.name}
                        className="w-full h-full object-cover"
                      />
                    </div>

                    <div className="min-w-0 flex-1">
                      <div className="flex items-center justify-between">
                        <h4
                          className={`text-sm font-semibold truncate ${item.colors.nameColor}`}
                        >
                          {item.name}
                        </h4>
                        <ArrowUpRight className="w-3.5 h-3.5 text-[#8C8276] opacity-0 group-hover:opacity-100 transition-opacity" />
                      </div>
                      <p className={`text-xs ${item.colors.subtext} truncate`}>
                        {item.role}
                      </p>
                      <span className="text-[10px] font-mono text-[#8C8276] block truncate">
                        {item.company}
                      </span>
                    </div>
                  </div>

                  {/* Quote Text */}
                  <p
                    className={`text-xs sm:text-sm ${item.colors.text} font-light leading-relaxed mb-4 line-clamp-3 relative z-10`}
                  >
                    "{item.quote}"
                  </p>

                  {/* Rating Stars & Location */}
                  <div className="flex items-center justify-between pt-3 border-t border-black/5 relative z-10">
                    <div className="flex items-center gap-0.5 text-[#E5B537]">
                      {[...Array(item.rating)].map((_, i) => (
                        <Star key={i} className="w-3.5 h-3.5 fill-current" />
                      ))}
                    </div>
                    <span className="text-[10px] font-mono text-[#8C8276]">
                      {item.location}
                    </span>
                  </div>
                </div>
              </div>
            );
          })}
        </div>
      </div>
    </div>
  );
}
