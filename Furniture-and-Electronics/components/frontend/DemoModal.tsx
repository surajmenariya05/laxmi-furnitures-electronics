"use client";

import { useState } from 'react';
import { X, CheckCircle2 } from 'lucide-react';

export interface DemoModalProps {
  isOpen: boolean;
  onClose: () => void;
  onSuccess?: () => void;
}

export default function DemoModal({ isOpen, onClose, onSuccess }: DemoModalProps) {
  const [email, setEmail] = useState('');
  const [institution, setInstitution] = useState('');
  const [vaultType, setVaultType] = useState('Smart Vaults');
  const [isSubmitted, setIsSubmitted] = useState(false);

  if (!isOpen) return null;

  const handleSubmit = (e: React.FormEvent) => {
    e.preventDefault();
    if (!email) return;
    setIsSubmitted(true);
    setTimeout(() => {
      setIsSubmitted(false);
      onClose();
      setEmail('');
      setInstitution('');
      onSuccess?.();
    }, 1200);
  };

  return (
    <div
      className="fixed inset-0 z-50 flex items-center justify-center p-4 bg-black/40 backdrop-blur-sm animate-in fade-in duration-200"
      onClick={onClose}
    >
      <div
        onClick={(e) => e.stopPropagation()}
        className="w-full max-w-md bg-white/95 backdrop-blur-2xl rounded-3xl p-6 sm:p-8 shadow-2xl border border-white/60 text-slate-800 relative animate-in zoom-in-95 duration-200"
      >
        <button
          type="button"
          onClick={onClose}
          className="absolute top-5 right-5 p-1.5 rounded-full hover:bg-slate-100 text-slate-500 transition-colors cursor-pointer"
          aria-label="Close demo modal"
        >
          <X className="w-5 h-5" />
        </button>

        <div className="flex items-center gap-2 text-[rgba(30,50,90,0.9)] mb-1">
          <div className="w-2.5 h-2.5 rounded-full bg-[rgba(30,50,90,0.8)]" />
          <span className="text-xs uppercase tracking-wider font-semibold">Institutional Access</span>
        </div>

        <h2 className="text-2xl font-medium text-slate-900 mb-2">Book a Platform Demo</h2>
        <p className="text-sm text-slate-600 mb-6">
          Experience real-time liquidity streams, automated NFT collateralization, and zero-slippage smart vaults.
        </p>

        {isSubmitted ? (
          <div className="py-8 flex flex-col items-center text-center">
            <CheckCircle2 className="w-12 h-12 text-emerald-600 mb-3" />
            <h3 className="text-lg font-medium text-slate-900">Request Confirmed</h3>
            <p className="text-sm text-slate-500 mt-1">Preparing your sandbox credentials...</p>
          </div>
        ) : (
          <form onSubmit={handleSubmit} className="space-y-4">
            <div>
              <label htmlFor="demo-email" className="block text-xs font-medium text-slate-700 mb-1">
                Work Email
              </label>
              <input
                id="demo-email"
                type="email"
                required
                value={email}
                onChange={(e) => setEmail(e.target.value)}
                placeholder="analyst@fund.xyz"
                className="w-full px-4 py-2.5 rounded-xl border border-slate-200 bg-white/70 focus:bg-white focus:outline-none focus:ring-2 focus:ring-[rgba(30,50,90,0.4)] text-sm"
              />
            </div>

            <div>
              <label htmlFor="demo-institution" className="block text-xs font-medium text-slate-700 mb-1">
                Fund / Institution Name
              </label>
              <input
                id="demo-institution"
                type="text"
                value={institution}
                onChange={(e) => setInstitution(e.target.value)}
                placeholder="Apex Capital Management"
                className="w-full px-4 py-2.5 rounded-xl border border-slate-200 bg-white/70 focus:bg-white focus:outline-none focus:ring-2 focus:ring-[rgba(30,50,90,0.4)] text-sm"
              />
            </div>

            <div>
              <label htmlFor="demo-vault" className="block text-xs font-medium text-slate-700 mb-1">
                Primary Interest
              </label>
              <select
                id="demo-vault"
                value={vaultType}
                onChange={(e) => setVaultType(e.target.value)}
                className="w-full px-4 py-2.5 rounded-xl border border-slate-200 bg-white/70 focus:bg-white focus:outline-none focus:ring-2 focus:ring-[rgba(30,50,90,0.4)] text-sm"
              >
                <option value="Smart Vaults">Smart Vaults & Liquid Yield</option>
                <option value="NFT Collateral">NFT & Rigid Holdings Staking</option>
                <option value="SDK API">Developer SDK & Smart Contracts</option>
                <option value="Governance">DAO Treasury Management</option>
              </select>
            </div>

            <button
              type="submit"
              className="w-full mt-2 py-3 px-5 rounded-full bg-[rgba(30,50,90,0.9)] hover:bg-[rgba(30,50,90,1)] text-white font-medium text-sm transition-all shadow-md shadow-[rgba(30,50,90,0.2)] cursor-pointer"
            >
              Schedule Walkthrough
            </button>
          </form>
        )}
      </div>
    </div>
  );
}
