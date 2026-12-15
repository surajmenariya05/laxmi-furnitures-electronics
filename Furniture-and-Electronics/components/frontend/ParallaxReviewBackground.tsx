"use client";

import React, { useRef, useState, useEffect } from 'react';
import { motion, useScroll, useTransform, useSpring } from 'framer-motion';

interface ParallaxReviewBackgroundProps {
  containerRef?: React.RefObject<HTMLElement | null>;
  opacity?: number;
}

export default function ParallaxReviewBackground({
  containerRef,
  opacity = 0.75,
}: ParallaxReviewBackgroundProps) {
  const fallbackRef = useRef<HTMLDivElement>(null);
  const targetRef = containerRef || fallbackRef;

  // Track the exact scroll progression of the testimonials section
  const { scrollYProgress } = useScroll({
    target: targetRef as React.RefObject<HTMLElement>,
    offset: ['start end', 'end start'],
  });

  // Spring physics for buttery-smooth interpolation
  const smoothProgress = useSpring(scrollYProgress, {
    stiffness: 70,
    damping: 25,
    restDelta: 0.001,
  });

  // Multi-axis scroll parallax transformations
  // 1. Pronounced vertical drift: moves from top to bottom at differential speed
  const backgroundY = useTransform(smoothProgress, [0, 1], [-160, 160]);

  // 2. Subtle organic perspective tilt & rotation
  const backgroundRotate = useTransform(smoothProgress, [0, 0.5, 1], [-2.5, 0, 2.5]);
  const backgroundScale = useTransform(smoothProgress, [0, 0.5, 1], [1.18, 1.08, 1.22]);

  // 3. Floating quote watermark moving at a faster secondary parallax velocity
  const quoteY = useTransform(smoothProgress, [0, 1], [100, -120]);
  const quoteRotate = useTransform(smoothProgress, [0, 1], [10, -15]);

  // 4. Ambient light gradient drift
  const lightY = useTransform(smoothProgress, [0, 1], [-80, 120]);

  // Mouse-reactive spatial tilt (3D interactive parallax)
  const [mousePos, setMousePos] = useState({ x: 0, y: 0 });

  useEffect(() => {
    const handleMouseMove = (e: MouseEvent) => {
      // Normalize mouse coordinates (-1 to 1) from viewport center
      const x = (e.clientX / window.innerWidth - 0.5) * 2;
      const y = (e.clientY / window.innerHeight - 0.5) * 2;
      setMousePos({ x, y });
    };

    window.addEventListener('mousemove', handleMouseMove, { passive: true });
    return () => window.removeEventListener('mousemove', handleMouseMove);
  }, []);

  const mouseTiltX = mousePos.y * -4; // degrees
  const mouseTiltY = mousePos.x * 6; // degrees
  const mouseShiftX = mousePos.x * 15; // pixels
  const mouseShiftY = mousePos.y * 12; // pixels

  return (
    <div
      ref={fallbackRef}
      className="absolute inset-0 w-full h-full overflow-hidden pointer-events-none select-none z-0 [perspective:1200px]"
      aria-hidden="true"
    >
      {/* Layer 1: Ambient Floating Illumination Orb */}
      <motion.div
        style={{ y: lightY }}
        className="absolute top-1/4 left-1/3 w-[600px] h-[600px] rounded-full bg-gradient-to-tr from-[#EADBC8]/30 via-[#F3E8D7]/20 to-transparent blur-3xl"
      />

      {/* Layer 2: Main Full-Bleed Parallax Lookbook Image Asset */}
      <motion.div
        style={{
          y: backgroundY,
          scale: backgroundScale,
          rotateZ: backgroundRotate,
          x: mouseShiftX,
        }}
        animate={{
          rotateX: mouseTiltX,
          rotateY: mouseTiltY,
        }}
        transition={{
          rotateX: { type: 'spring', stiffness: 45, damping: 20 },
          rotateY: { type: 'spring', stiffness: 45, damping: 20 },
        }}
        className="absolute -top-[25%] -bottom-[25%] -left-[10%] -right-[10%] w-[120%] h-[150%] origin-center"
      >
        <img
          src="/assets/aistudio/image_29669972.png"
          alt=""
          className="w-full h-full object-cover object-center filter saturate-[1.12] contrast-[1.08] shadow-2xl"
          style={{ opacity }}
        />
      </motion.div>

      {/* Layer 3: Secondary Depth - Floating Giant Watermark Quotations */}
      <motion.div
        style={{
          y: quoteY,
          rotate: quoteRotate,
        }}
        className="absolute top-12 right-12 text-[260px] font-serif font-black text-[#1E1E1E]/[0.04] leading-none select-none"
      >
        ”
      </motion.div>

      <motion.div
        style={{
          y: useTransform(smoothProgress, [0, 1], [-60, 90]),
        }}
        className="absolute bottom-20 left-10 text-[200px] font-serif font-black text-[#046A38]/[0.035] leading-none select-none"
      >
        “
      </motion.div>

      {/* Atmospheric scrim overlays for legibility while keeping visual parallax depth crisp */}
      <div className="absolute inset-0 bg-[#FAF8F5]/60 backdrop-blur-[0.5px]" />

      {/* Smooth top and bottom gradient fades to melt naturally into adjacent sections */}
      <div className="absolute inset-x-0 top-0 h-44 bg-gradient-to-b from-[#FAF8F5] via-[#FAF8F5]/80 to-transparent" />
      <div className="absolute inset-x-0 bottom-0 h-48 bg-gradient-to-t from-[#FAF8F5] via-[#FAF8F5]/90 to-transparent" />
    </div>
  );
}
