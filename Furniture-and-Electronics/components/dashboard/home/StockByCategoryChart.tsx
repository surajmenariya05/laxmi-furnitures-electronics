"use client";

import { useEffect, useId, useMemo, useRef, useState, useSyncExternalStore } from "react";
import type { KeyboardEvent, PointerEvent } from "react";
import styles from "./StockByCategoryChart.module.css";

export interface RawCategoryStock {
  name: string;
  stock: number;
}

interface StockCategory {
  id: string;
  name: string;
  stockUnits: number;
  color: string;
}

interface StockByCategoryChartProps {
  data?: RawCategoryStock[];
}

const TUBE_COLORS = [
  "#5144e8",
  "#18b583",
  "#8955ed",
  "#ed9b0c",
  "#e94b4b",
  "#06a9c2",
  "#e63c8e",
];

const CHART = { width: 820, height: 350, left: 48, right: 795, top: 38, base: 304 };
const MAX_HEIGHT = CHART.base - CHART.top;

function subscribeReducedMotion(callback: () => void) {
  const query = window.matchMedia("(prefers-reduced-motion: reduce)");
  query.addEventListener("change", callback);
  return () => query.removeEventListener("change", callback);
}

function getReducedMotionSnapshot() {
  return window.matchMedia("(prefers-reduced-motion: reduce)").matches;
}

