export interface ProductItem {
  id: string;
  category: string;
  collection: 'furniture' | 'electronics';
  title: string;
  displayWord: string;
  displayBadge: string;
  tagline: string;
  specHighlight: string;
  description: string;
  footnote: string;
  price: string;
  rawPrice: number;
  material: string;
  dimensions: string;
  colors: { name: string; hex: string }[];
  image: string;
  features: string[];
}

export interface CategoryInfo {
  id: string;
  collection: 'furniture' | 'electronics';
  name: string;
  tagline: string;
  image: string;
  count: number;
}

export const SHOP_CATEGORIES: CategoryInfo[] = [
  // Furniture Categories
  {
    id: 'living',
    collection: 'furniture',
    name: 'LIVING',
    tagline: 'Living, reimagined.',
    image: '/assets/aistudio/image_4301b3dc.png',
    count: 18,
  },
  {
    id: 'dining',
    collection: 'furniture',
    name: 'DINING',
    tagline: 'Gather around better design.',
    image: '/assets/aistudio/image_4301b3dc.png',
    count: 12,
  },
  {
    id: 'bedroom',
    collection: 'furniture',
    name: 'BEDROOM',
    tagline: 'A quieter way to live.',
    image: '/assets/aistudio/image_4301b3dc.png',
    count: 14,
  },
  {
    id: 'workspace',
    collection: 'furniture',
    name: 'WORKSPACE',
    tagline: 'Workspace, redefined.',
    image: '/assets/aistudio/image_4301b3dc.png',
    count: 9,
  },
  // Electronics Categories
  {
    id: 'audio',
    collection: 'electronics',
    name: 'ACOUSTICS',
    tagline: 'Lossless studio architecture.',
    image: '/assets/aistudio/image_4301b3dc.png',
    count: 8,
  },
  {
    id: 'displays',
    collection: 'electronics',
    name: 'CINEMA OLED',
    tagline: 'Pure black architectural displays.',
    image: '/assets/aistudio/image_4301b3dc.png',
    count: 6,
  },
  {
    id: 'lighting',
    collection: 'electronics',
    name: 'AMBIENT LIGHT',
    tagline: 'Circadian smart illuminance.',
    image: '/assets/aistudio/image_4301b3dc.png',
    count: 11,
  },
  {
    id: 'climate',
    collection: 'electronics',
    name: 'CLIMATE HUBS',
    tagline: 'Whisper-quiet air purification.',
    image: '/assets/aistudio/image_4301b3dc.png',
    count: 5,
  },
];

