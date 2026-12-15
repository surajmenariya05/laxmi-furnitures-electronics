/**
 * Testimonial datasets featuring diverse architectural reviews, unique designer colorways,
 * and deliberate "messy" offsets and rotations for organic visual collage.
 */

export interface TestimonialItem {
  id: string;
  name: string;
  role: string;
  company: string;
  location: string;
  avatar: string;
  quote: string;
  fullStory?: string;
  rating: number;
  featuredProduct?: string;
  colors: {
    bg: string;
    border: string;
    text: string;
    subtext: string;
    nameColor: string;
    accentDot: string;
    quoteWatermark: string;
  };
  messy: {
    yOffset: string; // e.g. '-translate-y-5', 'translate-y-7'
    rotation: string; // e.g. '-rotate-2', 'rotate-1'
    marginRight: string;
    width: string;
  };
}

export const ROW_1_TESTIMONIALS: TestimonialItem[] = [
  {
    id: 'rev-1',
    name: 'Gabriel Garcia',
    role: 'Managing Partner',
    company: 'Garcia & Vane Capital',
    location: 'Mumbai & Dubai',
    avatar: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&w=300&q=80',
    quote: 'It has been great to furnish our executive suites with Laxmi. The joinery in the conference credenza and integrated acoustic dampers completely changed our boardroom acoustics.',
    fullStory: 'We needed custom solid ash conference suites that could house video conferencing hardware invisibly. Laxmi delivered 6 bespoke pieces with zero exposed cabling and immaculate hand-rubbed finish.',
    rating: 5,
    featuredProduct: 'Executive Ash Boardroom Credenza',
    colors: {
      bg: 'bg-[#FDF7ED]',
      border: 'border-[#EADCC8]',
      text: 'text-[#2D261E]',
      subtext: 'text-[#7D7062]',
      nameColor: 'text-[#046A38]', // Emerald green accent matching screenshot
      accentDot: 'bg-[#046A38]',
      quoteWatermark: 'text-[#E8DAC6]/40',
    },
    messy: {
      yOffset: '-translate-y-4',
      rotation: '-rotate-2',
      marginRight: 'mr-8',
      width: 'w-[330px] sm:w-[370px]',
    },
  },
  {
    id: 'rev-2',
    name: 'Karim Helal',
    role: 'Founder & CEO',
    company: 'Pro-Tenders Living',
    location: 'Bengaluru',
    avatar: 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?auto=format&fit=crop&w=300&q=80',
    quote: "Laxmi's custom sound credenza has been the ultimate superpower for our flagship office. The Marshall integration delivers audiophile clarity without compromising the Scandinavian look.",
    fullStory: 'Everyone who enters our lounge asks where the speakers are. The concealed brass speaker frets built directly into the fluted console are a masterpiece of audio-furniture engineering.',
    rating: 5,
    featuredProduct: 'The Marshall Sound Console',
    colors: {
      bg: 'bg-[#F0F6F2]',
      border: 'border-[#D1E5D8]',
      text: 'text-[#1B2F22]',
      subtext: 'text-[#5C7865]',
      nameColor: 'text-[#1D6F42]',
      accentDot: 'bg-[#1D6F42]',
      quoteWatermark: 'text-[#CFE2D5]/50',
    },
    messy: {
      yOffset: 'translate-y-6',
      rotation: 'rotate-1',
      marginRight: 'mr-10',
      width: 'w-[340px] sm:w-[380px]',
    },
  },
  {
    id: 'rev-3',
    name: 'Humaira Khan',
    role: 'Principal Architect',
    company: 'Walzay Studio',
    location: 'Hyderabad',
    avatar: 'https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?auto=format&fit=crop&w=300&q=80',
    quote: 'Laxmi is the easiest team to collaborate with on high-end bespoke residences. Solid white oak joinery, honed travertine, and flawless structural integrity.',
    fullStory: 'We specified their Travertine Dining Table and Arc Bouclé chairs across three luxury villas. The proportions, tactile weight, and beveling on the stone exceeded Italian imports.',
    rating: 5,
    featuredProduct: 'Honed Roman Travertine Dining Table',
    colors: {
      bg: 'bg-[#FBF1EE]',
      border: 'border-[#EED2CB]',
      text: 'text-[#3E231D]',
      subtext: 'text-[#855D55]',
      nameColor: 'text-[#963725]',
      accentDot: 'bg-[#963725]',
      quoteWatermark: 'text-[#EAD0C8]/50',
    },
    messy: {
      yOffset: '-translate-y-7',
      rotation: '-rotate-1',
      marginRight: 'mr-7',
      width: 'w-[320px] sm:w-[360px]',
    },
  },
  {
    id: 'rev-4',
    name: 'Tara Hession',
    role: 'Design Director',
    company: 'Be Spark Living',
    location: 'New Delhi',
    avatar: 'https://images.unsplash.com/photo-1580489944761-15a19d654956?auto=format&fit=crop&w=300&q=80',
    quote: 'Laxmi has helped elevate our luxury interior pipeline across the NCR. Their attention to organic curves and stain-resistant woven fabrics is unmatched.',
    fullStory: 'The tactile bouclé upholstery withstands real family life while looking effortlessly serene in editorial photo shoots. Truly heirloom pieces.',
    rating: 5,
    featuredProduct: 'Novaire Sculptural Arc Chair',
    colors: {
      bg: 'bg-[#F2F5F8]',
      border: 'border-[#D4E0EB]',
      text: 'text-[#1C2C39]',
      subtext: 'text-[#586F80]',
      nameColor: 'text-[#1A5F8E]',
      accentDot: 'bg-[#1A5F8E]',
      quoteWatermark: 'text-[#D0DFEB]/50',
    },
    messy: {
      yOffset: 'translate-y-3',
      rotation: 'rotate-2',
      marginRight: 'mr-9',
      width: 'w-[340px] sm:w-[390px]',
    },
  },
  {
    id: 'rev-5',
    name: 'Yana Moldovan',
    role: 'Creative Lead',
    company: 'Cerina Interiors',
    location: 'Goa',
    avatar: 'https://images.unsplash.com/photo-1544005313-94ddf0286df2?auto=format&fit=crop&w=300&q=80',
    quote: "Laxmi's blend of artisanal woodwork and smart ambient lighting is a game-changer. The warm LED channels cut seamlessly under solid walnut shelves create instant magic.",
    fullStory: 'Our client in North Goa wanted a beach pavilion that felt grounded yet technologically modern. The humidity-sealed teak collection with integrated ambient lighting was sensational.',
    rating: 5,
    featuredProduct: 'Illuminated Walnut Floating Shelves',
    colors: {
      bg: 'bg-[#F6EEF5]',
      border: 'border-[#E8D2E4]',
      text: 'text-[#361E33]',
      subtext: 'text-[#7D5B78]',
      nameColor: 'text-[#7A266F]',
      accentDot: 'bg-[#7A266F]',
      quoteWatermark: 'text-[#E4CEE0]/50',
    },
    messy: {
      yOffset: '-translate-y-5',
      rotation: '-rotate-2',
      marginRight: 'mr-8',
      width: 'w-[330px] sm:w-[370px]',
    },
  },
  {
    id: 'rev-6',
    name: 'Ahmed Kamal',
    role: 'Ecosystem Lead',
    company: 'SWVL Estates',
    location: 'Gurugram',
    avatar: 'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?auto=format&fit=crop&w=300&q=80',
    quote: 'Laxmi is the smartest way to furnish high-density smart homes. Built-in Qi fast wireless charging within the bedside nightstands has eliminated unsightly cords entirely.',
    fullStory: 'We outfitted 48 penthouse bedrooms. Residents love placing their phone right on the wood surface to charge. No adapters, no mess.',
    rating: 5,
    featuredProduct: 'Somnus Wireless-Charging Nightstands',
    colors: {
      bg: 'bg-[#FEFCE8]',
      border: 'border-[#F8F1B3]',
      text: 'text-[#3A3311]',
      subtext: 'text-[#7F743E]',
      nameColor: 'text-[#8A6D05]',
      accentDot: 'bg-[#8A6D05]',
      quoteWatermark: 'text-[#F3ECAD]/50',
    },
    messy: {
      yOffset: 'translate-y-8',
      rotation: 'rotate-1',
      marginRight: 'mr-10',
      width: 'w-[340px] sm:w-[380px]',
    },
  },
];

