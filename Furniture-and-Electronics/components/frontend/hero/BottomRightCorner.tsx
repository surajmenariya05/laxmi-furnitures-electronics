"use client";

import { motion } from 'framer-motion';
import { ArrowDown, ChevronRight, Sparkles } from 'lucide-react';

interface BottomRightCornerProps {
  onOpenDocs?: () => void;
  onClick?: () => void;
  title?: string;
  subtitle?: string;
}

export default function BottomRightCorner({
  onOpenDocs,
  onClick,
  title = 'Curated Showcase',
  subtitle = 'Since 1984',
}: BottomRightCornerProps) {
  const handleClick = () => {
    if (onClick) {
      onClick();
    } else if (onOpenDocs) {
      onOpenDocs();
    } else {
      const aboutEl = document.getElementById('about');
      if (aboutEl) {
        aboutEl.scrollIntoView({ behavior: 'smooth' });
      }
    }
  };

  return (
    <motion.div
      initial={{ y: 20, opacity: 0 }}
      animate={{ y: 0, opacity: 1 }}
      transition={{ duration: 0.8, delay: 0.4 }}
      onClick={handleClick}
      role="button"
      tabIndex={0}
      data-testid="docs-corner"
      aria-label={`${title} - ${subtitle}`}
      onKeyDown={(e) => {
        if (e.key === 'Enter' || e.key === ' ') {
          e.preventDefault();
          handleClick();
        }
      }}
      className="absolute bottom-0 right-0 p-3 pt-5 pl-8 sm:p-4 sm:pt-6 sm:pl-10 md:p-6 md:pt-8 md:pl-14 bg-[#f0f0f0] rounded-tl-[1.5rem] sm:rounded-tl-[2rem] md:rounded-tl-[3.5rem] flex items-center gap-3 sm:gap-4 md:gap-6 cursor-pointer group z-20 shadow-none"
    >
      {/* Top intersection mask with inverted SVG fillet curve */}
      <div className="absolute -top-[1.5rem] sm:-top-[2rem] md:-top-[3.5rem] right-0 w-[1.5rem] sm:w-[2rem] md:w-[3.5rem] h-[1.5rem] sm:h-[2rem] md:h-[3.5rem] pointer-events-none">
        <svg
          width="100%"
          height="100%"
          viewBox="0 0 56 56"
          fill="none"
          xmlns="http://www.w3.org/2000/svg"
        >
          <path d="M56 56V0C56 30.9279 30.9279 56 0 56H56Z" fill="#f0f0f0" />
        </svg>
      </div>

      {/* Left intersection mask with inverted SVG fillet curve */}
      <div className="absolute bottom-0 -left-[1.5rem] sm:-left-[2rem] md:-left-[3.5rem] w-[1.5rem] sm:w-[2rem] md:w-[3.5rem] h-[1.5rem] sm:h-[2rem] md:h-[3.5rem] pointer-events-none">
        <svg
          width="100%"
          height="100%"
          viewBox="0 0 56 56"
          fill="none"
          xmlns="http://www.w3.org/2000/svg"
        >
          <path d="M56 56H0C30.9279 56 56 30.9279 56 0V56Z" fill="#f0f0f0" />
        </svg>
      </div>

      {/* Circle Icon Button */}
      <div className="bg-[rgba(30,50,90,0.05)] w-10 h-10 md:w-14 md:h-14 rounded-full flex items-center justify-center border border-[rgba(30,50,90,0.1)] transition-transform group-hover:scale-105 group-hover:bg-[rgba(30,50,90,0.08)]">
        <ArrowDown className="w-5 h-5 md:w-6 md:h-6 text-[rgba(30,50,90,0.8)] transition-transform group-hover:translate-y-0.5" />
      </div>

      {/* Brand & Section Indicator */}
      <div className="flex flex-col text-left">
        <span className="text-[16px] md:text-[20px] font-normal text-[rgba(30,50,90,0.95)]">
          {title}
        </span>
        <div className="flex items-center gap-1 text-[rgba(30,50,90,0.6)] group-hover:text-[rgba(30,50,90,0.85)] transition-colors">
          <span className="text-[12px] md:text-[15px] font-normal">{subtitle}</span>
          <ChevronRight className="w-3.5 h-3.5 md:w-4 md:h-4 transition-transform group-hover:translate-x-0.5" />
        </div>
      </div>
    </motion.div>
  );
}
