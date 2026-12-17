"use client";

import { useCallback, useEffect, useRef, useState, useSyncExternalStore } from "react";
import { useLenis } from "lenis/react";
import CornerPeelTransition from "@/components/frontend/common/CornerPeelTransition";

const INTRO_STORAGE_KEY = "laxmi_intro_played";
const INTRO_VIDEO_SRC = "/videos/Intro.mp4";
const SAFETY_TIMEOUT_MS = 14000;

type IntroPhase = "playing" | "exiting" | "done";

const subscribeNoop = () => () => {};

function getClientShouldPlay(): boolean {
  if (typeof window === "undefined") return false;
  const reducedMotion = window.matchMedia("(prefers-reduced-motion: reduce)").matches;
  const alreadyPlayed = sessionStorage.getItem(INTRO_STORAGE_KEY) === "1";
  return !reducedMotion && !alreadyPlayed;
}

function setGlobalIntroState(active: boolean) {
  if (typeof window === "undefined") return;
  (window as unknown as { __laxmiIntroActive?: boolean }).__laxmiIntroActive = active;
  window.dispatchEvent(new CustomEvent("laxmi-intro-state", { detail: { active } }));
}

export default function IntroOverlay() {
  const lenis = useLenis();
  const videoRef = useRef<HTMLVideoElement>(null);
  const spinnerRef = useRef<HTMLDivElement>(null);
  // Render cover during SSR (server snapshot = true) so Hero never flashes before hydration
  const canPlayIntro = useSyncExternalStore(subscribeNoop, getClientShouldPlay, () => true);
  const [phase, setPhase] = useState<IntroPhase>("playing");

  const hideSpinner = useCallback(() => {
    if (spinnerRef.current) {
      spinnerRef.current.style.display = "none";
    }
  }, []);

  const beginExit = useCallback(() => {
    setPhase((prev) => {
      if (prev !== "playing") return prev;
      // Freeze intro video on its last frame so GPU isn't decoding video during peel
      videoRef.current?.pause();
      return "exiting";
    });
  }, []);

  const handlePeelComplete = useCallback(() => {
    if (typeof window !== "undefined") {
      sessionStorage.setItem(INTRO_STORAGE_KEY, "1");
    }
    setGlobalIntroState(false);
    lenis?.start();
    setPhase("done");
  }, [lenis]);

  // Sync global intro state while intro is active
  useEffect(() => {
    if (!canPlayIntro || phase === "done") {
      setGlobalIntroState(false);
      return;
    }
    if (phase === "playing") {
      setGlobalIntroState(true);
    }
  }, [canPlayIntro, phase]);

  // Lock Lenis scroll while intro plays and resume on exit
  useEffect(() => {
    if (!lenis || !canPlayIntro) return;
    if (phase === "playing") {
      lenis.stop();
    } else if (phase === "exiting" || phase === "done") {
      lenis.start();
    }
  }, [lenis, canPlayIntro, phase]);

  // Safety fallback in case autoplay is stalled or blocked by browser policy
  useEffect(() => {
    if (!canPlayIntro || phase !== "playing") return;

    const video = videoRef.current;
    if (video) {
      if (video.readyState >= 2) {
        hideSpinner();
      }
      video.play().catch(() => {
        beginExit();
      });
    }

    const timer = window.setTimeout(() => {
      beginExit();
    }, SAFETY_TIMEOUT_MS);

    return () => window.clearTimeout(timer);
  }, [canPlayIntro, phase, beginExit, hideSpinner]);

  if (!canPlayIntro || phase === "done") return null;

  return (
    <CornerPeelTransition
      id="intro-overlay"
      isPeeling={phase === "exiting"}
      duration={1.05}
      onComplete={handlePeelComplete}
    >
      <div className="relative w-full h-full overflow-hidden bg-[#14191D]">
        {phase === "playing" && (
          <div
            ref={spinnerRef}
            className="absolute inset-0 z-10 flex flex-col items-center justify-center gap-3 bg-[#14191D] text-[#E3DAC9] pointer-events-none"
          >
            <div className="w-8 h-8 rounded-full border-2 border-[#C9A982]/30 border-t-[#C9A982] animate-spin" />
            <span className="text-[11px] font-mono uppercase tracking-[0.24em] text-[#C9A982]">
              Laxmi Furnitures &amp; Electronics
            </span>
          </div>
        )}

        <video
          ref={videoRef}
          src={INTRO_VIDEO_SRC}
          autoPlay
          muted
          playsInline
          preload="auto"
          onLoadedData={hideSpinner}
          onCanPlay={hideSpinner}
          onPlaying={hideSpinner}
          onEnded={beginExit}
          onError={beginExit}
          className="w-full h-full object-cover"
        />

        {phase === "playing" && (
          <button
            type="button"
            onClick={beginExit}
            className="absolute bottom-6 right-6 z-20 px-4 py-2 rounded-full bg-black/45 hover:bg-black/65 text-white/90 text-xs font-mono uppercase tracking-[0.18em] border border-white/20 backdrop-blur-sm transition-colors cursor-pointer"
          >
            Skip Intro
          </button>
        )}
      </div>
    </CornerPeelTransition>
  );
}
