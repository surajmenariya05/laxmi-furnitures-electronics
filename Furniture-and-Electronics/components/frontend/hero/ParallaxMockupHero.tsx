"use client";

import ParallaxReviewBackground from '@/components/frontend/reviews/ParallaxReviewBackground';
import ReviewsHeader from '@/components/frontend/reviews/ReviewsHeader';

/**
 * ParallaxMockupHero renders the full-cover parallax background and header
 * without any bounding box or click events, acting purely as an ambient background layer.
 */
export default function ParallaxMockupHero() {
  return (
    <div className="relative w-full overflow-hidden bg-[#FAF8F5] py-16 md:py-24">
      {/* Full-bleed background layer */}
      <ParallaxReviewBackground opacity={0.7} />

      {/* Header layer */}
      <div className="relative z-10">
        <ReviewsHeader />
      </div>
    </div>
  );
}
