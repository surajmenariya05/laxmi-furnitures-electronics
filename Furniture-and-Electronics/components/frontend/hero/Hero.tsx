"use client";

import { useEffect, useRef } from 'react';
import { motion } from 'framer-motion';
import BottomRightCorner from '@/components/frontend/hero/BottomRightCorner';

export default function Hero() {
  const sectionRef = useRef<HTMLElement>(null);
  const videoRef = useRef<HTMLVideoElement>(null);

  useEffect(() => {
    const section = sectionRef.current;
    const video = videoRef.current;
    if (!section || !video || typeof IntersectionObserver === 'undefined') return;

    let isVisible = false;
    const syncVideoPlayback = () => {
      const introActive = Boolean(
        (window as unknown as { __laxmiIntroActive?: boolean }).__laxmiIntroActive
      );
      if (isVisible && !introActive) {
        video.play().catch(() => {});
      } else {
        video.pause();
      }
    };

    const observer = new IntersectionObserver(
      ([entry]) => {
        isVisible = entry.isIntersecting;
        syncVideoPlayback();
      },
      { threshold: 0.05 }
    );

    const handleIntroState = () => syncVideoPlayback();
    window.addEventListener('laxmi-intro-state', handleIntroState);
    observer.observe(section);

    return () => {
      observer.disconnect();
      window.removeEventListener('laxmi-intro-state', handleIntroState);
    };
  }, []);

  const handleScrollDown = () => {
    const aboutEl = document.getElementById('about');
    if (aboutEl) {
      aboutEl.scrollIntoView({ behavior: 'smooth' });
    }
  };

  return (
    <div className="w-full h-screen flex items-center justify-center p-3 md:p-5 bg-[#f0f0f0]">
      <section
        ref={sectionRef}
        className="relative w-full max-w-[1536px] h-full rounded-[1.5rem] md:rounded-[3rem] overflow-hidden shadow-none flex flex-col items-center justify-center bg-white/10 group"
      >
        {/* The Video Background (pauses automatically when intro active or scrolled out of view) */}
        <video
          ref={videoRef}
          muted
          loop
          playsInline
          preload="none"
          className="absolute inset-0 w-full h-full object-cover object-[65%] lg:object-center z-0 pointer-events-none"
        >
          <source
            src="https://d8j0ntlcm91z4.cloudfront.net/user_38xzZboKViGWJOttwIXH07lWA1P/hf_20260428_193507_4286c423-2fd9-4efd-92bd-91a939453fc1.mp4"
            type="video/mp4"
          />
        </video>

        {/* Subtle Frosted Vignette for legibility */}
        <div className="absolute inset-0 bg-white/20 z-5 pointer-events-none" />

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
            className="text-sm sm:text-base md:text-lg text-[#FAF8F2] leading-relaxed max-w-2xl font-medium tracking-[0.015em] [text-shadow:0_2px_12px_rgba(15,23,42,0.65)]"
          >
            Crafting modern furniture and smart home electronics designed for everyday comfort, style, and lasting quality.
          </motion.p>
        </div>

        {/* The Original Curve Shape Border on the Bottom Right Corner */}
        <BottomRightCorner onClick={handleScrollDown} />
      </section>
    </div>
  );
}
