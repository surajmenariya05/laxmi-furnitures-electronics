"use client";

import { Star, CheckCircle, X, MapPin, Sparkles, Building, ArrowRight } from 'lucide-react';
import { TestimonialItem } from '@/data/frontend/reviewsData';

interface ReviewCardModalProps {
  review: TestimonialItem | null;
  onClose: () => void;
}

export default function ReviewCardModal({ review, onClose }: ReviewCardModalProps) {
  if (!review) return null;

  return (
    <div
      className="fixed inset-0 z-50 flex items-center justify-center p-4 sm:p-6 bg-black/60 backdrop-blur-sm animate-in fade-in duration-200"
      onClick={onClose}
    >
      <div
        className="relative w-full max-w-xl bg-white rounded-3xl p-6 sm:p-8 shadow-2xl border border-[#E8E2D6] space-y-6 animate-in zoom-in-95 duration-200"
        onClick={(e) => e.stopPropagation()}
      >
        {/* Close Button */}
        <button
          type="button"
          onClick={onClose}
          className="absolute top-6 right-6 p-2 rounded-full hover:bg-[#F2ECE4] text-[#6E675E] transition-colors cursor-pointer"
          aria-label="Close review modal"
        >
          <X className="w-5 h-5" />
        </button>

        {/* Reviewer Header */}
        <div className="flex items-center gap-4">
          <div className="relative w-16 h-16 rounded-2xl overflow-hidden bg-[#F0EBE3] shrink-0 border border-[#DDD5C7] shadow-xs">
            <img
              src={review.avatar}
              alt={review.name}
              className="w-full h-full object-cover"
            />
          </div>

          <div className="space-y-1">
            <div className="flex items-center gap-2">
              <h3 className={`text-xl font-medium ${review.colors.nameColor}`}>
                {review.name}
              </h3>
              <div className="flex items-center gap-1 text-[11px] text-emerald-600 font-mono bg-emerald-50 px-2 py-0.5 rounded-full border border-emerald-200">
                <CheckCircle className="w-3 h-3" />
                <span>Verified Client</span>
              </div>
            </div>

            <p className="text-xs text-[#5E5850]">
              {review.role} • <span className="font-medium text-[#1E1E1E]">{review.company}</span>
            </p>

            <div className="flex items-center gap-1 text-xs text-[#8A8177]">
              <MapPin className="w-3 h-3 text-[#C9A982]" />
              <span>{review.location}</span>
            </div>
          </div>
        </div>

        {/* Stars */}
        <div className="flex items-center gap-1 text-[#E5B537]">
          {[...Array(review.rating)].map((_, i) => (
            <Star key={i} className="w-4 h-4 fill-current" />
          ))}
          <span className="text-xs font-mono text-[#8C8276] ml-2">
            5.0 Verified Score
          </span>
        </div>

        {/* Full Quote Body */}
        <blockquote className="text-base sm:text-lg text-[#2A2621] font-light leading-relaxed italic border-l-2 border-[#C9A982] pl-4">
          "{review.quote}"
        </blockquote>

        {/* Extended Case Study Story */}
        {review.fullStory && (
          <div className="p-4 rounded-2xl bg-[#FBF9F6] border border-[#ECE5DB] space-y-2">
            <span className="text-[11px] uppercase font-mono tracking-wider text-[#8C8276] block">
              Showroom Consultation & Installation Notes
            </span>
            <p className="text-xs sm:text-sm text-[#5E5850] font-light leading-relaxed">
              {review.fullStory}
            </p>
          </div>
        )}

        {/* Featured Product Tag */}
        {review.featuredProduct && (
          <div className="flex items-center justify-between p-3 rounded-xl bg-[#F5F1EA] text-xs text-[#3E3A35]">
            <div className="flex items-center gap-2">
              <Sparkles className="w-4 h-4 text-[#C9A982]" />
              <span>Commissioned: <strong>{review.featuredProduct}</strong></span>
            </div>
            <a
              href="/shop"
              className="text-[#046A38] font-semibold hover:underline flex items-center gap-1"
            >
              <span>View Piece</span>
              <ArrowRight className="w-3 h-3" />
            </a>
          </div>
        )}

        {/* Action Button */}
        <div className="pt-2 flex items-center justify-end gap-3">
          <button
            type="button"
            onClick={onClose}
            className="px-6 py-2.5 rounded-full bg-[#1E1E1E] text-white hover:bg-black font-medium text-xs transition-colors cursor-pointer"
          >
            Done
          </button>
        </div>
      </div>
    </div>
  );
}
