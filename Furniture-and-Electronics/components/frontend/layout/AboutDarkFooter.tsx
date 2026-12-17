"use client";

import { ArrowUpRight } from 'lucide-react';
import { FaLinkedinIn, FaTwitter, FaInstagram, FaFacebookF } from 'react-icons/fa';

export default function AboutDarkFooter() {
  return (
    <footer className="w-full bg-[#1A1A1D] text-[#ECE7DF] pt-16 pb-12 px-6 md:px-12 border-t border-[#29292E]">
      <div className="max-w-[1536px] mx-auto grid grid-cols-1 md:grid-cols-12 gap-12 lg:gap-16">
        {/* Brand & Socials Column */}
        <div className="md:col-span-6 lg:col-span-5 space-y-6">
          <div className="flex items-center gap-3">
            <div className="w-11 h-11 rounded-full p-0.5 bg-white shadow-md border border-[#38312B] flex items-center justify-center overflow-hidden shrink-0">
              <img
                src="/assets/aistudio/a5b216f4-e829-46f7-9bf0-3f2c7ff0044a_c003a153.png"
                alt="Laxmi Electronics & Furniture Official Logo"
                className="w-full h-full object-contain"
              />
            </div>
            <div className="flex flex-col items-start leading-none tracking-tight">
              <span className="text-xl sm:text-2xl font-light tracking-[0.2em] text-white uppercase">
                LAXMI
              </span>
              <span className="text-[9px] font-mono tracking-[0.25em] text-[#C9A982] uppercase mt-1">
                Electronics & Furniture
              </span>
            </div>
          </div>

          <p className="text-xs sm:text-sm text-[#A0988E] max-w-sm font-light leading-relaxed">
            Curating timeless architectural woodwork, ergonomic living sanctuaries, and discrete audio engineering since 1984.
          </p>

          {/* Social Icons row matching the screenshot (in, twitter, ig, fb) */}
          <div className="flex items-center gap-4 text-[#A0988E] pt-2">
            <a
              href="https://linkedin.com"
              target="_blank"
              rel="noopener noreferrer"
              aria-label="LinkedIn"
              className="p-2 rounded-full hover:bg-white/10 hover:text-white transition-colors"
            >
              <FaLinkedinIn className="w-4 h-4" />
            </a>
            <a
              href="https://twitter.com"
              target="_blank"
              rel="noopener noreferrer"
              aria-label="Twitter"
              className="p-2 rounded-full hover:bg-white/10 hover:text-white transition-colors"
            >
              <FaTwitter className="w-4 h-4" />
            </a>
            <a
              href="https://instagram.com"
              target="_blank"
              rel="noopener noreferrer"
              aria-label="Instagram"
              className="p-2 rounded-full hover:bg-white/10 hover:text-white transition-colors"
            >
              <FaInstagram className="w-4 h-4" />
            </a>
            <a
              href="https://facebook.com"
              target="_blank"
              rel="noopener noreferrer"
              aria-label="Facebook"
              className="p-2 rounded-full hover:bg-white/10 hover:text-white transition-colors"
            >
              <FaFacebookF className="w-4 h-4" />
            </a>
          </div>
        </div>

        {/* Links Columns with Yellow Heading Labels */}
        <div className="md:col-span-6 lg:col-span-7 grid grid-cols-2 sm:grid-cols-3 gap-8">
          {/* COMPANY column with Yellow header */}
          <div className="space-y-4">
            <h4 className="text-xs font-mono uppercase tracking-[0.2em] text-[#FEE500] font-semibold">
              COMPANY
            </h4>
            <ul className="space-y-2.5 text-xs text-[#B5AEA4] font-light">
              <li>
                <a href="#about" className="hover:text-white transition-colors">
                  Profile
                </a>
              </li>
              <li>
                <a href="#contact" className="hover:text-white transition-colors">
                  Contact
                </a>
              </li>
              <li>
                <a href="/about" className="hover:text-white transition-colors text-white font-normal">
                  About Us
                </a>
              </li>
              <li>
                <a href="#contact" className="hover:text-white transition-colors">
                  Locations
                </a>
              </li>
            </ul>
          </div>

          {/* RETURNS column with Yellow header */}
          <div className="space-y-4">
            <h4 className="text-xs font-mono uppercase tracking-[0.2em] text-[#FEE500] font-semibold">
              RETURNS
            </h4>
            <ul className="space-y-2.5 text-xs text-[#B5AEA4] font-light">
              <li>
                <a href="#contact" className="hover:text-white transition-colors">
                  FAQ's
                </a>
              </li>
              <li>
                <a href="/shop" className="hover:text-white transition-colors">
                  Size Guides
                </a>
              </li>
              <li>
                <a href="#contact" className="hover:text-white transition-colors">
                  Address
                </a>
              </li>
              <li>
                <a href="tel:+919876543210" className="hover:text-white transition-colors">
                  Contact
                </a>
              </li>
            </ul>
          </div>

          {/* CURATED CRAFT column */}
          <div className="space-y-4 col-span-2 sm:col-span-1">
            <h4 className="text-xs font-mono uppercase tracking-[0.2em] text-[#FEE500] font-semibold">
              SHOWROOM
            </h4>
            <div className="space-y-2 text-xs text-[#B5AEA4] font-light leading-relaxed">
              <p>42 Heritage Boulevard, Design District</p>
              <p className="font-mono text-[#8C8276]">Open Daily: 10:00 AM – 8:30 PM</p>
              <div className="pt-2">
                <a
                  href="/shop"
                  className="inline-flex items-center gap-1 text-[11px] text-[#FEE500] hover:underline"
                >
                  <span>Explore Furniture Catalog</span>
                  <ArrowUpRight className="w-3 h-3" />
                </a>
              </div>
            </div>
          </div>
        </div>
      </div>

      {/* Bottom Bar */}
      <div className="max-w-[1536px] mx-auto mt-12 pt-6 border-t border-[#29292E] flex flex-col sm:flex-row items-center justify-between text-[11px] text-[#7A7268] gap-4">
        <p>© {new Date().getFullYear()} Laxmi Furnitures & Electronics. All rights reserved.</p>
        <p className="font-mono">Architectural Joinery • Discreet Acoustics</p>
      </div>
    </footer>
  );
}
