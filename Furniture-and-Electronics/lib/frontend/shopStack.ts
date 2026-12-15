import type { ProductItem } from '@/data/frontend/shopData';

export interface ProductSwatchTheme {
  backdropHex: string;
  arcLightHex: string;
  arcMidHex: string;
  arcDeepHex: string;
  ctaFromHex: string;
  ctaToHex: string;
  ctaTextHex: string;
  badgeBgHex: string;
  badgeTextHex: string;
  isDarkBackdrop: boolean;
}

export interface CardPileFrame {
  scale: number;
  translateY: number;
  opacity: number;
  zIndex: number;
  isVisible: boolean;
  isActive: boolean;
  isBuried: boolean;
}

const DEFAULT_PALETTE: ProductSwatchTheme = {
  backdropHex: '#435844',
  arcLightHex: '#DDE8DB',
  arcMidHex: '#93AF93',
  arcDeepHex: '#4A634C',
  ctaFromHex: '#A7C3A4',
  ctaToHex: '#638065',
  ctaTextHex: '#0F1A10',
  badgeBgHex: '#B8D0B6',
  badgeTextHex: '#152417',
  isDarkBackdrop: true,
};

function clamp(value: number, min: number, max: number): number {
  return Math.min(max, Math.max(min, value));
}

function parseHex(hex: string): [number, number, number] {
  const clean = hex.replace('#', '').trim();
  if (clean.length === 3) {
    const r = parseInt(clean[0] + clean[0], 16);
    const g = parseInt(clean[1] + clean[1], 16);
    const b = parseInt(clean[2] + clean[2], 16);
    return [r, g, b];
  }
  if (clean.length === 6) {
    const r = parseInt(clean.slice(0, 2), 16);
    const g = parseInt(clean.slice(2, 4), 16);
    const b = parseInt(clean.slice(4, 6), 16);
    if (!Number.isNaN(r) && !Number.isNaN(g) && !Number.isNaN(b)) {
      return [r, g, b];
    }
  }
  return [67, 88, 68];
}

function toHex(r: number, g: number, b: number): string {
  const part = (n: number) => clamp(Math.round(n), 0, 255).toString(16).padStart(2, '0');
  return `#${part(r)}${part(g)}${part(b)}`.toUpperCase();
}

function mixHex(hexA: string, hexB: string, weightB: number): string {
  const w = clamp(weightB, 0, 1);
  const [r1, g1, b1] = parseHex(hexA);
  const [r2, g2, b2] = parseHex(hexB);
  return toHex(r1 * (1 - w) + r2 * w, g1 * (1 - w) + g2 * w, b1 * (1 - w) + b2 * w);
}

/**
 * Computes WCAG relative luminance (0 = black, 1 = white) for automatic foreground contrast switching.
 */
export function getRelativeLuminance(hex: string): number {
  const [r8, g8, b8] = parseHex(hex);
  const channel = (c: number) => {
    const s = c / 255;
    return s <= 0.03928 ? s / 12.92 : Math.pow((s + 0.055) / 1.055, 2.4);
  };
  return 0.2126 * channel(r8) + 0.7152 * channel(g8) + 0.0722 * channel(b8);
}

/**
 * Generates an img1-aligned 4-tone ambient & concentric arc palette directly from any swatch hex.
 * Curated overrides ensure iconic studio finishes match the deep organic richness of the reference.
 */
