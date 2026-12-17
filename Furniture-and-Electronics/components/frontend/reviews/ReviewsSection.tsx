"use client";

import { useState, useRef } from 'react';
import ParallaxReviewBackground from '@/components/frontend/reviews/ParallaxReviewBackground';
import ReviewsHeader from '@/components/frontend/reviews/ReviewsHeader';
import OppositeMovingRows from '@/components/frontend/reviews/OppositeMovingRows';
import ReviewCardModal from '@/components/frontend/reviews/ReviewCardModal';
import CurvedSectionEdge from '@/components/frontend/common/CurvedSectionEdge';
import { TestimonialItem } from '@/data/frontend/reviewsData';

export default function ReviewsSection() {
  const sectionRef = useRef<HTMLElement>(null);
  const [selectedReview, setSelectedReview] = useState<TestimonialItem | null>(null);

  return (
    <div
      className="w-full relative transition-colors duration-700"
      style={{ backgroundColor: 'var(--shop-backdrop, #12100E)' }}
    >
      {/* Scroll-Driven Organic Curved Transition: adapts dynamically to active Shop backdrop color */}
      <CurvedSectionEdge
        fillColor="#FAF8F5"
        backgroundColor="var(--shop-backdrop, #12100E)"
        position="top"
        maxCurveHeight={54}
      />

      <section
        ref={sectionRef}
        id="reviews"
        className="relative w-full bg-[#FAF8F5] text-[#1E1E1E] pt-8 md:pt-16 pb-16 md:pb-28 overflow-hidden scroll-mt-20 [perspective:1200px]"
      >
        {/* 1. Full-Cover Multi-Layer Parallax Background anchored to section scroll progression */}
        <ParallaxReviewBackground containerRef={sectionRef} opacity={0.78} />

        {/* 2. Content Layer positioned gracefully over the parallax background */}
        <div className="relative z-10 w-full flex flex-col items-center">
          {/* Section Header: SEE WHAT PEOPLE ARE SAYING */}
          <ReviewsHeader />

          {/* Two rows of messy, colored cards moving in opposite directions with independent hover pause */}
          <OppositeMovingRows onSelectReview={(review) => setSelectedReview(review)} />
        </div>

        {/* 3. Detailed Review Story Inspection Modal */}
        <ReviewCardModal
          review={selectedReview}
          onClose={() => setSelectedReview(null)}
        />
      </section>
    </div>
  );
}
