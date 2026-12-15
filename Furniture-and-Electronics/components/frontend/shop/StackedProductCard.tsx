"use client";

import { ArrowUpRight } from 'lucide-react';
import type { ProductItem } from '@/data/frontend/shopData';
import { ProductSwatchTheme, resolveSwatchTheme } from '@/lib/frontend/shopStack';
import ProductVisualStage from './productVisuals';

export interface StackedProductCardProps {
  product: ProductItem;
  index: number;
  totalCount: number;
  selectedColorIndex: number;
  theme?: ProductSwatchTheme;
  isActive: boolean;
  isBuried?: boolean;
  onSelectColor: (colorIdx: number) => void;
  onViewProduct: (product: ProductItem, colorIndex: number) => void;
  onFocusCard?: () => void;
}

export default function StackedProductCard({
  product,
  index,
  totalCount,
  selectedColorIndex,
  theme: providedTheme,
  isActive,
  isBuried = false,
  onSelectColor,
  onViewProduct,
  onFocusCard,
}: StackedProductCardProps) {
  const safeColorIdx =
    selectedColorIndex >= 0 && selectedColorIndex < product.colors.length
      ? selectedColorIndex
      : 0;
  const activeColor = product.colors[safeColorIdx];
  const theme = providedTheme ?? resolveSwatchTheme(product, safeColorIdx);

  const formattedIndex = String(index + 1).padStart(2, '0');
  const formattedTotal = String(totalCount).padStart(2, '0');

  return (
    <article
      aria-label={`${product.title} — ${activeColor?.name ?? ''}`}
      onClick={() => {
        if (isBuried && onFocusCard) {
          onFocusCard();
        }
      }}
      className={`group/card relative w-full bg-[#FDFCFB] text-[#171614] rounded-3xl md:rounded-[2rem] border border-black/[0.06] overflow-hidden transition-shadow duration-500 ${
        isActive
          ? 'shadow-[0_32px_70px_-18px_rgba(0,0,0,0.42),0_4px_20px_-6px_rgba(0,0,0,0.18)]'
          : 'shadow-[0_20px_48px_-14px_rgba(0,0,0,0.34)]'
      } ${isBuried ? 'cursor-pointer' : ''}`}
    >
      {/* Buried card subtle veil so stacked depth reads effortlessly */}
      {isBuried && (
        <div
          aria-hidden="true"
          className="absolute inset-0 bg-[#141210]/[0.06] pointer-events-none z-20 transition-opacity duration-300"
        />
      )}

      {/* =========================================================================
          1. INTERNAL CARD TOP BAR (img1 chrome: Monogram · Tonal Spec Pill · Price)
         ========================================================================= */}
      <div className="relative z-10 flex items-center justify-between gap-4 px-5 sm:px-8 pt-4 sm:pt-5 pb-2">
        {/* Left: Compact Brand Lockup */}
        <div className="flex items-center gap-2 shrink-0">
          <span
            className="w-6 h-6 rounded-full flex items-center justify-center text-[10px] font-bold tracking-tight transition-colors duration-500"
            style={{
              background: `linear-gradient(135deg, ${theme.ctaFromHex}, ${theme.ctaToHex})`,
              color: theme.ctaTextHex,
            }}
          >
            L
          </span>
          <span className="text-xs sm:text-sm font-semibold tracking-[0.2em] uppercase text-[#1F1D1A] whitespace-nowrap">
            LAXMI
          </span>
        </div>

        {/* Center: Tonal Gradient Pill Strip matching img1 */}
        <div
          className="hidden md:flex items-center gap-5 px-6 py-1.5 rounded-full text-[11px] font-medium tracking-[0.12em] uppercase transition-all duration-500 whitespace-nowrap"
          style={{
            background: `linear-gradient(90deg, ${theme.arcLightHex}, ${theme.badgeBgHex} 55%, ${theme.arcLightHex})`,
            color: theme.badgeTextHex,
          }}
        >
          <span>{product.collection === 'furniture' ? 'ARCHITECTURE' : 'SMART LIVING'}</span>
          <span aria-hidden="true" className="opacity-45">·</span>
          <span className="tabular-nums">
            CARD {formattedIndex} / {formattedTotal}
          </span>
          <span aria-hidden="true" className="opacity-45">·</span>
          <span>{product.dimensions}</span>
        </div>

        {/* Right: Tabular Price & Quick Open Button */}
        <div className="flex items-center gap-2.5 shrink-0">
          <span className="text-sm sm:text-base font-semibold text-[#171614] tabular-nums whitespace-nowrap">
            {product.price}
          </span>
          <button
            type="button"
            onClick={(e) => {
              e.stopPropagation();
              onViewProduct(product, safeColorIdx);
            }}
            aria-label={`Open quick specs for ${product.title}`}
            className="w-8 h-8 rounded-full border border-black/10 hover:border-black/30 bg-white flex items-center justify-center text-[#171614] transition-transform duration-200 hover:scale-105 cursor-pointer"
          >
            <ArrowUpRight className="w-4 h-4" />
          </button>
        </div>
      </div>

      {/* =========================================================================
          2. MAIN 2-COLUMN EDITORIAL SPLIT (Left Specs & Swatches · Right Arcs)
         ========================================================================= */}
      <div className="relative grid grid-cols-1 lg:grid-cols-12 items-stretch min-h-[340px] sm:min-h-[355px] lg:min-h-[365px]">
        {/* Left Column: Oversized Display Typography, Swatches & Gradient Pill CTA */}
        <div className="lg:col-span-6 relative z-10 flex flex-col justify-center px-6 sm:px-10 lg:pl-12 lg:pr-6 py-4 sm:py-5">
          <div className="max-w-md space-y-3.5">
            {/* Series label */}
            <p className="text-[11px] font-mono uppercase tracking-[0.22em] text-[#6E685F]">
              {product.tagline}
            </p>

            {/* Oversized Geometric Display Word + Tonal Badge (img1 hero lockup) */}
            <div className="space-y-1.5">
              <div className="flex flex-wrap items-baseline gap-3">
                <h3 className="text-4xl sm:text-5xl xl:text-[3.5rem] font-extrabold tracking-tight leading-[0.95] text-[#141311] uppercase">
                  {product.displayWord}
                </h3>
                <span
                  className="inline-flex items-center px-3 py-1 rounded-md text-[11px] font-bold tracking-[0.2em] uppercase transition-all duration-500 shadow-xs"
                  style={{
                    background: `linear-gradient(135deg, ${theme.arcLightHex}, ${theme.ctaFromHex})`,
                    color: theme.badgeTextHex,
                  }}
                >
                  {product.displayBadge}
                </span>
              </div>

              <div className="text-sm sm:text-base font-bold tracking-[0.06em] uppercase text-[#1C1A17] pt-1">
                {product.specHighlight}
              </div>
              <p className="text-xs sm:text-sm text-[#57524A] leading-relaxed font-normal">
                {product.description}
              </p>
            </div>

            {/* Interactive Swatches ("COLORS" selector matching img1) */}
            <div className="pt-1 space-y-2">
              <div className="flex items-center gap-3">
                <div className="flex items-center gap-2.5" role="group" aria-label={`Finish options for ${product.title}`}>
                  {product.colors.map((color, colorIdx) => {
                    const isColorSelected = safeColorIdx === colorIdx;
                    return (
                      <button
                        key={color.name}
                        type="button"
                        onClick={(e) => {
                          e.stopPropagation();
                          onSelectColor(colorIdx);
                        }}
                        aria-label={`Select ${color.name} finish`}
                        aria-pressed={isColorSelected}
                        title={color.name}
                        className={`w-5 h-5 sm:w-6 sm:h-6 rounded-full transition-all duration-200 cursor-pointer border ${
                          isColorSelected
                            ? 'scale-115 ring-2 ring-offset-2 ring-[#171614] border-white shadow-sm'
                            : 'border-black/15 opacity-85 hover:opacity-100 hover:scale-105'
                        }`}
                        style={{ backgroundColor: color.hex }}
                      />
                    );
                  })}
                </div>
                <span className="text-xs font-medium text-[#3D3832]">
                  {activeColor?.name}
                </span>
              </div>
              <div className="text-[10px] font-semibold tracking-[0.24em] uppercase text-[#756E64]">
                COLORS
              </div>
            </div>

            {/* Primary Gradient Pill CTA matching img1's ADD TO CART pill */}
            <div className="pt-1 flex flex-wrap items-center gap-4">
              <button
                type="button"
                onClick={(e) => {
                  e.stopPropagation();
                  onViewProduct(product, safeColorIdx);
                }}
                className="px-7 py-3 rounded-full text-xs font-bold tracking-[0.16em] uppercase transition-all duration-300 shadow-md hover:shadow-lg hover:scale-[1.02] active:scale-[0.98] cursor-pointer whitespace-nowrap"
                style={{
                  background: `linear-gradient(90deg, ${theme.ctaFromHex}, ${theme.ctaToHex})`,
                  color: theme.ctaTextHex,
                }}
              >
                VIEW DETAILS &amp; SPECS
              </button>

              <span className="text-xs text-[#6B655C] font-medium">
                {product.material}
              </span>
            </div>

            {/* Footnote matching img1 bottom micro-caption */}
            <p className="text-[11px] font-mono text-[#736D64] pt-1">
              {product.footnote}
            </p>
          </div>
        </div>

        {/* Right Column: Concentric Tonal Arcs + Crisp Studio Product Visual */}
        <div className="lg:col-span-6 relative min-h-[260px] sm:min-h-[310px] lg:min-h-full flex items-center justify-center overflow-hidden">
          {/* Concentric quarter-arc rings radiating from bottom-right (img1 signature backdrop) */}
          <div
            aria-hidden="true"
            className="absolute -bottom-16 -right-12 w-[470px] h-[470px] sm:w-[540px] sm:h-[540px] rounded-full transition-colors duration-700 ease-out pointer-events-none"
            style={{ backgroundColor: theme.arcLightHex }}
          />
          <div
            aria-hidden="true"
            className="absolute -bottom-16 -right-12 w-[370px] h-[370px] sm:w-[430px] sm:h-[430px] rounded-full transition-colors duration-700 ease-out pointer-events-none"
            style={{ backgroundColor: theme.arcMidHex }}
          />
          <div
            aria-hidden="true"
            className="absolute -bottom-16 -right-12 w-[265px] h-[265px] sm:w-[310px] sm:h-[310px] rounded-full transition-colors duration-700 ease-out pointer-events-none"
            style={{ backgroundColor: theme.arcDeepHex }}
          />

          {/* Centered Product Visual */}
          <div className="relative z-10 w-full h-full flex items-center justify-center px-4 py-4">
            <ProductVisualStage
              product={product}
              accentHex={theme.arcMidHex}
              deepHex={theme.arcDeepHex}
              lightHex={theme.arcLightHex}
            />
          </div>
        </div>
      </div>
    </article>
  );
}
