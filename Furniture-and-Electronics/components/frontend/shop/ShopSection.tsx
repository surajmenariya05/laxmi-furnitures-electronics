"use client";

import { useEffect, useMemo, useRef, useState } from 'react';
import {
  motion,
  MotionValue,
  useMotionValueEvent,
  useScroll,
  useSpring,
  useTransform,
} from 'framer-motion';
import { ArrowDown, Sparkles, Zap } from 'lucide-react';
import CollectionTabs from './CollectionTabs';
import StackedProductCard from './StackedProductCard';
import ProductModal from './ProductModal';
import CurvedSectionEdge from '../CurvedSectionEdge';
import { ProductItem, SPOTLIGHT_PRODUCTS } from '@/data/frontend/shopData';
import {
  computeCardPileFrame,
  ProductSwatchTheme,
  resolveActiveCardIndex,
  resolveSwatchTheme,
} from '@/lib/frontend/shopStack';

const FURNITURE_KEYS = ['living', 'dining', 'bedroom', 'workspace'] as const;
const ELECTRONICS_KEYS = ['audio', 'displays', 'lighting', 'climate'] as const;

interface MotionCardSlotProps {
  product: ProductItem;
  index: number;
  totalCount: number;
  scrollProgress: MotionValue<number>;
  selectedColorIndex: number;
  theme: ProductSwatchTheme;
  isActive: boolean;
  activeCardIndex: number;
  onSelectColor: (colorIdx: number) => void;
  onViewProduct: (product: ProductItem, colorIndex: number) => void;
  onFocusCard: (index: number) => void;
}

function MotionCardSlot({
  product,
  index,
  totalCount,
  scrollProgress,
  selectedColorIndex,
  theme,
  isActive,
  activeCardIndex,
  onSelectColor,
  onViewProduct,
  onFocusCard,
}: MotionCardSlotProps) {
  const y = useTransform(
    scrollProgress,
    (p) => computeCardPileFrame(index, totalCount, p).translateY
  );
  const scale = useTransform(
    scrollProgress,
    (p) => computeCardPileFrame(index, totalCount, p).scale
  );
  const opacity = useTransform(
    scrollProgress,
    (p) => computeCardPileFrame(index, totalCount, p).opacity
  );
  const pointerEvents = useTransform(scrollProgress, (p) =>
    computeCardPileFrame(index, totalCount, p).isVisible ? 'auto' : 'none'
  );

  const isBuried = index < activeCardIndex;

  return (
    <motion.div
      style={{
        y,
        scale,
        opacity,
        pointerEvents,
        zIndex: 10 + index * 10,
        transformOrigin: 'top center',
      }}
      className="col-start-1 row-start-1 w-full will-change-transform"
    >
      <StackedProductCard
        product={product}
        index={index}
        totalCount={totalCount}
        selectedColorIndex={selectedColorIndex}
        theme={theme}
        isActive={isActive}
        isBuried={isBuried}
        onSelectColor={onSelectColor}
        onViewProduct={onViewProduct}
        onFocusCard={() => onFocusCard(index)}
      />
    </motion.div>
  );
}

interface DesktopPileStageProps {
  products: ProductItem[];
  activeCardIndex: number;
  isDarkBackdrop: boolean;
  backdropHex: string;
  selectedColors: Record<string, number>;
  collection: 'furniture' | 'electronics';
  onCollectionChange: (col: 'furniture' | 'electronics') => void;
  onActiveIndexChange: (nextIndex: number) => void;
  onSelectColor: (productId: string, colorIdx: number) => void;
  onViewProduct: (product: ProductItem, colorIndex: number) => void;
}

