"use client";

import AboutBrandHero from './AboutBrandHero';
import AboutOverview from './AboutOverview';
import AboutStickyShowcase from './AboutStickyShowcase';

export default function AboutSection() {
  return (
    <section id="about" className="w-full relative scroll-mt-20">
      {/* 1. About Our Brand with Interactive Marshall Hotspot */}
      <AboutBrandHero />

      {/* 2. Overview Section */}
      <AboutOverview />

      {/* 3. Sticky Scrolling Showcase with Background Transitions */}
      <AboutStickyShowcase />
    </section>
  );
}
