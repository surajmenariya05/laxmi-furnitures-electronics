"use client";

import React, { useEffect } from "react";
import {
  AnimatePresence,
  LazyMotion,
  domAnimation,
  m,
  useReducedMotion,
} from "framer-motion";
import { X } from "lucide-react";
import Sidebar from "@/components/dashboard/Sidebar";

interface MobileSidebarDrawerProps {
  isOpen: boolean;
  onClose: () => void;
  isOwner: boolean;
}

/**
 * Curved, 3D-hinged mobile navigation drawer wrapping the shared Sidebar component.
 */
export default function MobileSidebarDrawer({
  isOpen,
  onClose,
  isOwner,
}: MobileSidebarDrawerProps) {
  const prefersReducedMotion = useReducedMotion();

  useEffect(() => {
    if (!isOpen) return;
    function onKeyDown(event: KeyboardEvent) {
      if (event.key === "Escape") onClose();
    }
    window.addEventListener("keydown", onKeyDown);
    return () => window.removeEventListener("keydown", onKeyDown);
  }, [isOpen, onClose]);

  return (
    <LazyMotion features={domAnimation}>
      <AnimatePresence>
        {isOpen && (
          <div className="fixed inset-0 z-50 lg:hidden">
            {/* Backdrop Scrim */}
            <m.button
              key="mobile-sidebar-scrim"
              type="button"
              aria-label="Close navigation menu"
              onClick={onClose}
              initial={{ opacity: 0 }}
              animate={{ opacity: 1 }}
              exit={{ opacity: 0 }}
              transition={{
                duration: prefersReducedMotion ? 0.01 : 0.3,
                ease: "easeOut",
              }}
              className="fixed inset-0 w-full border-0 bg-[#03080E]/55 cursor-pointer"
            />

            {/* Hinged 3D Curved Drawer */}
            <m.div
              key="mobile-sidebar-drawer"
              role="dialog"
              aria-modal="true"
              aria-label="Mobile navigation"
              style={{
                transformPerspective: 900,
                transformOrigin: "left center",
                transformStyle: "preserve-3d",
                willChange: "transform, opacity, border-radius",
                contain: "layout paint",
                backfaceVisibility: "hidden",
              }}
              initial={{
                x: prefersReducedMotion ? "-100%" : "-108%",
                rotateY: prefersReducedMotion ? 0 : -18,
                opacity: prefersReducedMotion ? 1 : 0.84,
                borderTopRightRadius: prefersReducedMotion ? "0%" : "48%",
                borderBottomRightRadius: prefersReducedMotion ? "0%" : "48%",
              }}
              animate={{
                x: 0,
                rotateY: 0,
                opacity: 1,
                borderTopRightRadius: "0%",
                borderBottomRightRadius: "0%",
              }}
              exit={{
                x: prefersReducedMotion ? "-100%" : "-108%",
                rotateY: prefersReducedMotion ? 0 : -18,
                opacity: prefersReducedMotion ? 1 : 0.84,
                borderTopRightRadius: prefersReducedMotion ? "0%" : "48%",
                borderBottomRightRadius: prefersReducedMotion ? "0%" : "48%",
              }}
              transition={
                prefersReducedMotion
                  ? { duration: 0.01 }
                  : {
                      x: { type: "spring", stiffness: 280, damping: 28, mass: 0.82 },
                      rotateY: {
                        type: "spring",
                        stiffness: 220,
                        damping: 26,
                        mass: 0.82,
                      },
                      borderTopRightRadius: {
                        type: "spring",
                        stiffness: 190,
                        damping: 25,
                      },
                      borderBottomRightRadius: {
                        type: "spring",
                        stiffness: 190,
                        damping: 25,
                      },
                      opacity: { duration: 0.22, ease: "easeOut" },
                    }
              }
              className="fixed inset-y-0 left-0 z-50 flex w-[min(286px,82vw)] overflow-hidden bg-[#0B1421] shadow-[18px_0_50px_rgba(3,8,14,0.35)]"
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
                  aria-label="Close navigation menu"
                  className="absolute top-4 right-3 z-30 grid h-8 w-8 place-items-center rounded-lg border border-white/[0.06] bg-white/[0.09] text-slate-300 transition-[background,transform] duration-150 hover:rotate-90 hover:bg-white/[0.16] hover:text-white active:scale-95"
                >
                  <X className="h-4 w-4" />
                </button>
              </div>
            </m.div>
          </div>
        )}
      </AnimatePresence>
    </LazyMotion>
  );
}