function DesktopCardPileStage({
  products,
  activeCardIndex,
  isDarkBackdrop,
  backdropHex,
  selectedColors,
  collection,
  onCollectionChange,
  onActiveIndexChange,
  onSelectColor,
  onViewProduct,
}: DesktopPileStageProps) {
  const stackTrackRef = useRef<HTMLDivElement | null>(null);
  const [pinMode, setPinMode] = useState<'before' | 'pinned' | 'after'>('before');
  const totalCards = products.length;

  const { scrollYProgress } = useScroll({
    target: stackTrackRef,
    offset: ['start start', 'end end'],
  });

  const smoothProgress = useSpring(scrollYProgress, {
    stiffness: 175,
    damping: 28,
    mass: 0.42,
  });

  useEffect(() => {
    const syncPinMode = () => {
      const el = stackTrackRef.current;
      if (!el) return;
      const rect = el.getBoundingClientRect();
      const vh = window.innerHeight;
      if (rect.top > 0) {
        setPinMode('before');
      } else if (rect.bottom <= vh) {
        setPinMode('after');
      } else {
        setPinMode('pinned');
      }
    };

    syncPinMode();
    window.addEventListener('scroll', syncPinMode, { passive: true });
    window.addEventListener('resize', syncPinMode);
    return () => {
      window.removeEventListener('scroll', syncPinMode);
      window.removeEventListener('resize', syncPinMode);
    };
  }, [totalCards, collection]);

  useEffect(() => {
    window.dispatchEvent(
      new CustomEvent('shop-pin-change', { detail: { pinned: pinMode === 'pinned' } })
    );
    return () => {
      window.dispatchEvent(
        new CustomEvent('shop-pin-change', { detail: { pinned: false } })
      );
    };
  }, [pinMode]);

  useMotionValueEvent(scrollYProgress, 'change', (latest) => {
    const nextIdx = resolveActiveCardIndex(latest, totalCards);
    if (nextIdx !== activeCardIndex) {
      onActiveIndexChange(nextIdx);
    }
  });

  const scrollToCard = (targetIndex: number) => {
    const el = stackTrackRef.current;
    if (!el || totalCards <= 1) return;
    const rect = el.getBoundingClientRect();
    const trackTop = window.scrollY + rect.top;
    const scrollable = Math.max(1, el.offsetHeight - window.innerHeight);
    const clampedIdx = Math.max(0, Math.min(totalCards - 1, targetIndex));
    const fraction = clampedIdx / (totalCards - 1);
    window.scrollTo({
      top: trackTop + fraction * scrollable,
      behavior: 'smooth',
    });
  };

  const pinPositionClass =
    pinMode === 'pinned'
      ? 'fixed inset-x-0 top-0 h-screen z-20'
      : pinMode === 'after'
      ? 'absolute inset-x-0 bottom-0 h-screen z-10'
      : 'absolute inset-x-0 top-0 h-screen z-10';

  return (
    <div
      ref={stackTrackRef}
      data-testid="shop-card-pile-track"
      className="relative w-full"
      style={{ height: `${Math.max(220, totalCards * 80)}vh` }}
    >
      <div
        style={{ backgroundColor: backdropHex }}
        className={`${pinPositionClass} pt-5 sm:pt-6 pb-4 px-4 sm:px-6 lg:px-10 flex flex-col justify-between transition-colors duration-700 ease-out overflow-hidden ${
          isDarkBackdrop ? 'text-[#F5F2ED]' : 'text-[#181614]'
        }`}
      >
        {/* Soft tonal ambient depth glow */}
        <div
          aria-hidden="true"
          className="absolute inset-0 pointer-events-none"
          style={{
            background: isDarkBackdrop
              ? 'radial-gradient(circle at 75% 20%, rgba(255,255,255,0.08), transparent 55%)'
              : 'radial-gradient(circle at 75% 20%, rgba(0,0,0,0.05), transparent 55%)',
          }}
        />

        {/* Compact Editorial Headline & Collection Switcher (stays pinned with cards) */}
        <div className="max-w-3xl mx-auto text-center space-y-2 relative z-30 shrink-0">
          <h2
            className={`text-2xl sm:text-3xl md:text-4xl font-light tracking-tight leading-tight transition-colors duration-500 ${
              isDarkBackdrop ? 'text-white' : 'text-[#161412]'
            }`}
          >
            DESIGN THE WAY <span className="italic font-serif">YOU LIVE.</span>
          </h2>

          <div>
            <CollectionTabs
              activeCollection={collection}
              onSelectCollection={onCollectionChange}
              isDarkBackdrop={isDarkBackdrop}
            />
          </div>
        </div>

        {/* Card Deck Grid (mt-12 reserves room for up to 3 buried card headers above front card) */}
        <div className="max-w-[1200px] w-full mx-auto relative z-10 flex-1 flex flex-col justify-center min-h-0 mt-12">
          <div className="grid grid-cols-1 items-center">
            {products.map((product, index) => {
              const colorIdx = selectedColors[product.id] ?? 0;
              const cardTheme = resolveSwatchTheme(product, colorIdx);
              return (
                <MotionCardSlot
                  key={product.id}
                  product={product}
                  index={index}
                  totalCount={totalCards}
                  scrollProgress={smoothProgress}
                  selectedColorIndex={colorIdx}
                  theme={cardTheme}
                  isActive={activeCardIndex === index}
                  activeCardIndex={activeCardIndex}
                  onSelectColor={(idx) => onSelectColor(product.id, idx)}
                  onViewProduct={onViewProduct}
                  onFocusCard={scrollToCard}
                />
              );
            })}
          </div>

          {/* Minimal Interactive Card Stepper & Scroll Cue */}
          <div className="mt-6 flex items-center justify-between gap-4 px-2">
            <div
              className="flex items-center gap-2"
              role="group"
              aria-label="Jump to product card in stack"
            >
              {products.map((product, idx) => {
                const isSelected = idx === activeCardIndex;
                return (
                  <button
                    key={product.id}
                    type="button"
                    onClick={() => scrollToCard(idx)}
                    aria-label={`Jump to card ${idx + 1}: ${product.title}`}
                    aria-current={isSelected ? 'step' : undefined}
                    className={`h-8 px-3 rounded-full text-[11px] font-mono tracking-widest uppercase transition-all duration-300 cursor-pointer flex items-center gap-2 ${
                      isSelected
                        ? isDarkBackdrop
                          ? 'bg-[#FDFCFB] text-[#141210] font-semibold shadow-md'
                          : 'bg-[#171614] text-[#FDFCFB] font-semibold shadow-md'
                        : isDarkBackdrop
                        ? 'bg-white/12 text-white/80 hover:bg-white/22'
                        : 'bg-black/10 text-[#1E1C19]/80 hover:bg-black/18'
                    }`}
                  >
                    <span className="tabular-nums">{String(idx + 1).padStart(2, '0')}</span>
                    <span className="hidden sm:inline">{product.displayWord}</span>
                  </button>
                );
              })}
            </div>

            {activeCardIndex < totalCards - 1 ? (
              <button
                type="button"
                onClick={() => scrollToCard(activeCardIndex + 1)}
                className={`inline-flex items-center gap-2 text-xs font-mono tracking-[0.18em] uppercase transition-opacity cursor-pointer ${
                  isDarkBackdrop
                    ? 'text-white/75 hover:text-white'
                    : 'text-[#1E1C19]/75 hover:text-[#1E1C19]'
                }`}
              >
                <span>SCROLL FOR NEXT</span>
                <ArrowDown className="w-3.5 h-3.5 animate-bounce" />
              </button>
            ) : (
              <span
                className={`text-xs font-mono tracking-[0.18em] uppercase ${
                  isDarkBackdrop ? 'text-white/70' : 'text-[#1E1C19]/70'
                }`}
              >
                COLLECTION COMPLETE
              </span>
            )}
          </div>
        </div>
      </div>
    </div>
  );
}

