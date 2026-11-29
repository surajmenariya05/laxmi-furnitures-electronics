"use client";

import React, { useEffect } from "react";
import { X } from "lucide-react";
import Sidebar from "@/components/dashboard/Sidebar";

interface MobileSidebarDrawerProps {
  isOpen: boolean;
  onClose: () => void;
  isOwner: boolean;
}

/**
 * Always-mounted, GPU-only (transform + opacity) mobile navigation drawer
 * for smooth 60fps performance on real mobile devices.
 */
export default function MobileSidebarDrawer({
  isOpen,
  onClose,
  isOwner,
}: MobileSidebarDrawerProps) {
  useEffect(() => {
    if (!isOpen) return;
    const prevOverflow = document.body.style.overflow;
    document.body.style.overflow = "hidden";

    function onKeyDown(event: KeyboardEvent) {
      if (event.key === "Escape") onClose();
    }
    window.addEventListener("keydown", onKeyDown);

    return () => {
      document.body.style.overflow = prevOverflow;
      window.removeEventListener("keydown", onKeyDown);
    };
  }, [isOpen, onClose]);

  return (
    <div
      className={`fixed inset-0 z-50 lg:hidden ${
        isOpen ? "pointer-events-auto" : "pointer-events-none"
      }`}
      aria-hidden={!isOpen}
    >
      {/* Backdrop Scrim (opacity-only, no backdrop-blur for mobile GPU smoothness) */}
      <button
        type="button"
        aria-label="Close navigation menu"
        tabIndex={isOpen ? 0 : -1}
        onClick={onClose}
        className={`fixed inset-0 w-full border-0 bg-[#03080E]/55 transition-opacity duration-250 ease-out motion-reduce:transition-none ${
          isOpen ? "opacity-100 cursor-pointer" : "opacity-0 pointer-events-none"
        }`}
      />

      {/* Always-mounted Drawer (pure translate3d, zero border-radius/blur reflow) */}
      <div
        role="dialog"
        aria-modal="true"
        aria-label="Mobile navigation"
        inert={!isOpen}
        style={{
          willChange: "transform",
          contain: "layout paint",
          backfaceVisibility: "hidden",
        }}
        className={`fixed inset-y-0 left-0 z-50 flex w-[min(286px,82vw)] overflow-hidden bg-[#0B1421] shadow-[14px_0_38px_rgba(3,8,14,0.38)] transition-transform duration-300 ease-[cubic-bezier(0.22,1,0.36,1)] motion-reduce:transition-none ${
          isOpen ? "translate-x-0" : "-translate-x-[105%]"
        }`}
      >
        <div className="relative h-full w-full">
          <Sidebar
            isOwner={isOwner}
            idPrefix="mobile"
            onPageChange={onClose}
            className="!static !h-full !w-full"
          />
          <button
            type="button"
            onClick={onClose}
            tabIndex={isOpen ? 0 : -1}
            aria-label="Close navigation menu"
            className="absolute top-4 right-3 z-30 grid h-8 w-8 place-items-center rounded-lg border border-white/[0.06] bg-white/[0.09] text-slate-300 transition-[background,transform] duration-150 hover:rotate-90 hover:bg-white/[0.16] hover:text-white active:scale-95"
          >
            <X className="h-4 w-4" />
          </button>
        </div>
      </div>
    </div>
  );
}