export default function StockByCategoryChart({ data = [] }: StockByCategoryChartProps) {
  const [selectedId, setSelectedId] = useState<string | null>(null);
  const [animationCycle, setAnimationCycle] = useState(0);
  const reducedMotion = useSyncExternalStore(
    subscribeReducedMotion,
    getReducedMotionSnapshot,
    () => false
  );
  const lastReplayAt = useRef(0);
  const paletteId = `stock-chart-${useId().replace(/:/g, "")}`;

  const categories: StockCategory[] = useMemo(
    () =>
      data.map((item, idx) => ({
        id: `cat-${idx}`,
        name: item.name,
        stockUnits: Math.max(0, Number(item.stock) || 0),
        color: TUBE_COLORS[idx % TUBE_COLORS.length],
      })),
    [data]
  );

  useEffect(() => {
    const replay = () => {
      const now = Date.now();
      if (document.visibilityState === "visible" && now - lastReplayAt.current > 500) {
        lastReplayAt.current = now;
        setAnimationCycle((cycle) => cycle + 1);
      }
    };
    const onVisibility = () => {
      if (document.visibilityState === "visible") replay();
    };
    document.addEventListener("visibilitychange", onVisibility);
    return () => {
      document.removeEventListener("visibilitychange", onVisibility);
    };
  }, []);

  const count = categories.length;
  const plotWidth = CHART.right - CHART.left;
  // Scale bar width & 3D depth automatically so 1–16+ categories fit cleanly without overlapping
  const slotWidth = count > 0 ? plotWidth / Math.max(count, 1) : 60;
  const barWidth = Math.max(22, Math.min(48, Math.floor(slotWidth * 0.62)));
  const depth = Math.max(6, Math.min(12, Math.round(barWidth * 0.24)));
  const groupGap =
    count > 1 ? (plotWidth - barWidth - depth) / (count - 1) : 0;

  const maxStock = Math.max(1, ...categories.map((c) => c.stockUnits));
  const totalUnits = categories.reduce((sum, c) => sum + c.stockUnits, 0);
  const selectedIndex = categories.findIndex((c) => c.id === selectedId);
  const selected = selectedIndex >= 0 ? categories[selectedIndex] : undefined;

  const selectedX =
    selectedIndex >= 0
      ? count === 1
        ? CHART.left + plotWidth / 2
        : CHART.left + selectedIndex * groupGap + barWidth / 2
      : 0;
  const tooltipSide =
    selectedIndex >= count * 0.62
      ? "left"
      : selectedIndex < count * 0.22
      ? "right"
      : "center";
  const selectedY = selected
    ? CHART.base - (selected.stockUnits / maxStock) * MAX_HEIGHT
    : 0;
  const tooltipBelow = selectedY < 82;

  function handleKeyDown(event: KeyboardEvent<SVGGElement>, index: number) {
    if (event.key === "ArrowRight" || event.key === "ArrowDown") {
      event.preventDefault();
      document
        .getElementById(`${paletteId}-bar-${Math.min(index + 1, count - 1)}`)
        ?.focus();
    } else if (event.key === "ArrowLeft" || event.key === "ArrowUp") {
      event.preventDefault();
      document
        .getElementById(`${paletteId}-bar-${Math.max(index - 1, 0)}`)
        ?.focus();
    } else if (event.key === "Escape") {
      setSelectedId(null);
    }
  }

  function selectOnPointer(event: PointerEvent<SVGGElement>, category: StockCategory) {
    if (event.pointerType === "mouse" || event.pointerType === "pen") {
      setSelectedId(category.id);
    }
  }

  return (
    <section className={styles.card} aria-labelledby={`${paletteId}-title`}>
      <div className={styles.header}>
        <div>
          <p className={styles.eyebrow}>INVENTORY OVERVIEW</p>
          <h3 id={`${paletteId}-title`} className={styles.title}>
            Stock by Category
          </h3>
          <p className={styles.subtitle}>On-hand units across your product categories</p>
        </div>
        <div className={styles.total}>
          <span className={styles.totalDot} />
          {totalUnits}
          <small>units</small>
        </div>
      </div>

      <div
        className={styles.chartArea}
        onPointerLeave={(event) => {
          if (event.pointerType === "mouse" || event.pointerType === "pen") {
            setSelectedId(null);
          }
        }}
        onPointerDown={(event) => {
          if (event.pointerType === "touch" && event.target === event.currentTarget) {
            setSelectedId(null);
          }
        }}
      >
        {count === 0 ? (
          <div className={styles.emptyState}>No category stock data available.</div>
        ) : (
          <>
            {selected && (
              <div
                className={`${styles.tooltip} ${
                  styles[
                    `tooltip${tooltipSide[0].toUpperCase()}${tooltipSide.slice(1)}`
                  ]
                } ${tooltipBelow ? styles.tooltipBelow : ""}`}
                style={{
                  left: `${(selectedX / CHART.width) * 100}%`,
                  top: `${Math.max(4, (selectedY / CHART.height) * 100)}%`,
                }}
                role="status"
                aria-live="polite"
              >
                <div className={styles.tooltipTitle}>
                  <i style={{ background: selected.color }} />
                  <strong>{selected.name}</strong>
                </div>
                <div className={styles.tooltipValue}>
                  <span>STOCK UNITS</span>
                  <b>{selected.stockUnits}</b>
                </div>
              </div>
            )}

            <svg
              className={styles.svg}
              viewBox={`0 0 ${CHART.width} ${CHART.height}`}
              role="group"
              aria-label="Stock units by product category. Focus a bar for details; use arrow keys to move between bars."
            >
              <defs>
                {categories.map((category) => (
                  <linearGradient
                    key={category.id}
                    id={`${paletteId}-${category.id}`}
                    x1="0"
                    x2="0"
                    y1="0"
                    y2="1"
                  >
                    <stop offset="0" stopColor={category.color} stopOpacity=".82" />
                    <stop offset=".18" stopColor={category.color} />
                    <stop offset="1" stopColor={category.color} />
                  </linearGradient>
                ))}
                <linearGradient id={`${paletteId}-top-sheen`} x1="0" x2="0" y1="0" y2="1">
                  <stop offset="0" stopColor="#fff" stopOpacity=".72" />
                  <stop offset="1" stopColor="#fff" stopOpacity=".12" />
                </linearGradient>
                <linearGradient id={`${paletteId}-glass-body`} x1="0" x2="1" y1="0" y2="0">
                  <stop offset="0" stopColor="#fff" stopOpacity=".3" />
                  <stop offset=".16" stopColor="#fff" stopOpacity=".11" />
                  <stop offset=".52" stopColor="#fff" stopOpacity=".035" />
                  <stop offset=".86" stopColor="#fff" stopOpacity=".12" />
                  <stop offset="1" stopColor="#fff" stopOpacity=".27" />
                </linearGradient>
              </defs>

              {[0, 0.25, 0.5, 0.75, 1].map((fraction) => {
                const y = CHART.base - MAX_HEIGHT * fraction;
                const value = Math.round(maxStock * fraction);
                return (
                  <g key={fraction}>
                    <line
                      x1={CHART.left - 5}
                      x2={CHART.right + 8}
                      y1={y}
                      y2={y}
                      className={styles.grid}
                    />
                    <text x={CHART.left - 14} y={y + 4} textAnchor="end" className={styles.axis}>
                      {value}
                    </text>
                  </g>
                );
              })}

              <g key={animationCycle}>
                {categories.map((category, index) => {
                  const x =
                    count === 1
                      ? CHART.left + (plotWidth - barWidth - depth) / 2
                      : CHART.left + index * groupGap;
                  const liquidY =
                    CHART.base - Math.max(4, (category.stockUnits / maxStock) * MAX_HEIGHT);
                  const fillTop = Math.max(CHART.top + 12, liquidY);
                  const pct = Math.round((category.stockUnits / maxStock) * 100);
                  const isSelected = selectedId === category.id;
                  const delay = reducedMotion ? "0ms" : `${index * 70}ms`;
                  const inset = Math.min(7, Math.max(3, Math.round(barWidth * 0.14)));
                  const midX = x + barWidth / 2;

                  return (
                    <g key={category.id}>
                      <g
                        id={`${paletteId}-bar-${index}`}
                        className={`${styles.barHit} ${isSelected ? styles.barSelected : ""}`}
                        role="button"
                        tabIndex={0}
                        aria-label={`${category.name}, ${category.stockUnits} stock units, ${pct}% of highest-stock category`}
                        onPointerEnter={(event) => selectOnPointer(event, category)}
                        onFocus={() => setSelectedId(category.id)}
                        onBlur={(event) => {
                          if (!event.currentTarget.parentElement?.contains(event.relatedTarget as Node)) {
                            setSelectedId(null);
                          }
                        }}
                        onPointerDown={(event) => {
                          if (event.pointerType === "touch") {
                            setSelectedId((curr) => (curr === category.id ? null : category.id));
                          }
                        }}
                        onKeyDown={(event) => handleKeyDown(event, index)}
                      >
                        <rect
                          x={x - 5}
                          y={CHART.top - 18}
                          width={barWidth + depth + 10}
                          height={MAX_HEIGHT + 36}
                          fill="transparent"
                        />
                        <path
                          d={`M ${x + barWidth - 4} ${CHART.top + 4} L ${x + barWidth + depth} ${CHART.top - 3} L ${x + barWidth + depth} ${CHART.base - 7} L ${x + barWidth - 1} ${CHART.base}`}
                          fill={`url(#${paletteId}-glass-body)`}
                          stroke="rgba(255,255,255,.5)"
                          strokeWidth="1"
                          className={styles.tubeSide}
                        />
                        <path
                          d={`M ${x + 5} ${CHART.top} H ${x + barWidth - 5} Q ${x + barWidth - 1} ${CHART.top} ${x + barWidth - 1} ${CHART.top + 5} V ${CHART.base - 6} Q ${x + barWidth - 1} ${CHART.base} ${x + barWidth - 6} ${CHART.base} H ${x + 6} Q ${x + 1} ${CHART.base} ${x + 1} ${CHART.base - 6} V ${CHART.top + 6} Q ${x + 1} ${CHART.top} ${x + 5} ${CHART.top} Z`}
                          fill={`url(#${paletteId}-glass-body)`}
                          stroke="rgba(255,255,255,.76)"
                          strokeWidth="1.3"
                          className={styles.tubeFront}
                        />
                        <g
                          className={styles.liquidRise}
                          style={{
                            animationDelay: delay,
                            transformBox: "fill-box",
                            transformOrigin: "center bottom",
                          }}
                        >
                          <path
                            d={`M ${x + barWidth - inset - 1} ${fillTop + 3} L ${x + barWidth + depth - 4} ${fillTop - 3} L ${x + barWidth + depth - 4} ${CHART.base - 8} L ${x + barWidth - inset - 1} ${CHART.base - 4} Z`}
                            fill={category.color}
                            className={styles.liquidSide}
                          />
                          <path
                            d={`M ${x + inset} ${fillTop + 5} Q ${x + inset} ${fillTop} ${x + inset + 4} ${fillTop} H ${x + barWidth - inset - 4} Q ${x + barWidth - inset} ${fillTop} ${x + barWidth - inset} ${fillTop + 5} V ${CHART.base - 9} Q ${x + barWidth - inset} ${CHART.base - 5} ${x + barWidth - inset - 4} ${CHART.base - 5} H ${x + inset + 4} Q ${x + inset} ${CHART.base - 5} ${x + inset} ${CHART.base - 9} Z`}
                            fill={`url(#${paletteId}-${category.id})`}
                            className={styles.liquidFront}
                          />
                          <path
                            d={`M ${x + inset + 1} ${fillTop + 4} Q ${midX} ${fillTop - 3} ${x + barWidth - inset - 1} ${fillTop + 4} Q ${midX} ${fillTop + 10} ${x + inset + 1} ${fillTop + 4} Z`}
                            fill={category.color}
                            className={styles.liquidSurface}
                          />
                          <path
                            d={`M ${x + inset + 3} ${fillTop + 3} Q ${midX} ${fillTop - 2} ${x + barWidth - inset - 3} ${fillTop + 3}`}
                            className={styles.liquidGlint}
                          />
                        </g>
                        <path
                          d={`M ${x + 4} ${CHART.top + 1} H ${x + barWidth - 4} Q ${x + barWidth + 2} ${CHART.top + 1} ${x + barWidth + 2} ${CHART.top + 6} Q ${x + barWidth + 2} ${CHART.top + 11} ${x + barWidth - 4} ${CHART.top + 11} H ${x + 4} Q ${x - 2} ${CHART.top + 11} ${x - 2} ${CHART.top + 6} Q ${x - 2} ${CHART.top + 1} ${x + 4} ${CHART.top + 1} Z`}
                          fill={`url(#${paletteId}-top-sheen)`}
                          stroke="rgba(255,255,255,.8)"
                          strokeWidth="1"
                          className={styles.tubeRim}
                        />
                        <path
                          d={`M ${x + 4} ${CHART.base - 3} H ${x + barWidth - 4} L ${x + barWidth + depth - 1} ${CHART.base - 10}`}
                          className={styles.barBase}
                        />
                        <path
                          d={`M ${x + inset} ${CHART.top + 16} L ${x + inset} ${CHART.base - 13}`}
                          className={styles.glassReflection}
                        />
                        <path
                          d={`M ${x + barWidth - 4} ${CHART.top + 16} L ${x + barWidth - 4} ${CHART.base - 14}`}
                          className={styles.glassEdge}
                        />
                        <text
                          x={x + (barWidth + depth) / 2}
                          y={CHART.top - 14}
                          textAnchor="middle"
                          className={`${styles.percent} ${styles.percentRise}`}
                          style={{
                            animationDelay: reducedMotion ? "0ms" : `${index * 70 + 160}ms`,
                          }}
                        >
                          {pct}%
                        </text>
                      </g>
                    </g>
                  );
                })}
              </g>

              <line
                x1={CHART.left - 5}
                x2={CHART.right + 8}
                y1={CHART.base}
                y2={CHART.base}
                className={styles.baseline}
              />
            </svg>
          </>
        )}
      </div>

      <div className={styles.footer}>
        <span>Percentages are relative to the category with the most stock</span>
      </div>
    </section>
  );
}
