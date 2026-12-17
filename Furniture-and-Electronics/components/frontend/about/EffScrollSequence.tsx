"use client";

import { useCallback, useEffect, useRef, useState } from "react";
import { useGSAP } from "@gsap/react";
import { ScrollTrigger } from "@/lib/frontend/gsap";

// ============================================================================
// Sequence Configuration Constants
// ============================================================================
const FRAME_COUNT = 120;
const FRAME_DIR = "/eff";
const SECTION_HEIGHT = "800vh";

const getFrameSrc = (index: number) => `${FRAME_DIR}/${index + 1}.webp`;

interface StoryChapter {
  indexLabel: string;
  eyebrow: string;
  title: string;
  description: string;
  highlights: string[];
  side: "left" | "right";
  range: [number, number];
}

const STORY_CHAPTERS: StoryChapter[] = [
  {
    indexLabel: "01",
    eyebrow: "About Our Brand",
    title: "Sculpted Living Spaces",
    description:
      "At Laxmi Furnitures & Electronics, design is a quiet dialogue between architectural joinery and everyday comfort—built to elevate modern homes.",
    highlights: ["Solid Certified Hardwoods", "Hand-Finished Ergonomics"],
    side: "left",
    range: [0.01, 0.34],
  },
  {
    indexLabel: "02",
    eyebrow: "Smart Living & Display",
    title: "Precision Home Electronics",
    description:
      "Seamless cinema displays, balanced room acoustics, and intelligent appliances curated to blend effortlessly into warm interior architecture.",
    highlights: ["Reference OLED & Audio", "Connected Living Integration"],
    side: "right",
    range: [0.35, 0.67],
  },
  {
    indexLabel: "03",
    eyebrow: "Sanctuary & Craft",
    title: "Designed for Lasting Comfort",
    description:
      "From restful bedroom sanctuaries to refined living suites, every piece pairs tactile materials with enduring proportions.",
    highlights: ["Tailored Upholstery & Stone", "Built for Generations"],
    side: "left",
    range: [0.68, 0.99],
  },
];

function computeChapterOpacity(progress: number, [start, end]: [number, number]): number {
  const fade = 0.04;
  if (progress < start || progress > end) return 0;
  if (progress < start + fade) return (progress - start) / fade;
  if (progress > end - fade) return (end - progress) / fade;
  return 1;
}

type DecodedFrame = ImageBitmap | HTMLImageElement;