interface MobileFlowStageProps {
  products: ProductItem[];
  activeCardIndex: number;
  selectedColors: Record<string, number>;
  onActiveIndexChange: (nextIndex: number) => void;
  onSelectColor: (productId: string, colorIdx: number) => void;
  onViewProduct: (product: ProductItem, colorIndex: number) => void;
}

function MobileCardFlowStage({
  products,
  activeCardIndex,
  selectedColors,
  onActiveIndexChange,
  onSelectColor,
  onViewProduct,
}: MobileFlowStageProps) {
  const itemRefs = useRef<(HTMLDivElement | null)[]>([]);

  useEffect(() => {
    const observer = new IntersectionObserver(
      (entries) => {
        let bestIdx = -1;
        let bestRatio = 0;
        entries.forEach((entry) => {
          const idxAttr = entry.target.getAttribute('data-card-index');
          if (idxAttr && entry.isIntersecting && entry.intersectionRatio >= bestRatio) {
            bestRatio = entry.intersectionRatio;
            bestIdx = Number(idxAttr);
          }
        });
        if (bestIdx >= 0) {
          onActiveIndexChange(bestIdx);
        }
      },
      { threshold: [0.35, 0.65] }
    );

    itemRefs.current.forEach((el) => {
      if (el) observer.observe(el);
    });

    return () => observer.disconnect();
  }, [products, onActiveIndexChange]);

  return (
    <div className="max-w-[780px] mx-auto px-4 pb-10 space-y-6">
      {products.map((product, index) => {
        const colorIdx = selectedColors[product.id] ?? 0;
        const theme = resolveSwatchTheme(product, colorIdx);
        return (
          <div
            key={product.id}
            data-card-index={index}
            ref={(el) => {
              itemRefs.current[index] = el;
            }}
          >
            <StackedProductCard
              product={product}
              index={index}
              totalCount={products.length}
              selectedColorIndex={colorIdx}
              theme={theme}
              isActive={activeCardIndex === index}
              onSelectColor={(idx) => onSelectColor(product.id, idx)}
              onViewProduct={onViewProduct}
            />
          </div>
        );
      })}
    </div>
  );
}

