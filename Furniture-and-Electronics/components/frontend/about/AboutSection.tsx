"use client";

import EffScrollSequence from '@/components/frontend/about/EffScrollSequence';
// Previous About components kept intact for easy rollback:
// import AboutBrandHero from '@/components/frontend/about/AboutBrandHero';
// import AboutOverview from '@/components/frontend/about/AboutOverview';
// import AboutStickyShowcase from '@/components/frontend/about/AboutStickyShowcase';

export default function AboutSection() {
  return <EffScrollSequence />;
}
