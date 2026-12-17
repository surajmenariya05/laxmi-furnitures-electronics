"use client";

import { Sparkles, Phone, Mail, MapPin, Clock, ArrowUpRight } from 'lucide-react';

export default function Footer() {
  const scrollToTop = () => {
    window.scrollTo({ top: 0, behavior: 'smooth' });
  };

  return (
    <footer className="w-full bg-[#0D0B0A] text-[#E8E2D9] border-t border-[#241F1C] pt-16 pb-12 px-6 md:px-12 relative overflow-hidden">
      {/* Ambient warm glow */}
      <div className="absolute top-0 right-1/4 w-96 h-96 bg-[#8C5D3D]/5 rounded-full blur-3xl pointer-events-none" />

      <div className="max-w-[1536px] mx-auto space-y-12 relative z-10">
        {/* Main 4-Column Footer Grid */}
        <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-5 gap-8 lg:gap-12">
          {/* Brand Column */}
          <div className="lg:col-span-2 space-y-4">
            <div className="flex items-center gap-3">
              <div className="w-11 h-11 rounded-full p-0.5 bg-white shadow-md border border-[#38312B] flex items-center justify-center overflow-hidden shrink-0">
                <img
                  src="/assets/aistudio/a5b216f4-e829-46f7-9bf0-3f2c7ff0044a_c003a153.png"
                  alt="Laxmi Electronics & Furniture Official Logo"
                  className="w-full h-full object-contain"
                />
              </div>
              <div className="flex flex-col">
                <span className="font-serif tracking-tight text-xl font-medium text-white leading-none">
                  LAXMI
                </span>
                <span className="text-[9px] uppercase tracking-[0.2em] text-[#C9A982] font-mono mt-0.5">
                  Electronics & Furniture
                </span>
              </div>
            </div>

            <p className="text-xs md:text-sm text-[#9E9387] leading-relaxed max-w-sm font-light">
              Designing spaces of enduring comfort and acoustic refinement. Premium hand-crafted architectural furniture paired with state-of-the-art living electronics.
            </p>

            <div className="pt-2 flex items-center gap-3">
              <a
                href="tel:+919876543210"
                className="inline-flex items-center gap-2 px-4 py-2 rounded-full bg-[#1C1816] border border-[#332B25] hover:border-[#C9A982] text-xs font-mono text-[#D8CFBE] transition-colors"
              >
                <Phone className="w-3.5 h-3.5 text-[#C9A982]" />
                <span>+91 98765 43210</span>
              </a>
              <button
                type="button"
                onClick={scrollToTop}
                className="inline-flex items-center gap-1.5 px-4 py-2 rounded-full bg-[#1C1816] border border-[#332B25] hover:border-[#C9A982] text-xs font-mono text-[#D8CFBE] transition-colors cursor-pointer"
              >
                <span>Back to Top</span>
                <ArrowUpRight className="w-3.5 h-3.5" />
              </button>
            </div>
          </div>

          {/* Column 2: Furniture Collections */}
          <div className="space-y-3">
            <h4 className="text-xs font-mono uppercase tracking-[0.2em] text-[#C9A982]">
              Furniture
            </h4>
            <ul className="space-y-2 text-xs text-[#9E9387]">
              <li>
                <a href="#shop-section" className="hover:text-white transition-colors">
                  Living Architecture
                </a>
              </li>
              <li>
                <a href="#shop-section" className="hover:text-white transition-colors">
                  Dining & Stone Tables
                </a>
              </li>
              <li>
                <a href="#shop-section" className="hover:text-white transition-colors">
                  Bedroom Sanctuaries
                </a>
              </li>
              <li>
                <a href="#shop-section" className="hover:text-white transition-colors">
                  Workspace & Studios
                </a>
              </li>
              <li>
                <a href="/shop/arc-carousel" className="hover:text-white transition-colors">
                  The Arc Index Gallery
                </a>
              </li>
            </ul>
          </div>

          {/* Column 3: Electronics Collections */}
          <div className="space-y-3">
            <h4 className="text-xs font-mono uppercase tracking-[0.2em] text-[#C9A982]">
              Electronics
            </h4>
            <ul className="space-y-2 text-xs text-[#9E9387]">
              <li>
                <a href="#shop-section" className="hover:text-white transition-colors">
                  Lossless Studio Audio
                </a>
              </li>
              <li>
                <a href="#shop-section" className="hover:text-white transition-colors">
                  4K & 8K Cinema OLED
                </a>
              </li>
              <li>
                <a href="#shop-section" className="hover:text-white transition-colors">
                  Circadian Smart Lighting
                </a>
              </li>
              <li>
                <a href="#shop-section" className="hover:text-white transition-colors">
                  Whisper Air Purifiers
                </a>
              </li>
              <li>
                <a href="#shop-section" className="hover:text-white transition-colors">
                  Smart Home Automation
                </a>
              </li>
            </ul>
          </div>

          {/* Column 4: Showroom & Hours */}
          <div className="space-y-3">
            <h4 className="text-xs font-mono uppercase tracking-[0.2em] text-[#C9A982]">
              Flagship Experience
            </h4>
            <div className="space-y-2 text-xs text-[#9E9387]">
              <div className="flex items-start gap-2">
                <MapPin className="w-3.5 h-3.5 text-[#C9A982] shrink-0 mt-0.5" />
                <span>Laxmi Grand Pavilion, Main Avenue, High-Street Design District</span>
              </div>
              <div className="flex items-center gap-2">
                <Clock className="w-3.5 h-3.5 text-[#C9A982] shrink-0" />
                <span>Mon – Sun: 10:00 AM – 9:00 PM</span>
              </div>
              <div className="flex items-center gap-2">
                <Mail className="w-3.5 h-3.5 text-[#C9A982] shrink-0" />
                <span>concierge@laxmifurnitures.com</span>
              </div>
            </div>
          </div>
        </div>

        {/* Bottom Bar: Copyright & Accreditations */}
        <div className="border-t border-[#1F1B18] pt-8 flex flex-col sm:flex-row items-center justify-between text-[11px] text-[#786E64] gap-4">
          <div>
            © {new Date().getFullYear()} Laxmi Furnitures and Electronics. All architectural rights reserved.
          </div>
          <div className="flex items-center gap-6">
            <a href="#privacy" className="hover:text-[#C9A982] transition-colors">
              Privacy Policy
            </a>
            <a href="#warranty" className="hover:text-[#C9A982] transition-colors">
              10-Year Warranty Terms
            </a>
            <a href="#white-glove" className="hover:text-[#C9A982] transition-colors">
              White-Glove Delivery
            </a>
          </div>
        </div>
      </div>
    </footer>
  );
}
