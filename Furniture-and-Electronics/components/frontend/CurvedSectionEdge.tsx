"use client";

import React, { useMemo, useRef } from 'react';
import { motion, useScroll, useTransform, useSpring } from 'framer-motion';

interface CurvedSectionEdgeProps {
  fillColor?: string;
  backgroundColor?: string;
  position?: 'top' | 'bottom';
  maxWaveAmplitude?: number; // Capped limit for the 3 waves (e.g. 18px)
  maxCurveHeight?: number; // Alias for maxWaveAmplitude
}

/**
 * Generates an SVG path with exactly 3 smooth undulating waves across 1440px width.
 * When amplitude is 0, it forms a flat edge. As the user scrolls down,
 * exactly 3 gentle waves emerge and strictly stop at the specified capped limit.
 */
export function generateThreeWavePath(
  amplitude: number,
  baseline: number = 32,
  totalHeight: number = 60
): string {
  const a = amplitude;
  const b = baseline;

  // 3 wave cycles across 1440 width (each cycle = 480px, with alternating crest and trough)
  // Wave 1: 0 -> 480
  // Wave 2: 480 -> 960
  // Wave 3: 960 -> 1440
  return [
    `M 0,${b}`,
    `C 60,${b - a} 180,${b - a} 240,${b}`,
    `C 300,${b + a} 420,${b + a} 480,${b}`,
    `C 540,${b - a} 660,${b - a} 720,${b}`,
    `C 780,${b + a} 900,${b + a} 960,${b}`,
    `C 1020,${b - a} 1140,${b - a} 1200,${b}`,
    `C 1260,${b + a} 1380,${b + a} 1440,${b}`,
    `L 1440,${totalHeight}`,
    `L 0,${totalHeight}`,
    'Z',
  ].join(' ');
}

export default function CurvedSectionEdge({
  fillColor = '#151210',
  backgroundColor = 'transparent',
  position = 'top',
  maxWaveAmplitude = 18,
  maxCurveHeight,
}: CurvedSectionEdgeProps) {
  const containerRef = useRef<HTMLDivElement>(null);

  // Normalize amplitude limit (capped for subtle, elegant wave)
  const amplitudeLimit = maxCurveHeight ? Math.min(maxCurveHeight * 0.35, 20) : maxWaveAmplitude;

  // Track the scroll progression when the boundary edge enters the viewport
  const { scrollYProgress } = useScroll({
    target: containerRef,
    offset: ['start end', 'center center'],
  });

  // Spring physics for buttery-smooth wave progression
  const smoothProgress = useSpring(scrollYProgress, {
    stiffness: 75,
    damping: 24,
    restDelta: 0.001,
  });

  // Scale wave vertically on the GPU instead of mutating the SVG path string every frame
  const waveScaleY = useTransform(smoothProgress, [0, 1], [0.15, 1]);
  const staticWavePath = useMemo(
    () => generateThreeWavePath(amplitudeLimit),
    [amplitudeLimit]
  );

  return (
    <div
      ref={containerRef}
      className={`relative w-full overflow-hidden pointer-events-none select-none z-20 ${
        position === 'top' ? '-mb-[1px]' : '-mt-[1px]'
      }`}
      style={{ backgroundColor }}
      aria-hidden="true"
    >
      {/* 3-Wave SVG Edge Pattern */}
      <motion.svg
        className={`w-full block will-change-transform ${position === 'bottom' ? 'rotate-180' : ''}`}
        style={{ height: '54px', scaleY: waveScaleY, transformOrigin: 'bottom center' }}
        viewBox="0 0 1440 60"
        preserveAspectRatio="none"
      >
        <path d={staticWavePath} fill={fillColor} />
      </motion.svg>
    </div>
  );
}
