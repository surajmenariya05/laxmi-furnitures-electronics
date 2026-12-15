"use client";

import { useState } from 'react';
import { motion, AnimatePresence } from 'framer-motion';
import { ChevronLeft, ChevronRight, ArrowUpRight, Sparkles } from 'lucide-react';
import { ProductItem } from '@/data/frontend/shopData';

export interface SpotlightPreviewProps {
  product: ProductItem;
  currentIndex: number;
  totalCount: number;
  onPrev?: () => void;
  onNext?: () => void;
  onViewProduct: (product: ProductItem) => void;
}

export default function SpotlightPreview({
  product,
  currentIndex,
  totalCount,
  onPrev,
  onNext,
  onViewProduct,
}: SpotlightPreviewProps) {
  const [selectedColorIndex, setSelectedColorIndex] = useState(0);
  const safeColorIndex =
    selectedColorIndex < product.colors.length ? selectedColorIndex : 0;

  // Format index as 01 / 04
  const formattedIndex = String(currentIndex + 1).padStart(2, '0');
  const formattedTotal = String(totalCount).padStart(2, '0');

  return (
    <div className="w-full relative rounded-3xl md:rounded-[2.5rem] bg-[#171412] border border-[#2E2824] p-6 sm:p-8 md:p-12 overflow-hidden shadow-2xl">
      {/* Ambient warm light backdrop glow */}
      <div className="absolute top-1/4 right-1/4 w-96 h-96 bg-[#8B5A3E]/10 rounded-full blur-3xl pointer-events-none" />

      {/* Top Bar with Pagination */}
      <div className="flex items-center justify-between mb-8 border-b border-[#2A2420] pb-4 relative z-10">
        <div className="flex items-center gap-2">
          <Sparkles className="w-4 h-4 text-[#C9A982]" />
          <span className="text-xs uppercase tracking-[0.2em] text-[#A69B8D] font-mono">
            {product.tagline}
          </span>
        </div>

        <div className="flex items-center gap-4">
          <span className="text-xs font-mono tracking-widest text-[#94897B]">
            {formattedIndex} / {formattedTotal}
          </span>
          <div className="flex items-center gap-1.5">
            <button
              type="button"
              onClick={onPrev}
              aria-label="Previous product"
              className="w-8 h-8 rounded-full border border-[#3A332D] hover:border-[#C9A982] flex items-center justify-center text-[#B0A597] hover:text-[#FFFFFF] transition-colors cursor-pointer"
            >
              <ChevronLeft className="w-4 h-4" />
            </button>
            <button
              type="button"
              onClick={onNext}
              aria-label="Next product"
              className="w-8 h-8 rounded-full border border-[#3A332D] hover:border-[#C9A982] flex items-center justify-center text-[#B0A597] hover:text-[#FFFFFF] transition-colors cursor-pointer"
            >
              <ChevronRight className="w-4 h-4" />
            </button>
          </div>
        </div>
      </div>

      {/* 2-Column Spotlight Split */}
      <div className="grid grid-cols-1 lg:grid-cols-12 gap-8 lg:gap-12 items-center relative z-10">
        {/* Left Column: Architectural Product Showcase Visual */}
        <div className="lg:col-span-7 flex flex-col items-center justify-center">
          <div className="relative w-full aspect-[4/3] rounded-2xl md:rounded-3xl overflow-hidden bg-[#1E1B18] border border-[#332C27] flex items-center justify-center group">
            <AnimatePresence mode="wait">
              <motion.img
                key={product.id + product.category}
                src={product.image}
                alt={product.title}
                referrerPolicy="no-referrer"
                initial={{ opacity: 0, scale: 0.96 }}
                animate={{ opacity: 1, scale: 1 }}
                exit={{ opacity: 0, scale: 1.02 }}
                transition={{ duration: 0.45, ease: 'easeOut' }}
                className="w-full h-full object-cover transition-transform duration-700 group-hover:scale-104"
              />
            </AnimatePresence>

            <div className="absolute inset-0 bg-gradient-to-t from-[#141210]/60 via-transparent to-transparent pointer-events-none" />

            {/* Current Color Indicator badge */}
            <div className="absolute bottom-4 left-4 px-3 py-1.5 rounded-full bg-black/60 backdrop-blur-md border border-white/10 text-xs text-[#E3DAC9] flex items-center gap-2">
              <span
                className="w-2.5 h-2.5 rounded-full border border-white/30"
                style={{ backgroundColor: product.colors[safeColorIndex]?.hex || '#fff' }}
              />
              <span className="text-[11px] font-medium tracking-wide">
                {product.colors[safeColorIndex]?.name}
              </span>
            </div>
          </div>
        </div>

        {/* Right Column: Animated Product Specs & Pricing */}
        <div className="lg:col-span-5 flex flex-col justify-center text-left">
          <AnimatePresence mode="wait">
            <motion.div
              key={product.id}
              initial={{ opacity: 0, y: 12 }}
              animate={{ opacity: 1, y: 0 }}
              exit={{ opacity: 0, y: -12 }}
              transition={{ duration: 0.35, ease: 'easeOut' }}
              className="space-y-6"
            >
              <div>
                <h3 className="text-2xl sm:text-3xl md:text-4xl font-light text-[#F4EFEA] tracking-tight leading-snug">
                  {product.title}
                </h3>
                <p className="text-sm md:text-base text-[#ABA092] mt-3 font-light leading-relaxed">
                  {product.description}
                </p>
              </div>

              {/* Technical Specifications */}
              <div className="grid grid-cols-2 gap-4 py-4 border-y border-[#2B2521] text-xs">
                <div>
                  <span className="text-[#877C6F] uppercase tracking-wider block mb-1 text-[10px]">
                    Material & Finish
                  </span>
                  <span className="text-[#E6E0D6] font-medium block">
                    {product.material}
                  </span>
                </div>

                <div>
                  <span className="text-[#877C6F] uppercase tracking-wider block mb-1 text-[10px]">
                    Dimensions
                  </span>
                  <span className="text-[#E6E0D6] font-mono block">
                    {product.dimensions}
                  </span>
                </div>
              </div>

              {/* Color Swatches */}
              <div>
                <div className="flex items-center justify-between mb-2">
                  <span className="text-[11px] uppercase tracking-widest text-[#8C8174]">
                    Colorway Selection
                  </span>
                  <span className="text-xs text-[#C8BFB3] font-medium">
                    {product.colors[safeColorIndex]?.name}
                  </span>
                </div>
                <div className="flex items-center gap-2.5">
                  {product.colors.map((color, idx) => (
                    <button
                      key={color.name}
                      type="button"
                      onClick={() => setSelectedColorIndex(idx)}
                      aria-label={`Select ${color.name} finish`}
                      className={`w-6 h-6 rounded-full transition-transform cursor-pointer relative ${
                        safeColorIndex === idx
                          ? 'ring-2 ring-[#C9A982] ring-offset-2 ring-offset-[#171412] scale-110'
                          : 'hover:scale-105 opacity-80 hover:opacity-100'
                      }`}
                      style={{ backgroundColor: color.hex }}
                    />
                  ))}
                </div>
              </div>

              {/* Price & Primary Buy CTA */}
              <div className="pt-2 flex items-center justify-between gap-4">
                <div>
                  <span className="text-[10px] uppercase tracking-widest text-[#877C6F] block">
                    Retail Price
                  </span>
                  <span className="text-2xl md:text-3xl font-light text-[#FFFFFF] tracking-tight font-sans">
                    {product.price}
                  </span>
                </div>

                <button
                  type="button"
                  onClick={() => onViewProduct(product)}
                  className="flex items-center gap-2 px-6 py-3 rounded-full bg-[#E3DAC9] hover:bg-[#FFFFFF] text-[#141210] font-medium text-xs md:text-sm tracking-wider uppercase transition-all shadow-lg hover:shadow-xl cursor-pointer group"
                >
                  <span>VIEW PRODUCT</span>
                  <ArrowUpRight className="w-4 h-4 transition-transform group-hover:translate-x-0.5 group-hover:-translate-y-0.5" />
                </button>
              </div>
            </motion.div>
          </AnimatePresence>
        </div>
      </div>
    </div>
  );
}