const CURATED_SWATCH_THEMES: Record<string, Partial<ProductSwatchTheme>> = {
  '#33443B': {
    // Forest Velvet / Sage Green (reference green card feel)
    backdropHex: '#465D49',
    arcLightHex: '#DAE6D8',
    arcMidHex: '#92AE93',
    arcDeepHex: '#445F47',
    ctaFromHex: '#A7C3A4',
    ctaToHex: '#638065',
    ctaTextHex: '#0F1A10',
    badgeBgHex: '#B6D0B4',
    badgeTextHex: '#152417',
  },
  '#DED6CB': {
    // Oatmeal Bouclé
    backdropHex: '#CFC5B6',
    arcLightHex: '#F3EFE9',
    arcMidHex: '#D9CFC1',
    arcDeepHex: '#A89B89',
    ctaFromHex: '#E8DFD3',
    ctaToHex: '#B6A894',
    ctaTextHex: '#1E1B18',
    badgeBgHex: '#E5DCCE',
    badgeTextHex: '#25201B',
  },
  '#A7664F': {
    // Warm Terracotta
    backdropHex: '#8C523E',
    arcLightHex: '#F2DDD4',
    arcMidHex: '#CE927D',
    arcDeepHex: '#8E503B',
    ctaFromHex: '#DEAB98',
    ctaToHex: '#A25F49',
    ctaTextHex: '#FFFFFF',
    badgeBgHex: '#E5B9A8',
    badgeTextHex: '#3B1E14',
  },
  '#E3DAC9': {
    // Honed Roman Travertine
    backdropHex: '#C5B8A3',
    arcLightHex: '#F4EFE6',
    arcMidHex: '#D9CCB7',
    arcDeepHex: '#9E8D74',
    ctaFromHex: '#E8DEC9',
    ctaToHex: '#B09F86',
    ctaTextHex: '#1F1A14',
    badgeBgHex: '#E6DBC7',
    badgeTextHex: '#292219',
  },
  '#2F4736': {
    // Forest Pine Acoustic Column
    backdropHex: '#3B5240',
    arcLightHex: '#D8E5D8',
    arcMidHex: '#89A88D',
    arcDeepHex: '#37503C',
    ctaFromHex: '#9DBB9F',
    ctaToHex: '#517056',
    ctaTextHex: '#FFFFFF',
    badgeBgHex: '#B0CCA8',
    badgeTextHex: '#142217',
  },
  '#3A4D63': {
    // Cobalt Slate OLED
    backdropHex: '#344457',
    arcLightHex: '#DCE5F0',
    arcMidHex: '#8FA6BF',
    arcDeepHex: '#3B5068',
    ctaFromHex: '#9CB3CC',
    ctaToHex: '#4E6782',
    ctaTextHex: '#FFFFFF',
    badgeBgHex: '#B8CBE0',
    badgeTextHex: '#172330',
  },
};

export function resolveSwatchTheme(
  product: ProductItem | undefined,
  colorIndex: number
): ProductSwatchTheme {
  if (!product || product.colors.length === 0) {
    return DEFAULT_PALETTE;
  }
  const safeIndex = colorIndex >= 0 && colorIndex < product.colors.length ? colorIndex : 0;
  const rawHex = product.colors[safeIndex].hex.toUpperCase();
  const curated = CURATED_SWATCH_THEMES[rawHex];

  if (curated) {
    const backdropHex = curated.backdropHex ?? rawHex;
    return {
      ...DEFAULT_PALETTE,
      ...curated,
      backdropHex,
      isDarkBackdrop: getRelativeLuminance(backdropHex) < 0.36,
    };
  }

  // Synthesize harmonious concentric tonal gradient from arbitrary swatch hex
  const lum = getRelativeLuminance(rawHex);
  const backdropHex = lum < 0.08 ? mixHex(rawHex, '#2A2D32', 0.35) : mixHex(rawHex, '#181A1D', 0.14);
  const arcLightHex = mixHex(rawHex, '#FFFFFF', 0.82);
  const arcMidHex = mixHex(rawHex, '#FFFFFF', 0.45);
  const arcDeepHex = mixHex(rawHex, '#141414', 0.12);
  const ctaFromHex = mixHex(rawHex, '#FFFFFF', 0.48);
  const ctaToHex = mixHex(rawHex, '#141414', 0.08);
  const ctaTextHex = getRelativeLuminance(ctaToHex) < 0.34 ? '#FFFFFF' : '#161412';
  const badgeBgHex = mixHex(rawHex, '#FFFFFF', 0.6);
  const badgeTextHex = getRelativeLuminance(badgeBgHex) < 0.34 ? '#FFFFFF' : '#161412';

  return {
    backdropHex,
    arcLightHex,
    arcMidHex,
    arcDeepHex,
    ctaFromHex,
    ctaToHex,
    ctaTextHex,
    badgeBgHex,
    badgeTextHex,
    isDarkBackdrop: getRelativeLuminance(backdropHex) < 0.36,
  };
}

