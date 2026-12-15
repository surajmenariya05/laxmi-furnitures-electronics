"use client";

import { X, BookOpen, Layers, ShieldCheck } from 'lucide-react';

export interface DocsModalProps {
  isOpen: boolean;
  onClose: () => void;
  onOpenPortal?: () => void;
}

export default function DocsModal({ isOpen, onClose, onOpenPortal }: DocsModalProps) {
  if (!isOpen) return null;

  return (
    <div
      className="fixed inset-0 z-50 flex items-center justify-center p-4 bg-black/40 backdrop-blur-sm animate-in fade-in duration-200"
      onClick={onClose}
    >
      <div
        onClick={(e) => e.stopPropagation()}
        className="w-full max-w-lg bg-white/95 backdrop-blur-2xl rounded-3xl p-6 sm:p-8 shadow-2xl border border-white/60 text-slate-800 relative animate-in zoom-in-95 duration-200"
      >
        <button
          type="button"
          onClick={onClose}
          className="absolute top-5 right-5 p-1.5 rounded-full hover:bg-slate-100 text-slate-500 transition-colors cursor-pointer"
          aria-label="Close docs modal"
        >
          <X className="w-5 h-5" />
        </button>

        <div className="flex items-center gap-2 text-[rgba(30,50,90,0.9)] mb-1">
          <BookOpen className="w-4 h-4" />
          <span className="text-xs uppercase tracking-wider font-semibold">Documentation & Library</span>
        </div>

        <h2 className="text-2xl font-medium text-slate-900 mb-2">RIVR Protocol Reference</h2>
        <p className="text-sm text-slate-600 mb-6">
          Explore whitepapers, contract interfaces, security auditing reports, and cross-chain streaming mechanisms.
        </p>

        <div className="space-y-3">
          <div className="p-3.5 rounded-2xl bg-slate-50 border border-slate-100 flex items-start gap-3 hover:bg-slate-100/80 transition-colors cursor-pointer">
            <Layers className="w-5 h-5 text-[rgba(30,50,90,0.8)] mt-0.5" />
            <div>
              <h4 className="text-sm font-medium text-slate-900">Architecture & Stream Routing</h4>
              <p className="text-xs text-slate-500 mt-0.5">
                Deep dive into continuous flow state machines and instant liquidation protection.
              </p>
            </div>
          </div>

          <div className="p-3.5 rounded-2xl bg-slate-50 border border-slate-100 flex items-start gap-3 hover:bg-slate-100/80 transition-colors cursor-pointer">
            <ShieldCheck className="w-5 h-5 text-emerald-600 mt-0.5" />
            <div>
              <h4 className="text-sm font-medium text-slate-900">Audits & Formal Verification</h4>
              <p className="text-xs text-slate-500 mt-0.5">
                Security verification by OpenZeppelin, CertiK, and Trail of Bits with zero critical findings.
              </p>
            </div>
          </div>
        </div>

        <div className="mt-6 pt-4 border-t border-slate-100 flex items-center justify-between">
          <span className="text-xs text-slate-500">Version 2.4.0 (Mainnet Beta)</span>
          <button
            type="button"
            onClick={() => {
              onClose();
              onOpenPortal?.();
            }}
            className="px-4 py-2 rounded-full bg-[rgba(30,50,90,0.85)] hover:bg-[rgba(30,50,90,1)] text-white text-xs font-medium transition-colors cursor-pointer"
          >
            Open Developer Portal
          </button>
        </div>
      </div>
    </div>
  );
}
