"use client";

import { useState, useEffect } from 'react';
import { X, CheckCircle2, ShieldCheck, Truck, RefreshCw } from 'lucide-react';
import { ProductItem } from '@/data/frontend/shopData';
import { resolveSwatchTheme } from '@/lib/frontend/shopStack';
import ProductVisualStage from './productVisuals';

export interface ProductModalProps {
  product: ProductItem | null;
  initialColorIndex?: number;
  onClose: () => void;
  onSuccess?: (msg: string) => void;
}

export default function ProductModal({
  product,
  initialColorIndex = 0,
  onClose,
  onSuccess,
}: ProductModalProps) {
  const [selectedColor, setSelectedColor] = useState(initialColorIndex);
  const [customerName, setCustomerName] = useState('');
  const [customerPhone, setCustomerPhone] = useState('');
  const [isSubmitted, setIsSubmitted] = useState(false);

  useEffect(() => {
    setSelectedColor(initialColorIndex);
    setIsSubmitted(false);
  }, [product?.id, initialColorIndex]);

  if (!product) return null;

  const safeColor =
    selectedColor >= 0 && selectedColor < product.colors.length ? selectedColor : 0;
  const swatchTheme = resolveSwatchTheme(product, safeColor);

  const handleSubmit = (e: React.FormEvent) => {
    e.preventDefault();
    if (!customerPhone) return;
    setIsSubmitted(true);
    setTimeout(() => {
      setIsSubmitted(false);
      onClose();
      onSuccess?.(`Inquiry confirmed for ${product.title}! A Laxmi concierge will connect.`);
    }, 1200);
  };

  return (
    <div
      className="fixed inset-0 z-50 flex items-center justify-center p-4 bg-black/70 backdrop-blur-md animate-in fade-in duration-200"
      onClick={onClose}
    >
      <div
        role="dialog"
        aria-modal="true"
        aria-labelledby="product-modal-title"
        onClick={(e) => e.stopPropagation()}
        className="w-full max-w-2xl bg-[#1A1715] border border-[#3A332C] rounded-3xl p-6 sm:p-8 shadow-2xl text-[#EAE5DD] relative max-h-[90vh] overflow-y-auto"
      >
        <button
          type="button"
          onClick={onClose}
          className="absolute top-5 right-5 p-1.5 rounded-full hover:bg-[#2B2520] text-[#9E9387] hover:text-white transition-colors cursor-pointer"
          aria-label="Close product modal"
        >
          <X className="w-5 h-5" />
        </button>

        <div className="grid grid-cols-1 md:grid-cols-2 gap-6 items-start">
          {/* Visual Showcase */}
          <div>
            <div
              className="rounded-2xl overflow-hidden aspect-[4/3] border border-[#332C26] mb-4 relative flex items-center justify-center bg-[#FDFCFB]"
            >
              <div
                aria-hidden="true"
                className="absolute -bottom-12 -right-12 w-56 h-56 rounded-full opacity-80"
                style={{ backgroundColor: swatchTheme.arcLightHex }}
              />
              <div
                aria-hidden="true"
                className="absolute -bottom-12 -right-12 w-36 h-36 rounded-full opacity-80"
                style={{ backgroundColor: swatchTheme.arcMidHex }}
              />
              <div className="relative z-10 w-full h-full">
                <ProductVisualStage
                  product={product}
                  accentHex={swatchTheme.arcMidHex}
                  deepHex={swatchTheme.arcDeepHex}
                  lightHex={swatchTheme.arcLightHex}
                  compact
                />
              </div>
            </div>

            <div className="p-4 rounded-2xl bg-[#231F1C] border border-[#332C26] space-y-2 text-xs">
              <div className="flex items-center gap-2 text-[#C9A982]">
                <ShieldCheck className="w-4 h-4" />
                <span className="font-medium">10-Year Craftsmanship Guarantee</span>
              </div>
              <div className="flex items-center gap-2 text-[#A89D90]">
                <Truck className="w-4 h-4" />
                <span>White-Glove Home Delivery & Assembly</span>
              </div>
              <div className="flex items-center gap-2 text-[#A89D90]">
                <RefreshCw className="w-4 h-4" />
                <span>30-Day Architectural In-Home Trial</span>
              </div>
            </div>
          </div>

          {/* Details & Inquiry Form */}
          <div>
            <span className="text-[10px] uppercase tracking-[0.2em] text-[#C9A982] font-mono">
              {product.tagline}
            </span>
            <h3 id="product-modal-title" className="text-xl sm:text-2xl font-light text-[#FFFFFF] mt-1">
              {product.title}
            </h3>
            <p className="text-2xl font-light text-[#E3DAC9] mt-2 mb-4 font-sans tabular-nums">
              {product.price}
            </p>

            <p className="text-xs text-[#ABA092] leading-relaxed mb-4">
              {product.description}
            </p>

            {/* Features list */}
            <div className="mb-4">
              <div className="text-[10px] uppercase tracking-wider text-[#8A7E71] mb-2 font-mono">
                Architectural Highlights
              </div>
              <ul className="space-y-1 text-xs text-[#D8D0C5]">
                {product.features.map((feat) => (
                  <li key={feat} className="flex items-center gap-2">
                    <span className="w-1.5 h-1.5 rounded-full bg-[#C9A982]" />
                    <span>{feat}</span>
                  </li>
                ))}
              </ul>
            </div>

            {/* Color selection */}
            <div className="mb-6">
              <div className="text-[10px] uppercase tracking-wider text-[#8A7E71] mb-2 font-mono">
                Select Finish: {product.colors[safeColor]?.name}
              </div>
              <div className="flex items-center gap-2">
                {product.colors.map((c, idx) => (
                  <button
                    key={c.name}
                    type="button"
                    aria-label={`Modal color ${c.name}`}
                    onClick={() => setSelectedColor(idx)}
                    className={`w-6 h-6 rounded-full transition-transform cursor-pointer ${
                      safeColor === idx ? 'ring-2 ring-[#C9A982] scale-110' : 'opacity-80'
                    }`}
                    style={{ backgroundColor: c.hex }}
                  />
                ))}
              </div>
            </div>

            {isSubmitted ? (
              <div className="py-6 text-center bg-[#231F1C] rounded-2xl border border-[#3A332C]">
                <CheckCircle2 className="w-10 h-10 text-emerald-500 mx-auto mb-2" />
                <h4 className="text-sm font-medium text-white">Inquiry Received</h4>
                <p className="text-xs text-[#A89D90] mt-1">Connecting with Laxmi flagship store...</p>
              </div>
            ) : (
              <form onSubmit={handleSubmit} className="space-y-3">
                <div>
                  <label htmlFor="modal-name" className="block text-[11px] text-[#A69B8D] mb-1">
                    Your Name
                  </label>
                  <input
                    id="modal-name"
                    type="text"
                    required
                    value={customerName}
                    onChange={(e) => setCustomerName(e.target.value)}
                    placeholder="Rohit Sharma"
                    className="w-full px-3.5 py-2 rounded-xl bg-[#231F1C] border border-[#38312B] text-xs text-white placeholder-[#6E645A] focus:outline-none focus:border-[#C9A982]"
                  />
                </div>

                <div>
                  <label htmlFor="modal-phone" className="block text-[11px] text-[#A69B8D] mb-1">
                    Phone / WhatsApp Number
                  </label>
                  <input
                    id="modal-phone"
                    type="tel"
                    required
                    value={customerPhone}
                    onChange={(e) => setCustomerPhone(e.target.value)}
                    placeholder="+91 98765 43210"
                    className="w-full px-3.5 py-2 rounded-xl bg-[#231F1C] border border-[#38312B] text-xs text-white placeholder-[#6E645A] focus:outline-none focus:border-[#C9A982]"
                  />
                </div>

                <button
                  type="submit"
                  className="w-full py-2.5 rounded-full bg-[#E3DAC9] hover:bg-[#FFFFFF] text-[#141210] font-medium text-xs tracking-wider uppercase transition-all shadow-md cursor-pointer mt-2"
                >
                  Reserve Piece / Inquire Concierge
                </button>
              </form>
            )}
          </div>
        </div>
      </div>
    </div>
  );
}
