"use client";

import { useState } from 'react';
import { Search, ShoppingBag, User, Phone, Menu, X } from 'lucide-react';

interface AboutNavbarProps {
  onSearchClick?: () => void;
  onCartClick?: () => void;
}

export default function AboutNavbar({
  onSearchClick,
  onCartClick,
}: AboutNavbarProps) {
  const [mobileMenuOpen, setMobileMenuOpen] = useState(false);
  const [cartCount] = useState(2);
  const [searchOpen, setSearchOpen] = useState(false);

  return (
    <header className="sticky top-0 z-40 w-full bg-[#FAF8F5]/90 backdrop-blur-md border-b border-[#ECE7DF] transition-colors">
      <nav className="max-w-[1536px] mx-auto px-6 md:px-12 py-5 flex items-center justify-between">
        {/* Brand Logo [DÉCOR / LAXMI] */}
        <div className="flex items-center gap-3">
          <a
            href="/"
            className="group flex items-center gap-2.5 focus:outline-none"
          >
            <div className="w-10 h-10 rounded-full p-0.5 bg-white shadow-md border border-[#E8E2D8] flex items-center justify-center overflow-hidden transition-transform group-hover:scale-105 shrink-0">
              <img
                src="/assets/aistudio/a5b216f4-e829-46f7-9bf0-3f2c7ff0044a_c003a153.png"
                alt="Laxmi Electronics & Furniture Official Logo"
                className="w-full h-full object-contain"
              />
            </div>
            <div className="flex flex-col items-start leading-none tracking-tight">
              <span className="text-lg sm:text-xl font-light tracking-[0.2em] text-[#1E1E1E] uppercase">
                LAXMI
              </span>
              <span className="text-[8.5px] font-mono tracking-[0.25em] text-[#8C8276] uppercase group-hover:text-[#1E1E1E] transition-colors mt-0.5">
                Electronics & Furniture
              </span>
            </div>
          </a>
        </div>

        {/* Center Nav Links matching the reference screenshot */}
        <div className="hidden md:flex items-center gap-8 text-sm">
          <a
            href="/"
            className="text-[#5E5850] hover:text-[#1E1E1E] transition-colors font-normal"
          >
            Home
          </a>
          <a
            href="/about"
            className="text-[#D89B00] font-medium relative transition-colors"
          >
            About Us
            <span className="absolute -bottom-1 left-0 right-0 h-[2px] bg-[#FEE500] rounded-full" />
          </a>
          <a
            href="/shop"
            className="text-[#5E5850] hover:text-[#1E1E1E] transition-colors font-normal"
          >
            Shop
          </a>
          <a
            href="/#reviews"
            className="text-[#5E5850] hover:text-[#1E1E1E] transition-colors font-normal"
          >
            Reviews
          </a>
          <a
            href="/#contact"
            className="text-[#5E5850] hover:text-[#1E1E1E] transition-colors font-normal"
          >
            Contact
          </a>
        </div>

        {/* Right Utility Icons (Search, Cart, User profile) */}
        <div className="flex items-center gap-4 sm:gap-6">
          <button
            type="button"
            onClick={() => {
              setSearchOpen(!searchOpen);
              onSearchClick?.();
            }}
            aria-label="Search collection"
            className="p-2 text-[#4A453F] hover:text-[#1E1E1E] transition-colors cursor-pointer"
          >
            <Search className="w-4 h-4 sm:w-5 sm:h-5" />
          </button>

          <button
            type="button"
            onClick={onCartClick}
            aria-label="View shopping bag"
            className="relative p-2 text-[#4A453F] hover:text-[#1E1E1E] transition-colors cursor-pointer"
          >
            <ShoppingBag className="w-4 h-4 sm:w-5 sm:h-5" />
            {cartCount > 0 && (
              <span className="absolute top-1 right-1 w-4 h-4 rounded-full bg-[#1E1E1E] text-white text-[9px] font-mono flex items-center justify-center font-bold">
                {cartCount}
              </span>
            )}
          </button>

          <a
            href="/#contact"
            aria-label="Concierge account"
            className="p-2 text-[#4A453F] hover:text-[#1E1E1E] transition-colors hidden sm:block"
          >
            <User className="w-4 h-4 sm:w-5 sm:h-5" />
          </a>

          <a
            href="tel:+919876543210"
            className="hidden lg:inline-flex items-center gap-2 px-4 py-2 rounded-full bg-[#1E1E1E] text-white hover:bg-black text-xs font-medium transition-all shadow-xs"
          >
            <Phone className="w-3.5 h-3.5" />
            <span>Call Showroom</span>
          </a>

          {/* Mobile hamburger */}
          <button
            type="button"
            onClick={() => setMobileMenuOpen(!mobileMenuOpen)}
            className="p-2 md:hidden text-[#1E1E1E]"
            aria-label="Open menu"
          >
            {mobileMenuOpen ? <X className="w-6 h-6" /> : <Menu className="w-6 h-6" />}
          </button>
        </div>
      </nav>

      {/* Search Bar Drawer */}
      {searchOpen && (
        <div className="border-t border-[#ECE7DF] bg-white px-6 py-4 animate-in slide-in-from-top-2 duration-200">
          <div className="max-w-2xl mx-auto flex items-center gap-3">
            <Search className="w-5 h-5 text-[#8C8276]" />
            <input
              type="text"
              placeholder="Search furniture collections, sound consoles, lighting..."
              className="w-full bg-transparent text-sm text-[#1E1E1E] focus:outline-none placeholder-[#A0988E]"
              autoFocus
            />
            <button
              type="button"
              onClick={() => setSearchOpen(false)}
              className="text-xs text-[#8C8276] hover:text-[#1E1E1E]"
            >
              ESC
            </button>
          </div>
        </div>
      )}

      {/* Mobile Drawer */}
      {mobileMenuOpen && (
        <div className="md:hidden border-t border-[#ECE7DF] bg-[#FAF8F5] px-6 py-6 space-y-4">
          <div className="flex flex-col space-y-3 text-base">
            <a
              href="/"
              onClick={() => setMobileMenuOpen(false)}
              className="text-[#5E5850]"
            >
              Home
            </a>
            <a
              href="/about"
              onClick={() => setMobileMenuOpen(false)}
              className="text-[#D89B00] font-medium"
            >
              About Us
            </a>
            <a
              href="/shop"
              onClick={() => setMobileMenuOpen(false)}
              className="text-[#5E5850]"
            >
              Shop
            </a>
            <a
              href="/#reviews"
              onClick={() => setMobileMenuOpen(false)}
              className="text-[#5E5850]"
            >
              Reviews
            </a>
            <a
              href="/#contact"
              onClick={() => setMobileMenuOpen(false)}
              className="text-[#5E5850]"
            >
              Contact
            </a>
          </div>
        </div>
      )}
    </header>
  );
}