/**
 * Maps continuous scroll progress [0..1] across N stacked cards to which card sits at the front of the pile.
 */
export function resolveActiveCardIndex(scrollProgress: number, totalCards: number): number {
  if (totalCards <= 1) return 0;
  const clamped = clamp(scrollProgress, 0, 1);
  // Each step between cards gets an equal band; once a card crosses 55% of its entrance, it becomes active
  const rawStage = clamped * (totalCards - 1);
  return clamp(Math.round(rawStage), 0, totalCards - 1);
}

/**
 * Computes physical scroll-pile geometry (inspired by img2) for a card at `index` given normalized track `scrollProgress` [0..1].
 * - Card 0 rests at center initially (y = 0) and recedes upward + shrinks slightly as later cards arrive.
 * - Cards 1..N-1 rise smoothly from below (y = 680 -> target) and pile onto the deck with subtle top edge peeks.
 */
export function computeCardPileFrame(
  index: number,
  totalCards: number,
  scrollProgress: number,
  entranceTravelPx: number = 660
): CardPileFrame {
  if (totalCards <= 1) {
    return {
      scale: 1,
      translateY: 0,
      opacity: 1,
      zIndex: 10,
      isVisible: true,
      isActive: true,
      isBuried: false,
    };
  }

  const p = clamp(scrollProgress, 0, 1);
  const segments = totalCards - 1;
  const continuousIndex = p * segments; // e.g. 0.0 to 3.0 for 4 cards
  const activeIdx = resolveActiveCardIndex(p, totalCards);

  if (index === 0) {
    // Card 0 starts seated in front, then smoothly recedes upward as cards 1..N pile over it
    const buryDepth = clamp(continuousIndex, 0, segments);
    const scale = Math.max(0.88, 1 - buryDepth * 0.035);
    const translateY = 14 - buryDepth * 22;
    const opacity = buryDepth > 2.85 ? Math.max(0.75, 1 - (buryDepth - 2.85) * 0.4) : 1;
    return {
      scale,
      translateY,
      opacity,
      zIndex: 10,
      isVisible: true,
      isActive: activeIdx === 0,
      isBuried: continuousIndex > 0.5,
    };
  }

  // Entrance window for card `index`: rises smoothly during segment [index - 1, index]
  const enterProgress = clamp(continuousIndex - (index - 1), 0, 1);
  // Smooth easeOutCubic curve for crisp settling
  const easedEnter = 1 - Math.pow(1 - enterProgress, 3);
  const buryDepth = Math.max(0, continuousIndex - index);

  if (enterProgress <= 0.001) {
    return {
      scale: 0.96,
      translateY: entranceTravelPx,
      opacity: 0,
      zIndex: 10 + index * 10,
      isVisible: false,
      isActive: false,
      isBuried: false,
    };
  }

  const baseY = 14 - buryDepth * 22;
  const translateY = baseY + (1 - easedEnter) * entranceTravelPx;
  const scale = Math.max(0.88, 1 - buryDepth * 0.035);
  const opacity = clamp(easedEnter * 1.4, 0, 1);

  return {
    scale,
    translateY,
    opacity,
    zIndex: 10 + index * 10,
    isVisible: true,
    isActive: activeIdx === index,
    isBuried: buryDepth > 0.5,
  };
}