export default function EffScrollSequence() {
  const sectionRef = useRef<HTMLElement>(null);
  const canvasRef = useRef<HTMLCanvasElement>(null);
  const framesRef = useRef<(DecodedFrame | null)[]>(new Array(FRAME_COUNT).fill(null));
  const currentFrameRef = useRef<number>(0);
  const rafDrawRef = useRef<number>(0);
  const chapterRefs = useRef<(HTMLDivElement | null)[]>([]);
  const progressBarRef = useRef<HTMLDivElement>(null);

  const [loadedCount, setLoadedCount] = useState(0);
  const [isReady, setIsReady] = useState(false);

  // Draw a pre-decoded frame centered with "cover" behavior (alpha: false avoids clearRect)
  const drawFrame = useCallback((frameIndex: number) => {
    const canvas = canvasRef.current;
    if (!canvas) return;
    const ctx = canvas.getContext("2d", { alpha: false });
    if (!ctx) return;

    const frame = framesRef.current[frameIndex];
    if (!frame) return;

    const iw = frame instanceof ImageBitmap ? frame.width : frame.naturalWidth;
    const ih = frame instanceof ImageBitmap ? frame.height : frame.naturalHeight;
    if (!iw || !ih) return;

    const cw = canvas.width;
    const ch = canvas.height;
    const scale = Math.max(cw / iw, ch / ih);
    const drawW = iw * scale;
    const drawH = ih * scale;
    const dx = (cw - drawW) / 2;
    const dy = (ch - drawH) / 2;

    ctx.drawImage(frame, dx, dy, drawW, drawH);
  }, []);

  // Preload & pre-decode all 120 frames (wait until intro finishes so Intro.mp4 gets full bandwidth)
  useEffect(() => {
    let isCancelled = false;
    let started = false;
    let completed = 0;

    const loadFrame = (index: number) => {
      const img = new Image();
      img.decoding = "async";
      img.src = getFrameSrc(index);

      const finish = (decoded: DecodedFrame | null) => {
        if (isCancelled) {
          if (decoded instanceof ImageBitmap) decoded.close();
          return;
        }
        framesRef.current[index] = decoded;
        completed += 1;
        setLoadedCount(completed);

        if (index === currentFrameRef.current && decoded) {
          drawFrame(index);
        }
        if (completed >= FRAME_COUNT) {
          setIsReady(true);
        }
      };

      img.onload = () => {
        if (typeof createImageBitmap === "function") {
          createImageBitmap(img)
            .then((bitmap) => finish(bitmap))
            .catch(() => finish(img));
        } else {
          finish(img);
        }
      };
      img.onerror = () => finish(null);
    };

    const startPreload = () => {
      if (started || isCancelled) return;
      started = true;
      for (let i = 0; i < FRAME_COUNT; i += 1) {
        loadFrame(i);
      }
    };

    const introActive = Boolean(
      (window as unknown as { __laxmiIntroActive?: boolean }).__laxmiIntroActive
    );
    if (!introActive) {
      startPreload();
    }

    const handleIntroState = (e: Event) => {
      const active = (e as CustomEvent<{ active?: boolean }>).detail?.active;
      if (!active) startPreload();
    };
    window.addEventListener("laxmi-intro-state", handleIntroState);

    const framesSnapshot = framesRef.current;
    return () => {
      isCancelled = true;
      window.removeEventListener("laxmi-intro-state", handleIntroState);
      framesSnapshot.forEach((f) => {
        if (f instanceof ImageBitmap) f.close();
      });
    };
  }, [drawFrame]);

  // Keep canvas sized to client dimensions * DPR (capped at 1.25 for fast 60fps fill rate)
  useEffect(() => {
    const syncCanvasSize = () => {
      const canvas = canvasRef.current;
      if (!canvas) return;
      const dpr = Math.min(window.devicePixelRatio || 1, 1.25);
      const width = Math.max(1, Math.floor(canvas.clientWidth * dpr));
      const height = Math.max(1, Math.floor(canvas.clientHeight * dpr));
      if (canvas.width !== width || canvas.height !== height) {
        canvas.width = width;
        canvas.height = height;
      }
      drawFrame(currentFrameRef.current);
    };

    syncCanvasSize();
    window.addEventListener("resize", syncCanvasSize);
    return () => {
      window.removeEventListener("resize", syncCanvasSize);
      if (rafDrawRef.current) {
        window.cancelAnimationFrame(rafDrawRef.current);
      }
    };
  }, [drawFrame]);

  // Drive frame index & chapter overlays 1:1 with Lenis-synced ScrollTrigger (no double lerp)
  useGSAP(
    () => {
      const section = sectionRef.current;
      if (!section) return;

      const updateVisuals = (progress: number) => {
        const clamped = Math.min(1, Math.max(0, progress));
        const nextIndex = Math.round(clamped * (FRAME_COUNT - 1));

        if (nextIndex !== currentFrameRef.current) {
          currentFrameRef.current = nextIndex;
          if (rafDrawRef.current) {
            window.cancelAnimationFrame(rafDrawRef.current);
          }
          rafDrawRef.current = window.requestAnimationFrame(() => {
            drawFrame(nextIndex);
          });
        }

        STORY_CHAPTERS.forEach((chapter, idx) => {
          const el = chapterRefs.current[idx];
          if (!el) return;
          const opacity = computeChapterOpacity(clamped, chapter.range);
          el.style.opacity = String(opacity);
          el.style.transform = `translate3d(0, ${(1 - opacity) * 16}px, 0)`;
        });

        if (progressBarRef.current) {
          progressBarRef.current.style.transform = `scaleX(${clamped})`;
        }
      };

      const trigger = ScrollTrigger.create({
        trigger: section,
        start: "top top",
        end: "bottom bottom",
        scrub: true,
        onUpdate: (self) => updateVisuals(self.progress),
      });

      updateVisuals(trigger.progress);

      return () => {
        trigger.kill();
        if (rafDrawRef.current) {
          window.cancelAnimationFrame(rafDrawRef.current);
          rafDrawRef.current = 0;
        }
      };
    },
    { scope: sectionRef }
  );

  const loadPercent = Math.min(100, Math.round((loadedCount / FRAME_COUNT) * 100));

  return (
    <section
      id="about"
      ref={sectionRef}
      className="relative w-full bg-[#14191D] text-[#F4F2EE] scroll-mt-20"
      style={{ height: SECTION_HEIGHT }}
    >
      <div className="sticky top-0 h-screen w-full overflow-hidden">
        {/* Full-bleed Canvas Sequence */}
        <canvas
          ref={canvasRef}
          className="absolute inset-0 w-full h-full block"
          aria-label="Laxmi Furnitures and Electronics craftsmanship showcase"
        />

        {/* Subtle Dual-Edge Gradient Scrim for Crisp Left & Right Readability */}
        <div
          aria-hidden="true"
          className="absolute inset-0 pointer-events-none bg-gradient-to-r from-[#14191D]/85 via-[#14191D]/20 to-[#14191D]/80"
        />

        {/* Subtle Loading Indicator until all 120 frames finish preloading */}
        {!isReady && (
          <div className="absolute bottom-8 right-8 z-30 px-4 py-2 rounded-full bg-black/55 border border-white/15 text-xs font-mono tracking-widest text-[#E3DAC9] pointer-events-none">
            LOADING SHOWCASE · {loadPercent}%
          </div>
        )}

        {/* Synchronized Alternating Left / Right Editorial Chapters */}
        <div className="relative z-20 h-full max-w-[1536px] mx-auto px-6 sm:px-10 md:px-16 flex items-center pointer-events-none">
          <div className="relative w-full min-h-[280px] flex items-center">
            {STORY_CHAPTERS.map((chapter, idx) => {
              const isRight = chapter.side === "right";
              return (
                <div
                  key={chapter.indexLabel}
                  ref={(el) => {
                    chapterRefs.current[idx] = el;
                  }}
                  style={{ opacity: idx === 0 ? 1 : 0 }}
                  className={`absolute inset-x-0 flex ${
                    isRight ? "justify-end" : "justify-start"
                  } will-change-transform`}
                >
                  <div
                    className={`w-full max-w-xl space-y-5 flex flex-col ${
                      isRight ? "items-end text-right" : "items-start text-left"
                    }`}
                  >
                    <div className="inline-flex items-center gap-2.5 text-xs font-mono uppercase tracking-[0.22em] text-[#C9A982]">
                      <span className="w-2 h-2 rounded-full bg-[#C9A982]" />
                      <span>
                        {chapter.indexLabel} · {chapter.eyebrow}
                      </span>
                    </div>

                    <h2 className="text-3xl sm:text-5xl lg:text-6xl font-light text-white tracking-tight leading-[1.08]">
                      {chapter.title}
                    </h2>

                    <p className="text-sm sm:text-base md:text-lg text-[#D7D2CA] font-light leading-relaxed max-w-lg">
                      {chapter.description}
                    </p>

                    <div
                      className={`pt-2 flex flex-wrap items-center gap-3 text-xs font-medium text-[#EFECE6] ${
                        isRight ? "justify-end" : "justify-start"
                      }`}
                    >
                      {chapter.highlights.map((tag) => (
                        <span
                          key={tag}
                          className="px-3.5 py-1.5 rounded-full bg-white/10 border border-white/15"
                        >
                          {tag}
                        </span>
                      ))}
                    </div>
                  </div>
                </div>
              );
            })}
          </div>
        </div>

        {/* Minimal Bottom Scroll Progress Hairline */}
        <div className="absolute bottom-6 left-6 right-6 sm:left-10 sm:right-10 md:left-16 md:right-16 z-20 pointer-events-none">
          <div className="h-[2px] w-full max-w-xs bg-white/15 rounded-full overflow-hidden">
            <div
              ref={progressBarRef}
              className="h-full w-full bg-[#C9A982] origin-left"
              style={{ transform: "scaleX(0)" }}
            />
          </div>
        </div>
      </div>
    </section>
  );
}