export const SPOTLIGHT_PRODUCTS: Record<string, ProductItem> = {
  living: {
    id: 'furn-arc-chair',
    category: 'living',
    collection: 'furniture',
    title: 'LAXMI ARC CHAIR',
    displayWord: 'ARC',
    displayBadge: 'LOUNGE',
    tagline: 'Signature Living Series · 01',
    specHighlight: 'SCULPTED ASH JOINERY & TACTILE VELVET SHELL',
    description: 'Hand-curved solid ash frame enveloped in plush, stain-resistant velvet with 360-degree concealed swivel.',
    footnote: '#Hand-finished to order in 14–21 days · 10-year structural warranty',
    price: '$1,290',
    rawPrice: 1290,
    material: 'Forest Velvet & Solid Ash',
    dimensions: '78 × 76 × 72 cm',
    colors: [
      { name: 'Forest Velvet', hex: '#33443B' },
      { name: 'Oatmeal Bouclé', hex: '#DED6CB' },
      { name: 'Warm Terracotta', hex: '#A7664F' },
      { name: 'Charcoal Wool', hex: '#343332' },
      { name: 'Cognac Leather', hex: '#874B2A' },
    ],
    image: '/assets/images/furn_arc_chair_studio_1797358963155.jpg',
    features: ['High-resilience foam core', '360° concealed swivel bearing', 'Hand-stitched French piping'],
  },
  dining: {
    id: 'furn-monolith-table',
    category: 'dining',
    collection: 'furniture',
    title: 'LAXMI MONOLITH DINING TABLE',
    displayWord: 'MONOLITH',
    displayBadge: 'STONE',
    tagline: 'Architectural Dining Series · 02',
    specHighlight: 'HONED ROMAN TRAVERTINE WITH BRUSHED BRASS INLAY',
    description: 'Carved from monolithic stone columns with softly radiused edges and reinforced architectural tension bars.',
    footnote: '#Seats 8–10 guests comfortably · Sealed against staining & heat',
    price: '$3,450',
    rawPrice: 3450,
    material: 'Honed Roman Travertine & Brushed Brass',
    dimensions: '240 × 100 × 75 cm',
    colors: [
      { name: 'Roman Travertine', hex: '#E3DAC9' },
      { name: 'Nero Marquina', hex: '#232323' },
      { name: 'Smoked Oak', hex: '#4A3B32' },
    ],
    image: '/assets/images/furn_monolith_table_studio_1797358965113.jpg',
    features: ['Seats 8-10 guests comfortably', 'Stain-resistant fluoropolymer seal', 'Reinforced steel sub-frame'],
  },
  bedroom: {
    id: 'furn-somnus-bed',
    category: 'bedroom',
    collection: 'furniture',
    title: 'LAXMI SOMNUS PLATFORM BED',
    displayWord: 'SOMNUS',
    displayBadge: 'SUITE',
    tagline: 'Bedroom Sanctuary Series · 03',
    specHighlight: 'CANTILEVERED FRENCH WALNUT WITH WIRELESS CHARGING',
    description: 'Floating architectural bed frame featuring quiet upholstered linen paneling and concealed bedside inductive power.',
    footnote: '#Includes silent slatted orthopedic base · Integrated under-bed glow',
    price: '$2,890',
    rawPrice: 2890,
    material: 'French Walnut & Textured Linen',
    dimensions: '215 × 195 × 92 cm',
    colors: [
      { name: 'Walnut & Slate', hex: '#403831' },
      { name: 'Natural Sand', hex: '#D9CFC1' },
      { name: 'Deep Midnight', hex: '#262930' },
    ],
    image: '/assets/images/furn_somnus_bed_studio_1797358963798.jpg',
    features: ['Floating illusion cantilever base', 'Integrated dimmable ambient glow', 'Solid slatted posture foundation'],
  },
  workspace: {
    id: 'furn-atelier-desk',
    category: 'workspace',
    collection: 'furniture',
    title: 'LAXMI ATELIER EXECUTIVE DESK',
    displayWord: 'ATELIER',
    displayBadge: 'PRO',
    tagline: 'Executive Studio Series · 04',
    specHighlight: 'AMERICAN WALNUT & SADDLE LEATHER WITH CONCEALED 100W PD',
    description: 'Precision-milled executive table uniting Tuscan full-grain desk inlay with magnetic hidden cable channels.',
    footnote: '#Dual integrated USB-C 100W power bays · Soft-close joinery drawers',
    price: '$2,150',
    rawPrice: 2150,
    material: 'American Walnut & Saddle Leather',
    dimensions: '180 × 85 × 74 cm',
    colors: [
      { name: 'Warm Terracotta', hex: '#A7664F' },
      { name: 'American Walnut', hex: '#543D2B' },
      { name: 'Ebonized Ash', hex: '#1F1E1D' },
    ],
    image: '/assets/images/furn_atelier_desk_studio_1797358964825.jpg',
    features: ['Integrated concealed power bay', 'Damped soft-close drawer slides', 'Dual USB-C 100W PD hubs'],
  },
  audio: {
    id: 'elec-sound-column',
    category: 'audio',
    collection: 'electronics',
    title: 'LAXMI RESONANCE ACOUSTIC COLUMN',
    displayWord: 'RESONANCE',
    displayBadge: '350W',
    tagline: 'Acoustics Series · 01',
    specHighlight: 'OMNIDIRECTIONAL BERYLLIUM DRIVERS & BILLET CHASSIS',
    description: 'Architectural 360-degree lossless wireless speaker sculpted from anodized forest aluminum and solid American walnut.',
    footnote: '#24-bit/192kHz lossless Wi-Fi streaming · Room boundary DSP calibration',
    price: '$1,850',
    rawPrice: 1850,
    material: 'Billet Aluminum & American Walnut',
    dimensions: '22 × 22 × 98 cm',
    colors: [
      { name: 'Forest Pine', hex: '#2F4736' },
      { name: 'Space Gray & Walnut', hex: '#4B4D52' },
      { name: 'Brushed Champagne', hex: '#C2B6A2' },
      { name: 'Matte Obsidian', hex: '#1B1C1E' },
    ],
    image: '/assets/images/elec_acoustic_column_studio_1797358965761.jpg',
    features: ['350W RMS Class-D amplification', 'Lossless 24-bit/192kHz Wi-Fi streaming', 'Room boundary acoustic calibration'],
  },
  displays: {
    id: 'elec-gallery-oled',
    category: 'displays',
    collection: 'electronics',
    title: 'LAXMI CANVAS 77" 4K OLED',
    displayWord: 'CANVAS',
    displayBadge: 'OLED',
    tagline: 'Reference Cinema Series · 02',
    specHighlight: 'ANTI-GLARE MUSEUM GLASS ON FORGED TITANIUM EASEL',
    description: 'Ultra-thin 1.8 cm architectural 4K OLED display paired with a wireless zero-connect studio transmitter.',
    footnote: '#Infinite contrast Dolby Vision IQ · Zero-gap wall or floor easel mount',
    price: '$4,200',
    rawPrice: 4200,
    material: 'Forged Titanium Frame & Anti-Glare Glass',
    dimensions: '172 × 98 × 1.8 cm',
    colors: [
      { name: 'Cobalt Slate', hex: '#3A4D63' },
      { name: 'Titanium Bronze', hex: '#63594D' },
      { name: 'Architectural Black', hex: '#171717' },
    ],
    image: '/assets/images/elec_canvas_oled_studio_1797358967333.jpg',
    features: ['1,000,000:1 infinite contrast', 'Anti-reflective museum grade glass', 'Zero-gap magnetic flush mount'],
  },
  lighting: {
    id: 'elec-lumina-halo',
    category: 'lighting',
    collection: 'electronics',
    title: 'LAXMI HALO CIRCADIAN PENDANT',
    displayWord: 'HALO',
    displayBadge: '1800K+',
    tagline: 'Intelligent Illumination · 03',
    specHighlight: 'DUAL INDIRECT UPWARD RADIANCE & CIRCADIAN SYNC',
    description: 'Suspended architectural light ring engineered with glare-free optical silicone and native Matter smart home control.',
    footnote: '#Flicker-free 0.1% micro-dimming · Synchronizes automatically with daylight',
    price: '$890',
    rawPrice: 890,
    material: 'Anodized Champagne Gold & Optical Silicone',
    dimensions: '90 × 90 × 4.5 cm',
    colors: [
      { name: 'Champagne Gold', hex: '#BDA98C' },
      { name: 'Warm Terracotta', hex: '#A7664F' },
      { name: 'Matte Charcoal', hex: '#292827' },
    ],
    image: '/assets/aistudio/image_4301b3dc.png',
    features: ['1800K to 6500K dynamic sunrise sync', 'Matter & Apple HomeKit native', 'Flicker-free micro-dimming to 0.1%'],
  },
  climate: {
    id: 'elec-pure-zenith',
    category: 'climate',
    collection: 'electronics',
    title: 'LAXMI ZENITH ACOUSTIC PURIFIER',
    displayWord: 'ZENITH',
    displayBadge: 'HEPA',
    tagline: 'Architectural Climate Series · 04',
    specHighlight: 'SUB-19DB SILENT HEPA-14 FILTRATION IN KVADRAT WEAVE',
    description: 'Hospital-grade laminar air purification wrapped inside tactile Scandinavian acoustic fabric with real-time VOC laser sensing.',
    footnote: '#Captures 99.97% of 0.1-micron particulates · 550 sq.ft room coverage',
    price: '$780',
    rawPrice: 780,
    material: 'Kvadrat Acoustic Fabric & Brushed Steel',
    dimensions: '35 × 35 × 70 cm',
    colors: [
      { name: 'Forest Velvet', hex: '#33443B' },
      { name: 'Heather Gray', hex: '#9E9E9E' },
      { name: 'Oat Warm Beige', hex: '#C7BCAD' },
    ],
    image: '/assets/aistudio/image_4301b3dc.png',
    features: ['99.97% 0.1-micron filtration', 'Sub-19dB whisper silent sleep mode', 'VOC & air quality OLED readout'],
  },
};