export const ROW_2_TESTIMONIALS: TestimonialItem[] = [
  {
    id: 'rev-7',
    name: 'Ajinkya Tanpure',
    role: 'Principal Partner',
    company: 'CrossVal Ventures',
    location: 'Pune',
    avatar: 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&w=300&q=80',
    quote: 'Laxmi has commoditized luxury quality that was previously left to luck and expensive European import logistics. 100% solid timber with 10-year warranty is unmatched.',
    fullStory: 'After inspecting their 35,000 sq.ft showroom in person, we immediately placed orders for our entire multi-story residence. The joinery and kiln-dried stability have endured two monsoons perfectly.',
    rating: 5,
    featuredProduct: 'Curved Bouclé Cloud Sectional',
    colors: {
      bg: 'bg-[#F3F1FA]',
      border: 'border-[#D9D3F0]',
      text: 'text-[#231E38]',
      subtext: 'text-[#625B82]',
      nameColor: 'text-[#472D8E]',
      accentDot: 'bg-[#472D8E]',
      quoteWatermark: 'text-[#D7D0EE]/50',
    },
    messy: {
      yOffset: 'translate-y-5',
      rotation: 'rotate-2',
      marginRight: 'mr-8',
      width: 'w-[340px] sm:w-[380px]',
    },
  },
  {
    id: 'rev-8',
    name: 'Prakash Senghani',
    role: 'Senior Partner',
    company: 'Empede Capital',
    location: 'Jaipur',
    avatar: 'https://images.unsplash.com/photo-1519085360753-af0119f7cbe7?auto=format&fit=crop&w=300&q=80',
    quote: 'Laxmi has introduced me to high quality and relevant electronic-integrated pieces in the region. The concealed subwoofers inside the media console blew our audio engineers away.',
    fullStory: 'We benchmarked the acoustic response against freestanding high-end speakers. The custom baffle chambers in the Laxmi console achieved pure resonant bass with zero cabinet rattling.',
    rating: 5,
    featuredProduct: 'Acoustic Studio Media Credenza',
    colors: {
      bg: 'bg-[#FAF4ED]',
      border: 'border-[#E7D6C1]',
      text: 'text-[#2F2417]',
      subtext: 'text-[#7D6B56]',
      nameColor: 'text-[#87551D]',
      accentDot: 'bg-[#87551D]',
      quoteWatermark: 'text-[#E4D1BA]/50',
    },
    messy: {
      yOffset: '-translate-y-6',
      rotation: '-rotate-2',
      marginRight: 'mr-10',
      width: 'w-[330px] sm:w-[370px]',
    },
  },
  {
    id: 'rev-9',
    name: 'Salman Attieh',
    role: 'Real Estate Developer',
    company: 'Attieh Luxury Properties',
    location: 'Chandigarh',
    avatar: 'https://images.unsplash.com/photo-1522075469751-3a6694fb2f61?auto=format&fit=crop&w=300&q=80',
    quote: 'The craftsmanship matches made on Laxmi have been the most relevant and resulted in interesting conversations with every private home tour we conduct!',
    fullStory: 'When staging our multi-crore model homes, Laxmi furniture creates instant warmth and perceived architectural value. Buyers frequently ask to purchase the home fully furnished.',
    rating: 5,
    featuredProduct: 'Solid French Walnut Dining Set',
    colors: {
      bg: 'bg-[#EBF5F3]',
      border: 'border-[#CBE5E0]',
      text: 'text-[#132E28]',
      subtext: 'text-[#4F736B]',
      nameColor: 'text-[#126453]',
      accentDot: 'bg-[#126453]',
      quoteWatermark: 'text-[#C6E2DC]/50',
    },
    messy: {
      yOffset: 'translate-y-4',
      rotation: 'rotate-1',
      marginRight: 'mr-7',
      width: 'w-[350px] sm:w-[390px]',
    },
  },
  {
    id: 'rev-10',
    name: 'Dr. Meera Nambiar',
    role: 'Homeowner & Surgeon',
    company: 'Nambiar Estate',
    location: 'Bengaluru',
    avatar: 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&w=300&q=80',
    quote: 'What sets Laxmi apart is the seamless pairing of luxury furniture with discrete electronics. The acoustic column sounds magnificent while blending with our walnut cabinetry.',
    fullStory: 'Our living room looks like a tranquil art gallery rather than an electronics showroom. The white-glove installation crew calibrated everything to perfection.',
    rating: 5,
    featuredProduct: 'Walnut Acoustic Column & Hi-Fi Credenza',
    colors: {
      bg: 'bg-[#FBF1EE]',
      border: 'border-[#ECCBC4]',
      text: 'text-[#3E211A]',
      subtext: 'text-[#885A50]',
      nameColor: 'text-[#963725]',
      accentDot: 'bg-[#963725]',
      quoteWatermark: 'text-[#E9C8C0]/50',
    },
    messy: {
      yOffset: '-translate-y-8',
      rotation: '-rotate-1',
      marginRight: 'mr-9',
      width: 'w-[330px] sm:w-[370px]',
    },
  },
  {
    id: 'rev-11',
    name: 'Aarav Singhania',
    role: 'Principal Architect',
    company: 'Studio Forma',
    location: 'Mumbai Penthouse',
    avatar: 'https://images.unsplash.com/photo-1492562080023-ab3db95bfbce?auto=format&fit=crop&w=300&q=80',
    quote: 'The Laxmi Arc Chair and Travertine dining table transformed our penthouse project in Mumbai. The tactile bouclé and precision stone finishing exceeded European import standards.',
    fullStory: 'The seamless dialogue between the heavy stone monolith and the curved soft bouclé seating anchored the entire living pavilion with unmatched grace.',
    rating: 5,
    featuredProduct: 'Roman Travertine Table & Arc Bouclé',
    colors: {
      bg: 'bg-[#F2F8F4]',
      border: 'border-[#D4E8DC]',
      text: 'text-[#1D3224]',
      subtext: 'text-[#587863]',
      nameColor: 'text-[#1B6639]',
      accentDot: 'bg-[#1B6639]',
      quoteWatermark: 'text-[#CEE5D7]/50',
    },
    messy: {
      yOffset: 'translate-y-7',
      rotation: 'rotate-2',
      marginRight: 'mr-8',
      width: 'w-[340px] sm:w-[380px]',
    },
  },
  {
    id: 'rev-12',
    name: 'Vikram & Radhika Sethi',
    role: 'Estate Owners',
    company: 'Sethi Heritage Residence',
    location: 'New Delhi',
    avatar: 'https://images.unsplash.com/photo-1544005313-94ddf0286df2?auto=format&fit=crop&w=300&q=80',
    quote: 'White-glove delivery arrived on time, assembly was flawless, and the 10-year warranty gives complete peace of mind. We furnished all four bedrooms with their Somnus collection.',
    fullStory: 'From custom fabric selection in their showroom to in-home staging, the concierge experience was exceptional. Truly the gold standard for bespoke interior luxury in India.',
    rating: 5,
    featuredProduct: 'Somnus King Bedframe & Dressing Suite',
    colors: {
      bg: 'bg-[#FAF3E8]',
      border: 'border-[#EADCC8]',
      text: 'text-[#2D261E]',
      subtext: 'text-[#7D7062]',
      nameColor: 'text-[#87551D]',
      accentDot: 'bg-[#87551D]',
      quoteWatermark: 'text-[#E8DAC6]/40',
    },
    messy: {
      yOffset: '-translate-y-4',
      rotation: '-rotate-2',
      marginRight: 'mr-10',
      width: 'w-[350px] sm:w-[390px]',
    },
  },
];
