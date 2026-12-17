"use client";

import { ReactNode, useEffect, useRef } from "react";
import { gsap } from "@/lib/frontend/gsap";

interface CornerPeelTransitionProps {
  id?: string;
  isPeeling: boolean;
  duration?: number;
  onComplete?: () => void;
  children: ReactNode;
}

function buildRevealClipPath(d: number): string {
  if (d <= 0) return "polygon(0% 0%, 100% 0%, 100% 100%, 0% 100%)";
  if (d < 100) return `polygon(${d}% 0%, 100% 0%, 100% 100%, 0% 100%, 0% ${d}%)`;
  if (d < 200) {
    const o = d - 100;
    return `polygon(100% ${o}%, 100% 100%, ${o}% 100%)`;
  }
  return "polygon(100% 100%, 100% 100%, 100% 100%)";
}

function buildFlapClipPath(d: number): string {
  if (d <= 0 || d >= 200) return "polygon(0% 0%, 0% 0%, 0% 0%)";
  if (d <= 100) {
    // Classic folded top-left corner triangle: crease (d,0)-(0,d), folded tip at (d,d)
    return `polygon(${d}% 0%, ${d}% ${d}%, 0% ${d}%)`;
  }
  // Beyond midpoint: folded corner sweeps cleanly off the bottom-right edge
  const o = d - 100;
  return `polygon(100% ${o}%, 100% 100%, ${o}% 100%)`;
}

export default function CornerPeelTransition({
  id,
  isPeeling,
  duration = 1.0,
  onComplete,
  children,
}: CornerPeelTransitionProps) {
  const contentRef = useRef<HTMLDivElement>(null);
  const flapRef = useRef<HTMLDivElement>(null);
  const onCompleteRef = useRef(onComplete);

  useEffect(() => {
    onCompleteRef.current = onComplete;
  }, [onComplete]);

  useEffect(() => {
    if (!isPeeling) return;

    const state = { progress: 0 };
    const tween = gsap.to(state, {
      progress: 1,
      duration,
      ease: "power2.inOut",
      onUpdate: () => {
        const d = state.progress * 200;
        if (contentRef.current) {
          contentRef.current.style.clipPath = buildRevealClipPath(d);
        }
        if (flapRef.current) {
          flapRef.current.style.clipPath = buildFlapClipPath(d);
          flapRef.current.style.opacity = d > 100 ? String(Math.max(0, 1 - (d - 100) / 85)) : "1";
        }
      },
      onComplete: () => {
        onCompleteRef.current?.();
      },
    });

    return () => {
      tween.kill();
    };
  }, [isPeeling, duration]);

  return (
    <div
      id={id}
      className={`fixed inset-0 z-[100] ${
        isPeeling ? "pointer-events-none" : "pointer-events-auto"
      }`}
    >
      {/* Main Intro Layer peeled diagonally from top-left (0,0) -> bottom-right (100,100) */}
      <div
        ref={contentRef}
        className="absolute inset-0 w-full h-full will-change-[clip-path]"
        style={{ clipPath: "polygon(0% 0%, 100% 0%, 100% 100%, 0% 100%)" }}
      >
        {children}
      </div>

      {/* Physical Curled Corner Flap with metallic/matte paper sheen & drop shadow */}
      {isPeeling && (
        <div
          className="absolute inset-0 pointer-events-none z-10"
          style={{ filter: "drop-shadow(10px 12px 18px rgba(0, 0, 0, 0.45))" }}
          aria-hidden="true"
        >
          <div
            ref={flapRef}
            className="w-full h-full will-change-[clip-path]"
            style={{
              clipPath: "polygon(0% 0%, 0% 0%, 0% 0%)",
              background:
                "linear-gradient(135deg, rgba(22,27,32,0.96) 0%, rgba(227,218,201,0.92) 52%, rgba(255,255,255,0.98) 100%)",
            }}
          />
        </div>
      )}
    </div>
  );
}