export const CRAFT_PILLARS = [
  {
    title: 'TIMELESS DESIGN',
    subtitle: 'Aesthetic that lasts',
    iconName: 'Compass',
    description: 'Sculptural silhouettes designed to transcend seasonal trends and age with quiet grace.',
  },
  {
    title: 'PREMIUM MATERIALS',
    subtitle: 'Superior quality',
    iconName: 'Gem',
    description: 'Sustainably harvested hardwoods, Tuscan full-grain leather, and hand-selected natural stone.',
  },
  {
    title: 'PRECISION CRAFT',
    subtitle: 'Built with care',
    iconName: 'Sparkles',
    description: 'Artisanal joinery combined with aerospace-tolerance CNC milling and hand-finishing.',
  },
  {
    title: 'DESIGNED FOR LIFE',
    subtitle: 'Comfort in every moment',
    iconName: 'HeartHandshake',
    description: 'Ergonomically engineered for daily comfort, tactile warmth, and lifetime durability.',
  },
];

export const TACTILE_MATERIALS = [
  {
    name: 'NATURAL WOOD',
    origin: 'FSC Certified French Walnut & Ash',
    finish: 'Organic matte oil seal',
    image: 'https://images.unsplash.com/photo-1513836279014-a89f7a76ae86?auto=format&fit=crop&w=600&q=80',
  },
  {
    name: 'SOFT FABRIC',
    origin: 'Tactile Italian Wool Bouclé',
    finish: 'High rub-count stain-resistant weave',
    image: 'https://images.unsplash.com/photo-1528459801416-a9e53bbf4e17?auto=format&fit=crop&w=600&q=80',
  },
  {
    name: 'NATURAL STONE',
    origin: 'Honed Roman Travertine & Marquina',
    finish: 'Honed micro-textured satin finish',
    image: 'https://images.unsplash.com/photo-1598880940371-c756e015fea1?auto=format&fit=crop&w=600&q=80',
  },
  {
    name: 'BRUSHED METAL',
    origin: 'Anodized Architectural Aluminum & Brass',
    finish: 'Hairline directional brushed patina',
    image: 'https://images.unsplash.com/photo-1508873696983-2df5293cb395?auto=format&fit=crop&w=600&q=80',
  },
  {
    name: 'PREMIUM LEATHER',
    origin: 'Tuscan Full-Grain Vegetable Tanned',
    finish: 'Breathable drum-dyed rich patina',
    image: 'https://images.unsplash.com/photo-1558769132-cb1aea458c5e?auto=format&fit=crop&w=600&q=80',
  },
];