function useDesktopPileMode(): boolean {
  const [isDesktopPile, setIsDesktopPile] = useState<boolean>(() => {
    if (typeof window === 'undefined') return true;
    const wide = window.matchMedia('(min-width: 768px)').matches;
    const reduced = window.matchMedia('(prefers-reduced-motion: reduce)').matches;
    return wide && !reduced;
  });

  useEffect(() => {
    const wideQuery = window.matchMedia('(min-width: 768px)');
    const motionQuery = window.matchMedia('(prefers-reduced-motion: reduce)');
    const sync = () => setIsDesktopPile(wideQuery.matches && !motionQuery.matches);
    sync();
    wideQuery.addEventListener('change', sync);
    motionQuery.addEventListener('change', sync);
    return () => {
      wideQuery.removeEventListener('change', sync);
      motionQuery.removeEventListener('change', sync);
    };
  }, []);

  return isDesktopPile;
}

export default function ShopSection() {
  const [collection, setCollection] = useState<'furniture' | 'electronics'>('furniture');
  const [activeCardIndex, setActiveCardIndex] = useState(0);
  const [selectedColorByProductId, setSelectedColorByProductId] = useState<Record<string, number>>(
    {}
  );
  const [modalState, setModalState] = useState<{
    product: ProductItem;
    colorIndex: number;
  } | null>(null);
  const [toastMessage, setToastMessage] = useState<string | null>(null);

  const isDesktopPile = useDesktopPileMode();
  const headerRef = useRef<HTMLDivElement | null>(null);

  const activeProducts = useMemo(() => {
    const keys = collection === 'furniture' ? FURNITURE_KEYS : ELECTRONICS_KEYS;
    return keys.map((key) => SPOTLIGHT_PRODUCTS[key]).filter(Boolean);
  }, [collection]);

  const safeActiveIndex =
    activeCardIndex >= 0 && activeCardIndex < activeProducts.length ? activeCardIndex : 0;
  const activeProduct = activeProducts[safeActiveIndex] ?? activeProducts[0];
  const activeColorIdx = activeProduct ? (selectedColorByProductId[activeProduct.id] ?? 0) : 0;
  const activeTheme = resolveSwatchTheme(activeProduct, activeColorIdx);

  // Sync the active ambient backdrop color into CSS custom property for ReviewsSection boundary
  useEffect(() => {
    document.documentElement.style.setProperty('--shop-backdrop', activeTheme.backdropHex);
    return () => {
      document.documentElement.style.setProperty('--shop-backdrop', '#12100E');
    };
  }, [activeTheme.backdropHex]);

  const handleCollectionChange = (newCol: 'furniture' | 'electronics') => {
    if (newCol === collection) return;
    setCollection(newCol);
    setActiveCardIndex(0);
    if (headerRef.current) {
      const top = window.scrollY + headerRef.current.getBoundingClientRect().top - 72;
      if (window.scrollY > top + 80) {
        window.scrollTo({ top: Math.max(0, top), behavior: 'smooth' });
      }
    }
  };

  const handleSelectColor = (productId: string, colorIdx: number) => {
    setSelectedColorByProductId((prev) => ({
      ...prev,
      [productId]: colorIdx,
    }));
  };

  const showToast = (msg: string) => {
    setToastMessage(msg);
    setTimeout(() => {
      setToastMessage((curr) => (curr === msg ? null : curr));
    }, 3200);
  };

  return (
    <div className="w-full relative bg-[#FAF8F5]">
      {/* Scroll-Driven Organic Curved Transition from light About into dynamic Shop backdrop */}
      <CurvedSectionEdge
        fillColor={activeTheme.backdropHex}
        backgroundColor="#FAF8F5"
        position="top"
        maxCurveHeight={54}
      />

      <section
        id="shop-section"
        data-active-card-index={safeActiveIndex}
        data-backdrop-hex={activeTheme.backdropHex}
        style={{ backgroundColor: activeTheme.backdropHex }}
        className={`w-full relative overflow-x-clip transition-colors duration-700 ease-out ${
          activeTheme.isDarkBackdrop ? 'text-[#F5F2ED]' : 'text-[#181614]'
        }`}
      >
        {/* Editorial Headline & Collection Switcher (Mobile only; desktop pins it inside DesktopCardPileStage) */}
        {!isDesktopPile && (
          <div
            ref={headerRef}
            className="max-w-3xl mx-auto px-4 sm:px-6 pt-8 text-center space-y-4 relative z-20 mb-6"
          >
            <div
              className={`inline-flex items-center gap-2 px-4 py-1.5 rounded-full text-xs uppercase tracking-[0.2em] font-mono border transition-colors duration-500 ${
                activeTheme.isDarkBackdrop
                  ? 'bg-black/20 border-white/15 text-white/90'
                  : 'bg-white/60 border-black/10 text-[#2C2824]'
              }`}
            >
              <Sparkles className="w-3.5 h-3.5" />
              <span>Laxmi Furnitures and Electronics</span>
            </div>

            <h2
              className={`text-3xl sm:text-4xl font-light tracking-tight leading-tight transition-colors duration-500 ${
                activeTheme.isDarkBackdrop ? 'text-white' : 'text-[#161412]'
              }`}
            >
              DESIGN THE WAY <span className="italic font-serif">YOU LIVE.</span>
            </h2>

            <p
              className={`text-sm sm:text-base font-light leading-relaxed max-w-2xl mx-auto transition-colors duration-500 ${
                activeTheme.isDarkBackdrop ? 'text-white/80' : 'text-[#3A352F]'
              }`}
            >
              Scroll through our signature editions. Each piece enters the foreground with finishes
              that harmonize the surrounding space.
            </p>

            <div className="pt-2">
              <CollectionTabs
                activeCollection={collection}
                onSelectCollection={handleCollectionChange}
                isDarkBackdrop={activeTheme.isDarkBackdrop}
              />
            </div>
          </div>
        )}

        {/* Scroll-Stacking Card Pile (Desktop) / Natural Stack Flow (Mobile & Reduced Motion) */}
        <div className="relative z-10">
          {isDesktopPile ? (
            <DesktopCardPileStage
              key={collection}
              products={activeProducts}
              activeCardIndex={safeActiveIndex}
              isDarkBackdrop={activeTheme.isDarkBackdrop}
              backdropHex={activeTheme.backdropHex}
              selectedColors={selectedColorByProductId}
              collection={collection}
              onCollectionChange={handleCollectionChange}
              onActiveIndexChange={setActiveCardIndex}
              onSelectColor={handleSelectColor}
              onViewProduct={(product, colorIndex) => setModalState({ product, colorIndex })}
            />
          ) : (
            <MobileCardFlowStage
              key={collection}
              products={activeProducts}
              activeCardIndex={safeActiveIndex}
              selectedColors={selectedColorByProductId}
              onActiveIndexChange={setActiveCardIndex}
              onSelectColor={handleSelectColor}
              onViewProduct={(product, colorIndex) => setModalState({ product, colorIndex })}
            />
          )}
        </div>

        {/* Floating Action Toast */}
        {toastMessage && (
          <div className="fixed bottom-6 right-6 z-50 px-5 py-2.5 rounded-full bg-[#E3DAC9] text-[#12100E] text-xs md:text-sm font-medium shadow-2xl flex items-center gap-2 border border-white/20 animate-in fade-in zoom-in-95">
            <Zap className="w-4 h-4 text-[#8C5D3D]" />
            <span>{toastMessage}</span>
          </div>
        )}

        {/* Quick Details & Specs Modal */}
        <ProductModal
          product={modalState?.product ?? null}
          initialColorIndex={modalState?.colorIndex ?? 0}
          onClose={() => setModalState(null)}
          onSuccess={(msg) => showToast(msg)}
        />
      </section>
    </div>
  );
}
