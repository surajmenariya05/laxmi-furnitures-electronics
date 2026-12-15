"use client";

import { motion } from 'framer-motion';
import { ArrowDown } from 'lucide-react';
import BottomRightCorner from './BottomRightCorner';

export default function Hero() {
  const handleScrollDown = () => {
    const aboutEl = document.getElementById('about');
    if (aboutEl) {
      aboutEl.scrollIntoView({ behavior: 'smooth' });
    }
  };

  return (
    <div className="w-full h-screen flex items-center justify-center p-3 md:p-5 bg-[#f0f0f0]">
      <section className="relative w-full max-w-[1536px] h-full rounded-[1.5rem] md:rounded-[3rem] overflow-hidden shadow-none flex flex-col items-center justify-center bg-white/10 group">
        {/* The Video Background */}
        <video
          autoPlay
          muted
          loop
          playsInline
          className="absolute inset-0 w-full h-full object-cover object-[65%] lg:object-center z-0 pointer-events-none"
        >
          <source
            src="https://d8j0ntlcm91z4.cloudfront.net/user_38xzZboKViGWJOttwIXH07lWA1P/hf_20260428_193507_4286c423-2fd9-4efd-92bd-91a939453fc1.mp4"
            type="video/mp4"
          />
        </video>

        {/* Subtle Frosted Vignette for legibility */}
        <div className="absolute inset-0 bg-white/20 backdrop-blur-[0.5px] z-5 pointer-events-none" />

        {/* The Content Layer */}
        <div className="relative z-10 w-full flex flex-col items-center justify-center px-6 text-center max-w-4xl py-12">
          {/* Main Brand Heading replacing Fluid Asset Streams */}
          <motion.h1
            initial={{ opacity: 0, scale: 0.98 }}
            animate={{ opacity: 1, scale: 1 }}
            transition={{ duration: 0.8, delay: 0.2 }}
            className="text-4xl sm:text-5xl md:text-6xl lg:text-[76px] font-normal text-[#2D3748] mb-4 tracking-tight leading-[1.08]"
          >
            Laxmi Furnitures & Electronics
          </motion.h1>

          {/* Business-related descriptive line */}
          <motion.p
            initial={{ opacity: 0 }}
            animate={{ opacity: 1 }}
            transition={{ duration: 0.8, delay: 0.4 }}
            className="text-sm sm:text-base md:text-lg text-[#4A5568] leading-relaxed max-w-2xl font-normal"
          >
            Curating timeless architectural woodwork, ergonomic living sanctuaries, and discrete acoustic engineering since 1984.
          </motion.p>

          {/* Subtle scroll down cue */}
          <motion.button
            type="button"
            onClick={handleScrollDown}
            initial={{ opacity: 0, y: 10 }}
            animate={{ opacity: 1, y: 0 }}
            transition={{ duration: 0.8, delay: 0.6 }}
            className="mt-8 inline-flex items-center gap-2 px-5 py-2.5 rounded-full bg-white/80 hover:bg-white text-[#2D3748] text-xs font-medium backdrop-blur-md shadow-xs border border-white/60 transition-all hover:scale-105 cursor-pointer"
          >
            <span>Explore Collections</span>
            <ArrowDown className="w-3.5 h-3.5 animate-bounce" />
          </motion.button>
        </div>

        {/* The Original Curve Shape Border on the Bottom Right Corner */}
        <BottomRightCorner onClick={handleScrollDown} />
      </section>
    </div>
  );
}
