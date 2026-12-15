"use client";

import { motion } from 'framer-motion';
import { Quote, Sparkles } from 'lucide-react';

export default function ReviewsHeader() {
  return (
    <div className="relative z-10 max-w-4xl mx-auto text-center px-6 md:px-12 pt-8 md:pt-16 pb-6 md:pb-10 space-y-4">
      <motion.div
        initial={{ opacity: 0, y: 15 }}
        whileInView={{ opacity: 1, y: 0 }}
        viewport={{ once: true }}
        transition={{ duration: 0.5 }}
        className="inline-flex items-center gap-2 px-4 py-1.5 rounded-full bg-white/90 backdrop-blur-md border border-[#E0D8CC] shadow-xs text-xs font-mono uppercase tracking-[0.25em] text-[#046A38]"
      >
        <Quote className="w-3.5 h-3.5 fill-current" />
        <span>Real Voices & Architect Reviews</span>
      </motion.div>

      <motion.h2
        initial={{ opacity: 0, y: 20 }}
        whileInView={{ opacity: 1, y: 0 }}
        viewport={{ once: true }}
        transition={{ duration: 0.6, delay: 0.1 }}
        className="text-3xl sm:text-4xl md:text-5xl lg:text-6xl font-light text-[#1E1E1E] tracking-tight leading-[1.1]"
      >
        SEE WHAT PEOPLE ARE SAYING
      </motion.h2>

      <motion.p
        initial={{ opacity: 0, y: 20 }}
        whileInView={{ opacity: 1, y: 0 }}
        viewport={{ once: true }}
        transition={{ duration: 0.6, delay: 0.2 }}
        className="text-sm sm:text-base md:text-lg text-[#554E44] font-normal max-w-2xl mx-auto leading-relaxed"
      >
        From boutique penthouse architects to smart-home residents across the subcontinent, explore how Laxmi combines artisanal joinery with discrete acoustic innovation.
      </motion.p>
    </div>
  );
}
