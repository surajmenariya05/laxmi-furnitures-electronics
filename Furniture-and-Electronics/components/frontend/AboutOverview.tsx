"use client";

import { motion } from 'framer-motion';
import { ABOUT_OVERVIEW_DATA } from '@/data/frontend/aboutData';

export default function AboutOverview() {
  return (
    <section className="relative w-full bg-[#FAF8F5] py-20 md:py-28 px-6 md:px-12 border-b border-[#ECE7DF]">
      <div className="max-w-4xl mx-auto text-center space-y-6">
        <motion.div
          initial={{ opacity: 0, y: 15 }}
          whileInView={{ opacity: 1, y: 0 }}
          viewport={{ once: true }}
          transition={{ duration: 0.5 }}
          className="inline-flex items-center gap-2 text-xs font-mono uppercase tracking-[0.25em] text-[#8C8276]"
        >
          <span>Curated Heritage</span>
        </motion.div>

        <motion.h2
          initial={{ opacity: 0, y: 20 }}
          whileInView={{ opacity: 1, y: 0 }}
          viewport={{ once: true }}
          transition={{ duration: 0.6, delay: 0.1 }}
          className="text-3xl sm:text-4xl md:text-5xl font-light text-[#1E1E1E] tracking-tight"
        >
          {ABOUT_OVERVIEW_DATA.title}
        </motion.h2>

        <motion.p
          initial={{ opacity: 0, y: 20 }}
          whileInView={{ opacity: 1, y: 0 }}
          viewport={{ once: true }}
          transition={{ duration: 0.6, delay: 0.2 }}
          className="text-base sm:text-lg md:text-xl text-[#3A3631] font-normal leading-relaxed max-w-3xl mx-auto"
        >
          {ABOUT_OVERVIEW_DATA.lead}
        </motion.p>

        <motion.p
          initial={{ opacity: 0, y: 20 }}
          whileInView={{ opacity: 1, y: 0 }}
          viewport={{ once: true }}
          transition={{ duration: 0.6, delay: 0.3 }}
          className="text-sm sm:text-base text-[#6E675E] font-light leading-relaxed max-w-2xl mx-auto"
        >
          {ABOUT_OVERVIEW_DATA.paragraph}
        </motion.p>

        {/* 4 Brand Pillars / Metric Badges */}
        <motion.div
          initial={{ opacity: 0, y: 20 }}
          whileInView={{ opacity: 1, y: 0 }}
          viewport={{ once: true }}
          transition={{ duration: 0.6, delay: 0.4 }}
          className="grid grid-cols-2 md:grid-cols-4 gap-4 pt-10 text-left"
        >
          {ABOUT_OVERVIEW_DATA.stats.map((stat, i) => (
            <div
              key={i}
              className="p-5 rounded-2xl bg-white/70 border border-[#E8E2D8] shadow-xs hover:border-[#D5CDC1] transition-colors"
            >
              <span className="text-[11px] font-mono uppercase tracking-wider text-[#8A7F73] block mb-1">
                {stat.label}
              </span>
              <span className="text-xl md:text-2xl font-medium text-[#1E1E1E] block">
                {stat.value}
              </span>
              <span className="text-xs text-[#7A7268] mt-1 block">
                {stat.detail}
              </span>
            </div>
          ))}
        </motion.div>
      </div>
    </section>
  );
}
