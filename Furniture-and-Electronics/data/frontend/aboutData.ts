/**
 * Data structures for the About Us page inspired by the reference design.
 * Features brand narrative, interactive Marshall sound credenza hotspot,
 * sticky scroll showcase cards, and background ambience configurations.
 */

export interface HotspotItem {
  id: string;
  xPercent: number;
  yPercent: number;
  title: string;
  category: string;
  rating: number;
  reviewsCount: number;
  thumbnail: string;
  price: string;
  description: string;
  specs: string[];
}

export interface StickyFeatureCard {
  id: string;
  badge?: string;
  title: string;
  description: string;
  buttonText: string;
  buttonLink: string;
  imagePosition: 'left' | 'right';
  cornerCurve: 'top-left' | 'top-right';
  imageUrl: string;
  imageAlt: string;
  details: {
    materials: string;
    dimensions: string;
    finish: string;
  };
}

export interface BackgroundConfig {
  id: string;
  name: string;
  label: string;
  bgColor: string;
  cardBg: string;
  textColor: string;
  accentColor: string;
}

export const MARSHALL_HOTSPOT: HotspotItem = {
  id: 'marshall-credenza',
  xPercent: 74,
  yPercent: 32,
  title: 'The Marshall Sound Console',
  category: 'Acoustic Storage',
  rating: 5,
  reviewsCount: 142,
  thumbnail: 'https://images.unsplash.com/photo-1594026112284-02bb6f3352fe?auto=format&fit=crop&w=400&q=80',
  price: '$1,850',
  description: 'Hand-milled solid white ash console engineered with discrete acoustic resonance chambers and an integrated 80W Marshall Bluetooth amplifier.',
  specs: [
    'Hand-finished North American Ash',
    'Concealed cable and ventilation ducts',
    '80W stereo acoustic chamber integration',
    'Solid brass knurled controls',
  ],
};

export const ABOUT_OVERVIEW_DATA = {
  title: 'Overview',
  lead: 'At Laxmi Furnitures & Electronics, design is an intimate dialogue between timeless architectural craft and modern electronic living.',
  paragraph: 'Founded with a singular commitment to pure materials and enduring silhouettes, we curate living spaces where artisanal furniture and discrete home technology coexist in effortless balance. Every collection is shaped by master joiners and acoustic engineers who believe that true luxury is tactile, quiet, and built to survive the test of time.',
  stats: [
    { label: 'Craft Heritage', value: 'Since 1984', detail: '40+ years of fine joinery' },
    { label: 'Showroom Presence', value: '35,000 sq.ft.', detail: 'Curated experiential galleries' },
    { label: 'Homes Transformed', value: '12,500+', detail: 'Across residential & commercial' },
    { label: 'Customer Satisfaction', value: '4.9 / 5.0', detail: 'Based on 2,800+ reviews' },
  ],
};

export const STICKY_FEATURE_CARDS: StickyFeatureCard[] = [
  {
    id: 'considered-details',
    badge: 'Artisanal Integrity',
    title: 'Carefully Considered Details & Perfections',
    description: 'Every contour, dovetail joint, and veneer grain is hand-selected and calibrated by master craftsmen. We marry heritage joinery with concealed internal wire raceways for smart audio and ambient home automation.',
    buttonText: 'Learn More',
    buttonLink: '#details',
    imagePosition: 'right',
    cornerCurve: 'top-left',
    imageUrl: 'https://images.unsplash.com/photo-1513519245088-0e12902e5a38?auto=format&fit=crop&w=1200&q=80',
    imageAlt: 'Gallery wall with art frames, dried botanicals, and minimalist white credenza',
    details: {
      materials: 'Natural White Oak, Honed Travertine & Brushed Brass',
      dimensions: 'W 210cm × D 48cm × H 64cm',
      finish: 'Matte Organic Linseed Oil',
    },
  },
  {
    id: 'beauty-perfection',
    badge: 'Living Sanctuary',
    title: 'Crafted in Combination of beauty & Perfection',
    description: 'Where ergonomic relaxation embraces discrete electronic engineering. Deep seating wrapped in premium washed linen, accented with solid walnut low coffee tables and silent inductive charging surfaces.',
    buttonText: 'Shop now',
    buttonLink: '/shop',
    imagePosition: 'left',
    cornerCurve: 'top-right',
    imageUrl: 'https://images.unsplash.com/photo-1555041469-a586c61ea9bc?auto=format&fit=crop&w=1200&q=80',
    imageAlt: 'Modern green upholstered sofa with solid wood coffee table and indoor botanicals',
    details: {
      materials: 'Belgian Linen, High-Resilience Foam & Kiln-Dried Ash',
      dimensions: 'W 260cm × D 105cm × H 78cm',
      finish: 'Stain-Resistant Eco Nano-Weave',
    },
  },
];

export const BACKGROUND_CONFIGS: BackgroundConfig[] = [
  {
    id: 'alabaster',
    name: 'Daylight Alabaster',
    label: 'Alabaster',
    bgColor: 'bg-[#FAF8F5]',
    cardBg: 'bg-white',
    textColor: 'text-[#1E1E1E]',
    accentColor: '#FEE500',
  },
  {
    id: 'warm-sand',
    name: 'Warm Sand Taupe',
    label: 'Warm Sand',
    bgColor: 'bg-[#F2ECE4]',
    cardBg: 'bg-[#FCFAF8]',
    textColor: 'text-[#1A1817]',
    accentColor: '#FEE500',
  },
  {
    id: 'nordic-stone',
    name: 'Nordic Mineral Stone',
    label: 'Nordic Stone',
    bgColor: 'bg-[#EAE8E3]',
    cardBg: 'bg-[#F5F4F0]',
    textColor: 'text-[#161514]',
    accentColor: '#FEE500',
  },
];
