"use client";

import { useState } from 'react';
import { Phone, Mail, MapPin, Clock, CheckCircle2, MessageSquare } from 'lucide-react';
import CurvedSectionEdge from '@/components/frontend/common/CurvedSectionEdge';

export default function ContactSection() {
  const [name, setName] = useState('');
  const [phone, setPhone] = useState('');
  const [interest, setInterest] = useState('Full Home Furnishing');
  const [isSent, setIsSent] = useState(false);

  const handleSubmit = (e: React.FormEvent) => {
    e.preventDefault();
    if (!phone) return;
    setIsSent(true);
    setTimeout(() => {
      setIsSent(false);
      setName('');
      setPhone('');
    }, 4000);
  };

  return (
    <div className="w-full relative bg-[#FAF8F5]">
      {/* Scroll-Driven Organic Curved Edge: replaces hard line with an architectural arch capped at 54px */}
      <CurvedSectionEdge
        fillColor="#151210"
        backgroundColor="transparent"
        position="top"
        maxCurveHeight={54}
      />

      <section
        id="contact"
        className="w-full bg-[#151210] text-[#E8E2D9] pt-8 md:pt-14 pb-20 md:pb-28 px-6 md:px-12 relative z-10 scroll-mt-20"
      >
      <div className="max-w-[1536px] mx-auto grid grid-cols-1 lg:grid-cols-12 gap-12 items-start">
        {/* Left Column: Contact Details */}
        <div className="lg:col-span-5 space-y-6">
          <span className="text-xs font-mono uppercase tracking-[0.25em] text-[#C9A982]">
            Connect With Showroom
          </span>
          <h2 className="text-3xl sm:text-4xl md:text-5xl font-light text-white tracking-tight">
            VISIT THE <br />
            <span className="italic font-serif text-[#E3DAC9]">EXPERIENCE CENTER.</span>
          </h2>

          <p className="text-xs sm:text-sm text-[#A89D90] font-light leading-relaxed">
            Experience the tactile finishes and acoustic performance in person. Our design consultants are on hand to create bespoke architectural floor plans and 3D mockups.
          </p>

          <div className="space-y-4 pt-4 border-t border-[#29221D]">
            <a
              href="tel:+919876543210"
              className="flex items-center gap-3 p-3.5 rounded-2xl bg-[#1C1816] border border-[#302721] hover:border-[#C9A982] transition-colors group"
            >
              <div className="w-10 h-10 rounded-xl bg-[#26201B] flex items-center justify-center text-[#C9A982] group-hover:bg-[#C9A982] group-hover:text-black transition-colors">
                <Phone className="w-5 h-5" />
              </div>
              <div>
                <span className="text-[10px] uppercase font-mono text-[#8C8072] block">Direct Telephone</span>
                <span className="text-sm font-medium text-white">+91 98765 43210</span>
              </div>
            </a>

            <div className="flex items-center gap-3 p-3.5 rounded-2xl bg-[#1C1816] border border-[#302721]">
              <div className="w-10 h-10 rounded-xl bg-[#26201B] flex items-center justify-center text-[#C9A982]">
                <MapPin className="w-5 h-5" />
              </div>
              <div>
                <span className="text-[10px] uppercase font-mono text-[#8C8072] block">Flagship Showroom</span>
                <span className="text-sm font-medium text-white">Laxmi Grand Pavilion, Design District</span>
              </div>
            </div>

            <div className="flex items-center gap-3 p-3.5 rounded-2xl bg-[#1C1816] border border-[#302721]">
              <div className="w-10 h-10 rounded-xl bg-[#26201B] flex items-center justify-center text-[#C9A982]">
                <Clock className="w-5 h-5" />
              </div>
              <div>
                <span className="text-[10px] uppercase font-mono text-[#8C8072] block">Showroom Hours</span>
                <span className="text-sm font-medium text-white">Daily 10:00 AM – 9:00 PM IST</span>
              </div>
            </div>
          </div>
        </div>

        {/* Right Column: Book Consultation Form */}
        <div className="lg:col-span-7 bg-[#1A1614] border border-[#332A23] rounded-3xl p-6 sm:p-10 shadow-2xl">
          <div className="flex items-center gap-2 text-xs font-mono uppercase tracking-widest text-[#C9A982] mb-2">
            <MessageSquare className="w-4 h-4" />
            <span>Consultation Scheduling</span>
          </div>

          <h3 className="text-2xl font-light text-white mb-2">Book an Interior Consultation</h3>
          <p className="text-xs text-[#9E9387] mb-6">
            Leave your contact details and a senior Laxmi consultant will coordinate your showroom tour or home visit.
          </p>

          {isSent ? (
            <div className="py-12 text-center bg-[#211C19] rounded-2xl border border-[#3D322B]">
              <CheckCircle2 className="w-12 h-12 text-emerald-500 mx-auto mb-3" />
              <h4 className="text-base font-medium text-white">Consultation Requested</h4>
              <p className="text-xs text-[#9E9387] mt-1">
                Our design desk will reach out within 2 hours.
              </p>
            </div>
          ) : (
            <form onSubmit={handleSubmit} className="space-y-4">
              <div>
                <label htmlFor="contact-name" className="block text-xs font-medium text-[#A69B8D] mb-1.5">
                  Full Name
                </label>
                <input
                  id="contact-name"
                  type="text"
                  required
                  value={name}
                  onChange={(e) => setName(e.target.value)}
                  placeholder="e.g. Vikram Malhotra"
                  className="w-full px-4 py-3 rounded-xl bg-[#241E1A] border border-[#3B3128] text-sm text-white placeholder-[#6E645A] focus:outline-none focus:border-[#C9A982]"
                />
              </div>

              <div>
                <label htmlFor="contact-phone" className="block text-xs font-medium text-[#A69B8D] mb-1.5">
                  Phone / WhatsApp Number
                </label>
                <input
                  id="contact-phone"
                  type="tel"
                  required
                  value={phone}
                  onChange={(e) => setPhone(e.target.value)}
                  placeholder="+91 98765 43210"
                  className="w-full px-4 py-3 rounded-xl bg-[#241E1A] border border-[#3B3128] text-sm text-white placeholder-[#6E645A] focus:outline-none focus:border-[#C9A982]"
                />
              </div>

              <div>
                <label htmlFor="contact-interest" className="block text-xs font-medium text-[#A69B8D] mb-1.5">
                  Requirement Scope
                </label>
                <select
                  id="contact-interest"
                  value={interest}
                  onChange={(e) => setInterest(e.target.value)}
                  className="w-full px-4 py-3 rounded-xl bg-[#241E1A] border border-[#3B3128] text-sm text-white focus:outline-none focus:border-[#C9A982]"
                >
                  <option value="Full Home Furnishing">Full Home Furnishing & Electronics</option>
                  <option value="Living & Dining">Living & Dining Room Architecture</option>
                  <option value="Bedroom Sanctuary">Bedroom Platform & Textiles</option>
                  <option value="Acoustic Audio & Cinema">Acoustic Audio & Home Cinema</option>
                  <option value="Commercial Workspace">Commercial Workspace & Studio</option>
                </select>
              </div>

              <button
                type="submit"
                className="w-full py-3.5 rounded-full bg-[#E3DAC9] hover:bg-white text-[#141210] font-medium text-xs md:text-sm tracking-widest uppercase transition-all shadow-lg cursor-pointer mt-2"
              >
                Request In-Person Consultation
              </button>
            </form>
          )}
        </div>
      </div>
    </section>
  </div>
  );
}
