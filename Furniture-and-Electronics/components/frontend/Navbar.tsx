"use client";

import { useState, useEffect, useRef } from 'react';
import { motion, AnimatePresence } from 'framer-motion';
import {
  ChevronDown,
  Phone,
  Armchair,
  Tv,
  Menu,
  X,
  Sparkles,
} from 'lucide-react';
import { NAV_ITEMS, NavItem } from '@/lib/frontend/navigation';

export interface NavbarProps {
  onCallNow?: () => void;
  onBookDemo?: () => void;
  onNavigate?: (item: NavItem) => void;
}

type NavbarTheme = 'hero' | 'light' | 'dark';

export default function Navbar({
  onCallNow,
  onBookDemo,
  onNavigate,
}: NavbarProps) {
  const [activeSection, setActiveSection] = useState<string>('Home');
  const [activeTheme, setActiveTheme] = useState<NavbarTheme>('hero');
  const [activeDropdown, setActiveDropdown] = useState<string | null>(null);
  const [mobileMenuOpen, setMobileMenuOpen] = useState(false);
  const [hiddenForShowcase, setHiddenForShowcase] = useState(false);

  useEffect(() => {
    const handlePinChange = (e: Event) => {
      const detail = (e as CustomEvent<{ pinned?: boolean }>).detail;
      setHiddenForShowcase(Boolean(detail?.pinned));
    };
    window.addEventListener('shop-pin-change', handlePinChange);
    return () => window.removeEventListener('shop-pin-change', handlePinChange);
  }, []);

  // Manual scroll lock ref: prevents sequential pill hopping when clicking directly on a section
  const isManualScrollLock = useRef(false);
  const lockTimer = useRef<NodeJS.Timeout | null>(null);

  // Monitor scroll position (RAF-throttled) to adapt background theme and active section
  useEffect(() => {
    let rafId = 0;
    const sections: { id: string; label: string; theme: NavbarTheme }[] = [
      { id: 'contact', label: 'Contact', theme: 'dark' },
      { id: 'reviews', label: 'Reviews', theme: 'light' },
      { id: 'shop-section', label: 'Products', theme: 'dark' },
      { id: 'about', label: 'About', theme: 'light' },
      { id: 'home', label: 'Home', theme: 'hero' },
    ];

    const evaluate = () => {
      rafId = 0;
      if (isManualScrollLock.current) return;

      const scrollY = window.scrollY;
      if (scrollY < 80) {
        setActiveSection((prev) => (prev === 'Home' ? prev : 'Home'));
        setActiveTheme((prev) => (prev === 'hero' ? prev : 'hero'));
        return;
      }

      for (const sec of sections) {
        const el = document.getElementById(sec.id);
        if (el) {
          const rect = el.getBoundingClientRect();
          if (rect.top <= 160 && rect.bottom >= 100) {
            setActiveSection((prev) => (prev === sec.label ? prev : sec.label));
            setActiveTheme((prev) => (prev === sec.theme ? prev : sec.theme));
            break;
          }
        }
      }
    };

    const handleScroll = () => {
      if (!rafId) {
        rafId = window.requestAnimationFrame(evaluate);
      }
    };

    window.addEventListener('scroll', handleScroll, { passive: true });
    evaluate();
    return () => {
      window.removeEventListener('scroll', handleScroll);
      if (rafId) window.cancelAnimationFrame(rafId);
    };
  }, []);

  // When clicking directly on a section, lock scroll listener so pill directly targets destination
  const handleItemClick = (item: NavItem, subHref?: string) => {
    isManualScrollLock.current = true;
    setActiveSection(item.label);

    // Determine target theme directly for instant 3D twist transition
    const targetTheme: NavbarTheme =
      item.label === 'Home'
        ? 'hero'
        : item.label === 'About'
        ? 'light'
        : item.label === 'Products'
        ? 'dark'
        : item.label === 'Reviews'
        ? 'light'
        : 'dark';

    setActiveTheme(targetTheme);

    // Release scroll lock after smooth scroll animation settles
    if (lockTimer.current) clearTimeout(lockTimer.current);
    lockTimer.current = setTimeout(() => {
      isManualScrollLock.current = false;
    }, 950);

    const targetHref = subHref || item.href;
    setMobileMenuOpen(false);
    setActiveDropdown(null);

    if (targetHref.startsWith('#')) {
      const targetId = targetHref.slice(1);
      const el = document.getElementById(targetId);
      if (el) {
        el.scrollIntoView({ behavior: 'smooth' });
      } else {
        window.location.href = `/${targetHref}`;
      }
    } else {
      window.location.href = targetHref;
    }

    onNavigate?.(item);
  };

  // Directs directly to the original contact section; never opens any modal
  const handleCallClick = () => {
    if (onCallNow) {
      onCallNow();
      return;
    }
    const contactEl = document.getElementById('contact');
    if (contactEl) {
      contactEl.scrollIntoView({ behavior: 'smooth' });
    } else {
      window.location.href = '/#contact';
    }
  };

  // Theme-specific styling definitions with distinct background finishes
  const themeStyles = {
    hero: {
      bgClasses:
        'bg-white/45 backdrop-blur-xl border border-white/40 shadow-[0_8px_32px_rgba(31,38,135,0.07)]',
      textColor: 'text-slate-700 hover:text-slate-900',
      activeTextColor: 'text-slate-900 font-semibold',
      logoTitle: 'text-slate-900',
      logoSub: 'text-slate-600',
      pillGradient:
        'bg-gradient-to-r from-slate-900/10 via-slate-800/15 to-slate-900/10 border border-slate-900/20 shadow-xs',
      callBtn:
        'bg-[rgba(30,50,90,0.85)] hover:bg-[rgba(30,50,90,1)] text-white shadow-md shadow-[rgba(30,50,90,0.25)]',
      flipAxis: 1,
    },
    light: {
      bgClasses:
        'bg-[#FAF8F5]/92 backdrop-blur-2xl border border-[#E8E2D6] shadow-[0_12px_40px_rgba(0,0,0,0.06)]',
      textColor: 'text-[#5A534A] hover:text-[#1E1E1E]',
      activeTextColor: 'text-[#1E1E1E] font-semibold',
      logoTitle: 'text-[#1E1E1E]',
      logoSub: 'text-[#8C8276]',
      pillGradient:
        'bg-gradient-to-r from-amber-400/25 via-yellow-400/35 to-amber-500/25 border border-amber-400/50 text-[#1E1E1E] shadow-xs',
      callBtn: 'bg-[#1E1E1E] hover:bg-black text-white shadow-md',
      flipAxis: -1,
    },
    dark: {
      bgClasses:
        'bg-[#141210]/95 backdrop-blur-2xl border border-[#30261E] shadow-[0_16px_50px_rgba(0,0,0,0.4)]',
      textColor: 'text-[#B8AEA2] hover:text-white',
      activeTextColor: 'text-white font-semibold',
      logoTitle: 'text-white',
      logoSub: 'text-[#C9A982]',
      pillGradient:
        'bg-gradient-to-r from-[#C9A982]/30 via-[#E3DAC9]/20 to-[#C9A982]/35 border border-[#C9A982]/40 text-white shadow-xs',
      callBtn: 'bg-[#E3DAC9] hover:bg-white text-[#12100E] shadow-md',
      flipAxis: 1,
    },
  }[activeTheme];

  return (
    <header
      className={`fixed top-0 left-0 right-0 z-50 px-3 sm:px-6 md:px-8 py-3 pointer-events-none transition-all duration-300 ease-out ${
        hiddenForShowcase ? '-translate-y-full opacity-0' : 'translate-y-0 opacity-100'
      }`}
    >
      <div
        className={`max-w-[1536px] mx-auto w-full relative ${
          hiddenForShowcase ? 'pointer-events-none' : 'pointer-events-auto'
        }`}
      >
        {/* =========================================================================
            3D FLIPPING / TWISTING BACKGROUND SHELL (Isolated z-0 perspective plane)
           ========================================================================= */}
        <div className="absolute inset-0 z-0 [perspective:1200px] pointer-events-none">
          <AnimatePresence mode="wait" initial={false}>
            <motion.div
              key={activeTheme}
              initial={{
                rotateX: themeStyles.flipAxis * -65,
                opacity: 0,
                scale: 0.98,
              }}
              animate={{
                rotateX: 0,
                opacity: 1,
                scale: 1,
              }}
              exit={{
                rotateX: themeStyles.flipAxis * 65,
                opacity: 0,
                scale: 0.98,
              }}
              transition={{
                duration: 0.32,
                ease: [0.22, 1, 0.36, 1],
              }}
              style={{
                backfaceVisibility: 'hidden',
              }}
              className={`w-full h-full rounded-2xl md:rounded-full ${themeStyles.bgClasses} pointer-events-none overflow-hidden relative`}
            >
              {/* Prismatic Sheen Highlight sweeping during the 3D twist */}
              <motion.div
                initial={{ x: '-100%', opacity: 0 }}
                animate={{ x: '220%', opacity: [0, 0.65, 0] }}
                transition={{ duration: 0.65, ease: 'easeOut' }}
                className="absolute inset-0 bg-gradient-to-r from-transparent via-white/30 dark:via-white/10 to-transparent pointer-events-none transform -skew-x-12"
              />
            </motion.div>
          </AnimatePresence>
        </div>

        {/* =========================================================================
            NAVBAR CONTENT (Logo, Links with Direct Gradient Pill, [Call Now])
           ========================================================================= */}
        <nav className="relative z-20 flex items-center justify-between py-2.5 px-4 md:px-7 w-full">
          {/* [Logo] */}
          <div className="flex items-center gap-3">
            <a
              href="/"
              className="flex items-center gap-2.5 text-left group cursor-pointer focus:outline-none"
              aria-label="Laxmi Electronics & Furniture Home"
            >
              <div className="w-9 h-9 md:w-10 md:h-10 rounded-full p-0.5 bg-white shadow-md border border-slate-200/80 flex items-center justify-center overflow-hidden transition-transform group-hover:scale-105 shrink-0">
                <img
                  src="/assets/aistudio/a5b216f4-e829-46f7-9bf0-3f2c7ff0044a_c003a153.png"
                  alt="Laxmi Electronics & Furniture Official Logo"
                  className="w-full h-full object-contain"
                />
              </div>
              <div className="flex flex-col">
                <span
                  className={`font-serif tracking-tight text-base md:text-lg font-medium transition-colors leading-none ${themeStyles.logoTitle}`}
                >
                  LAXMI
                </span>
                <span
                  className={`text-[8.5px] uppercase tracking-[0.2em] font-mono mt-0.5 leading-none transition-colors ${themeStyles.logoSub}`}
                >
                  Electronics & Furniture
                </span>
              </div>
            </a>
          </div>

          {/* Center Menu with DIRECT-JUMPING Gradient Pill */}
          <ul className="hidden md:flex items-center gap-1 lg:gap-1.5 text-sm relative">
            {NAV_ITEMS.map((item) => {
              const hasDrop = item.hasDropdown;
              const isSelected = activeSection === item.label;

              return (
                <li
                  key={item.label}
                  onMouseEnter={() => hasDrop && setActiveDropdown(item.label)}
                  onMouseLeave={() => hasDrop && setActiveDropdown(null)}
                  className="relative py-1"
                >
                  <button
                    type="button"
                    onClick={() => handleItemClick(item)}
                    className={`relative z-10 px-3.5 lg:px-4 py-2 rounded-full cursor-pointer transition-colors duration-200 flex items-center gap-1.5 focus:outline-none text-xs lg:text-sm tracking-wide ${
                      isSelected
                        ? themeStyles.activeTextColor
                        : themeStyles.textColor
                    }`}
                  >
                    <span>{item.label}</span>
                    {hasDrop && (
                      <ChevronDown className="w-3.5 h-3.5 transition-transform opacity-70" />
                    )}
                  </button>

                  {/* Gradient Pill: Jumps directly to destination without sequential hopping */}
                  {isSelected && (
                    <motion.div
                      layoutId="navbar-active-pill"
                      transition={{
                        type: 'spring',
                        stiffness: 420,
                        damping: 32,
                        mass: 0.6,
                      }}
                      className={`absolute inset-0 rounded-full z-0 pointer-events-none ${themeStyles.pillGradient}`}
                    />
                  )}

                  {/* Dropdown Menu for Products (Furniture, Electronics) */}
                  {hasDrop && activeDropdown === item.label && item.subItems && (
                    <div
                      className={`absolute top-full left-1/2 -translate-x-1/2 mt-2 min-w-[280px] rounded-2xl p-2.5 z-50 text-left transition-all shadow-2xl animate-in fade-in zoom-in-95 duration-150 ${
                        activeTheme === 'dark'
                          ? 'bg-[#1C1815]/95 backdrop-blur-2xl border border-[#382E26] text-white'
                          : 'bg-white/95 backdrop-blur-2xl border border-slate-200/90 text-slate-800'
                      }`}
                    >
                      <div className="px-3 py-1.5 text-[10px] font-mono uppercase tracking-widest opacity-60 border-b border-white/10 mb-1">
                        Explore Collections
                      </div>
                      <div className="flex flex-col gap-1">
                        {item.subItems.map((sub) => {
                          const isFurniture = sub.label
                            .toLowerCase()
                            .includes('furniture');
                          const Icon = isFurniture ? Armchair : Tv;
                          return (
                            <button
                              key={sub.label}
                              type="button"
                              onClick={() => handleItemClick(item, sub.href)}
                              className="px-3 py-2 rounded-xl hover:bg-black/5 dark:hover:bg-white/10 transition-colors text-left flex items-start gap-3 group/sub cursor-pointer"
                            >
                              <div className="p-2 rounded-lg bg-[#C9A982]/15 text-[#C9A982] group-hover/sub:scale-105 transition-transform mt-0.5">
                                <Icon className="w-4 h-4" />
                              </div>
                              <div className="flex-1">
                                <div className="text-xs font-semibold">
                                  {sub.label}
                                </div>
                                <div className="text-[11px] opacity-70 leading-tight mt-0.5">
                                  {sub.desc}
                                </div>
                              </div>
                            </button>
                          );
                        })}
                      </div>
                    </div>
                  )}
                </li>
              );
            })}
          </ul>

          {/* Right Section: [Call Now] & Mobile Menu Hamburger */}
          <div className="flex items-center gap-3">
            {/* [Call Now] Button: smoothly scrolls directly to #contact without opening any modal */}
            <motion.button
              type="button"
              whileHover={{ scale: 1.03 }}
              whileTap={{ scale: 0.97 }}
              onClick={handleCallClick}
              aria-label="Direct to Showroom Contact"
              className={`flex items-center rounded-full pl-2 pr-3.5 md:pr-4 py-1.5 gap-2 transition-all cursor-pointer group shrink-0 whitespace-nowrap ${themeStyles.callBtn}`}
            >
              <div className="bg-white/20 p-1 rounded-full flex items-center justify-center transition-transform group-hover:rotate-12 shrink-0">
                <Phone className="w-3.5 h-3.5 text-current" />
              </div>
              <span className="text-xs md:text-sm font-medium tracking-wide whitespace-nowrap">
                Call Now
              </span>
            </motion.button>

            {/* Mobile Menu Toggle Button */}
            <button
              type="button"
              onClick={() => setMobileMenuOpen(!mobileMenuOpen)}
              className="md:hidden p-2 rounded-full bg-white/70 border border-slate-200 text-slate-700 hover:bg-white transition-colors cursor-pointer"
              aria-label="Toggle mobile menu"
            >
              {mobileMenuOpen ? <X className="w-5 h-5" /> : <Menu className="w-5 h-5" />}
            </button>
          </div>
        </nav>

        {/* Mobile Drawer */}
        <AnimatePresence>
          {mobileMenuOpen && (
            <motion.div
              initial={{ opacity: 0, height: 0, scale: 0.97 }}
              animate={{ opacity: 1, height: 'auto', scale: 1 }}
              exit={{ opacity: 0, height: 0, scale: 0.97 }}
              className={`md:hidden px-6 py-6 shadow-xl border rounded-3xl mt-2 ${
                activeTheme === 'dark'
                  ? 'bg-[#181512]/98 backdrop-blur-2xl border-[#30261E] text-white'
                  : 'bg-white/98 backdrop-blur-2xl border-slate-200 text-slate-800'
              }`}
            >
              <div className="flex flex-col gap-3">
                {NAV_ITEMS.map((item) => (
                  <div key={item.label} className="border-b border-black/5 pb-2">
                    <button
                      type="button"
                      onClick={() => handleItemClick(item)}
                      className="w-full text-left font-medium text-base py-1 flex items-center justify-between"
                    >
                      <span>{item.label}</span>
                      {activeSection === item.label && (
                        <span className="text-xs font-mono uppercase px-2 py-0.5 rounded-full bg-amber-400/20 text-amber-700">
                          Active
                        </span>
                      )}
                    </button>

                    {item.hasDropdown && item.subItems && (
                      <div className="pl-4 mt-2 space-y-2">
                        {item.subItems.map((sub) => (
                          <button
                            key={sub.label}
                            type="button"
                            onClick={() => handleItemClick(item, sub.href)}
                            className="w-full text-left text-xs opacity-70 hover:opacity-100 py-1"
                          >
                            {sub.label}
                          </button>
                        ))}
                      </div>
                    )}
                  </div>
                ))}

                <div className="pt-2">
                  <button
                    type="button"
                    onClick={handleCallClick}
                    className="w-full py-3 rounded-full bg-[#1E1E1E] text-white font-medium text-xs text-center flex items-center justify-center gap-2"
                  >
                    <Phone className="w-4 h-4" />
                    <span>Call Showroom Direct</span>
                  </button>
                </div>
              </div>
            </motion.div>
          )}
        </AnimatePresence>
      </div>
    </header>
  );
}
