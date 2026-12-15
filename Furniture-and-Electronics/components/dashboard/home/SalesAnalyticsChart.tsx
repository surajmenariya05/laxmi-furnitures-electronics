"use client";

import { useMemo, useState } from "react";
import type { KeyboardEvent, PointerEvent } from "react";
import { LazyMotion, domAnimation, m, useReducedMotion } from "framer-motion";
import styles from "./SalesAnalyticsChart.module.css";

export type TrendPeriod = "daily" | "weekly" | "monthly";

export interface TrendPointInput {
  name: string;
  sales: number;
}

interface SalesAnalyticsChartProps {
  trends?: {
    daily?: TrendPointInput[];
    weekly?: TrendPointInput[];
    monthly?: TrendPointInput[];
  };
}

const PERIOD_LABELS: Record<TrendPeriod, string> = {
  daily: "Daily",
  weekly: "Weekly",
  monthly: "Monthly",
};

const fullMoney = new Intl.NumberFormat("en-IN", {
  style: "currency",
  currency: "INR",
  maximumFractionDigits: 0,
});

const compactMoney = new Intl.NumberFormat("en-IN", {
  notation: "compact",
  maximumFractionDigits: 1,
});

function formatChange(change: number | null) {
  if (change === null || !Number.isFinite(change)) return "First period";
  return `${change > 0 ? "+" : ""}${change.toFixed(1)}% vs prev`;
}

export default function SalesAnalyticsChart({ trends }: SalesAnalyticsChartProps) {
  const [period, setPeriod] = useState<TrendPeriod>("daily");
  const [selectedIndex, setSelectedIndex] = useState<number | null>(null);
  const prefersReducedMotion = useReducedMotion();

  const buckets = useMemo(() => {
    const raw = trends?.[period] ?? [];
    return raw.map((item, idx) => {
      const value = Number(item.sales) || 0;
      const prev = idx > 0 ? Number(raw[idx - 1]?.sales) || 0 : undefined;
      const change =
        prev === undefined || prev === 0 ? null : ((value - prev) / prev) * 100;
      return {
        key: `${period}-${idx}-${item.name}`,
        label: item.name,
        sales: value,
        change,
      };
    });
  }, [trends, period]);

  const chart = { width: 874, height: 268, left: 56, right: 826, top: 28, bottom: 226 };
  const maxValue = Math.max(1, ...buckets.map((b) => b.sales)) * 1.18;

  const points = useMemo(() => {
    return buckets.map((bucket, index) => {
      const x =
        buckets.length === 1
          ? (chart.left + chart.right) / 2
          : chart.left + (index * (chart.right - chart.left)) / (buckets.length - 1);
      const y = chart.bottom - (bucket.sales / maxValue) * (chart.bottom - chart.top);
      return { bucket, x, y };
    });
  }, [buckets, maxValue, chart.bottom, chart.left, chart.right, chart.top]);

  const linePath = useMemo(() => {
    if (points.length === 0) return "";
    if (points.length === 1) return `M ${points[0].x} ${points[0].y}`;
    return points.reduce((path, point, index) => {
      if (index === 0) return `M ${point.x} ${point.y}`;
      const previous = points[index - 1];
      const beforePrevious = points[index - 2] ?? previous;
      const next = points[index + 1] ?? point;
      const clampY = (val: number) => Math.min(chart.bottom, Math.max(chart.top, val));
      const cp1x = previous.x + (point.x - beforePrevious.x) / 6;
      const cp1y = clampY(previous.y + (point.y - beforePrevious.y) / 6);
      const cp2x = point.x - (next.x - previous.x) / 6;
      const cp2y = clampY(point.y - (next.y - previous.y) / 6);
      return `${path} C ${cp1x} ${cp1y}, ${cp2x} ${cp2y}, ${point.x} ${point.y}`;
    }, "");
  }, [points, chart.bottom, chart.top]);

  const dataSignature = useMemo(
    () => `${period}-${points.map((p) => `${p.bucket.label}:${p.bucket.sales}`).join("|")}`,
    [period, points]
  );

  const activePoint =
    selectedIndex !== null && selectedIndex >= 0 && selectedIndex < points.length
      ? points[selectedIndex]
      : null;

  function handleKeyDown(event: KeyboardEvent<SVGCircleElement>, index: number) {
    if (event.key === "ArrowRight" || event.key === "ArrowUp") {
      event.preventDefault();
      setSelectedIndex(Math.min(index + 1, points.length - 1));
    } else if (event.key === "ArrowLeft" || event.key === "ArrowDown") {
      event.preventDefault();
      setSelectedIndex(Math.max(index - 1, 0));
    } else if (event.key === "Escape") {
      setSelectedIndex(null);
    }
  }

  function handlePointerDown(event: PointerEvent<SVGCircleElement>, index: number) {
    if (event.pointerType === "touch") {
      setSelectedIndex((curr) => (curr === index ? null : index));
    }
  }

  const tooltipPlacementClass = useMemo(() => {
    if (!activePoint) return "";
    const vertical = activePoint.y < 115 ? styles.tooltipBelow : styles.tooltipAbove;
    const horizontal =
      activePoint.x < chart.left + 120
        ? styles.tooltipLeftEdge
        : activePoint.x > chart.right - 120
        ? styles.tooltipRightEdge
        : "";
    return `${vertical} ${horizontal}`.trim();
  }, [activePoint, chart.left, chart.right]);

  return (
    <section className={styles.card} aria-labelledby="sales-chart-title">
      {/* Subtle atmospheric mountain silhouette */}
      <svg
        className={styles.backdrop}
        viewBox="0 0 874 268"
        preserveAspectRatio="none"
        aria-hidden="true"
      >
        <path
          d="M0 268 L0 190 L130 145 L240 175 L380 110 L515 158 L660 95 L790 142 L874 118 L874 268 Z"
          fill="rgba(255,255,255,0.035)"
        />
        <path
          d="M0 268 L0 218 L175 182 L310 205 L465 152 L605 192 L745 148 L874 176 L874 268 Z"
          fill="rgba(255,255,255,0.025)"
        />
      </svg>

      <div className={styles.header}>
        <div>
          <p className={styles.eyebrow}>SALES PERFORMANCE</p>
          <h3 id="sales-chart-title" className={styles.title}>
            Sales Analytics Trend
          </h3>
          <p className={styles.subtitle}>
            Track earnings growth over different periods
          </p>
        </div>

        <div className={styles.periods} role="group" aria-label="Chart period">
          {(Object.keys(PERIOD_LABELS) as TrendPeriod[]).map((item) => (
            <button
              key={item}
              type="button"
              aria-pressed={period === item}
              className={period === item ? styles.periodActive : ""}
              onClick={() => {
                setPeriod(item);
                setSelectedIndex(null);
              }}
            >
              {PERIOD_LABELS[item]}
            </button>
          ))}
        </div>
      </div>

      <div className={styles.legend}>
        <span className={styles.legendSwatch} />
        <span>Total sales</span>
        <small>INR</small>
      </div>

      <div
        className={styles.chartWrap}
        onMouseLeave={() => setSelectedIndex(null)}
        onTouchStart={(event) => {
          if (event.target === event.currentTarget) setSelectedIndex(null);
        }}
      >
        {activePoint && (
          <div
            className={`${styles.tooltip} ${tooltipPlacementClass}`}
            style={{
              left: `${(activePoint.x / chart.width) * 100}%`,
              top: `${(activePoint.y / chart.height) * 100}%`,
            }}
            role="status"
            aria-live="polite"
          >
            <div className={styles.tooltipBody}>
              <div className={styles.tooltipMetric}>
                <strong>{fullMoney.format(activePoint.bucket.sales)}</strong>
                <span>INR</span>
              </div>
              <div className={styles.tooltipDivider} />
              <div className={styles.tooltipMeta}>
                <span className={styles.tooltipLabel}>{activePoint.bucket.label}</span>
                <span
                  className={`${styles.tooltipChange} ${
                    activePoint.bucket.change !== null && activePoint.bucket.change > 0
                      ? styles.tooltipChangeUp
                      : activePoint.bucket.change !== null && activePoint.bucket.change < 0
                      ? styles.tooltipChangeDown
                      : ""
                  }`}
                >
                  {formatChange(activePoint.bucket.change)}
                </span>
              </div>
            </div>
            <svg
              className={styles.tooltipWave}
              viewBox="0 0 200 20"
              preserveAspectRatio="none"
              aria-hidden="true"
            >
              <path
                d="M0 20 L0 13 Q35 6 70 12 T135 9 T200 13 L200 20 Z"
                fill="#ffffff"
              />
            </svg>
          </div>
        )}

        {points.length === 0 ? (
          <div className={styles.emptyState}>
            No sales data available for this period.
          </div>
        ) : (
          <LazyMotion features={domAnimation}>
            <svg
              className={styles.svg}
              viewBox={`0 0 ${chart.width} ${chart.height}`}
              role="group"
              aria-label={`${PERIOD_LABELS[period]} sales chart. Use arrow keys on data points to explore.`}
            >
              <defs>
                {/* Height-based gradient: purple valleys -> cyan mid -> lime peaks */}
                <linearGradient
                  id="sales-line-gradient"
                  gradientUnits="userSpaceOnUse"
                  x1="0"
                  y1={chart.bottom}
                  x2="0"
                  y2={chart.top}
                >
                  <stop offset="0%" stopColor="#d46fff" />
                  <stop offset="48%" stopColor="#44dcce" />
                  <stop offset="100%" stopColor="#c9f529" />
                </linearGradient>
                <filter
                  id="sales-line-depth"
                  x="-20%"
                  y="-25%"
                  width="140%"
                  height="160%"
                >
                  <feDropShadow
                    dx="0"
                    dy="3"
                    stdDeviation="2.5"
                    floodColor="#000000"
                    floodOpacity="0.85"
                  />
                </filter>
              </defs>

              {[0, 1, 2, 3].map((tick) => {
                const y = chart.top + (tick * (chart.bottom - chart.top)) / 3;
                const value = maxValue * (1 - tick / 3);
                return (
                  <g key={tick}>
                    <line
                      x1={chart.left}
                      x2={chart.right}
                      y1={y}
                      y2={y}
                      className={styles.grid}
                    />
                    <text
                      x={chart.left - 10}
                      y={y + 4}
                      textAnchor="end"
                      className={styles.axis}
                    >
                      {compactMoney.format(value)}
                    </text>
                  </g>
                );
              })}

              {/* 3-layer animated glowing curve */}
              <m.path
                key={`shadow-${dataSignature}`}
                d={linePath}
                fill="none"
                stroke="#0c1214"
                strokeWidth="11"
                strokeLinecap="round"
                strokeLinejoin="round"
                opacity="0.85"
                transform="translate(0 3)"
                filter="url(#sales-line-depth)"
                initial={prefersReducedMotion ? false : { pathLength: 0 }}
                animate={{ pathLength: 1 }}
                transition={{
                  duration: prefersReducedMotion ? 0 : 1.15,
                  ease: [0.22, 0.78, 0.2, 1],
                }}
              />
              <m.path
                key={`color-${dataSignature}`}
                d={linePath}
                fill="none"
                stroke="url(#sales-line-gradient)"
                strokeWidth="7"
                strokeLinecap="round"
                strokeLinejoin="round"
                initial={prefersReducedMotion ? false : { pathLength: 0 }}
                animate={{ pathLength: 1 }}
                transition={{
                  duration: prefersReducedMotion ? 0 : 1.15,
                  ease: [0.22, 0.78, 0.2, 1],
                }}
              />
              <m.path
                key={`highlight-${dataSignature}`}
                d={linePath}
                fill="none"
                stroke="rgba(255,255,255,0.28)"
                strokeWidth="1.75"
                strokeLinecap="round"
                strokeLinejoin="round"
                transform="translate(0 -1.5)"
                initial={prefersReducedMotion ? false : { pathLength: 0 }}
                animate={{ pathLength: 1 }}
                transition={{
                  duration: prefersReducedMotion ? 0 : 1.15,
                  ease: [0.22, 0.78, 0.2, 1],
                }}
              />

              {/* Stems & dots under curve, active ring on curve */}
              {points.map((point, index) => {
                const isSelected = selectedIndex === index;
                const dotY = Math.min(chart.bottom - 6, point.y + 15);
                const stemStartY = isSelected ? point.y + 7 : dotY + 3;
                const delay = prefersReducedMotion
                  ? 0
                  : (index / Math.max(1, points.length - 1)) * 0.9;

                return (
                  <m.g
                    key={`${dataSignature}-pt-${index}`}
                    initial={prefersReducedMotion ? false : { opacity: 0 }}
                    animate={{ opacity: 1 }}
                    transition={{ duration: prefersReducedMotion ? 0 : 0.25, delay }}
                  >
                    <line
                      x1={point.x}
                      x2={point.x}
                      y1={stemStartY}
                      y2={chart.bottom}
                      className={isSelected ? styles.selectedStem : styles.stem}
                    />
                    <circle
                      cx={point.x}
                      cy={point.y}
                      r={18}
                      className={styles.hitTarget}
                      tabIndex={0}
                      role="button"
                      aria-label={`${point.bucket.label}: ${fullMoney.format(point.bucket.sales)}`}
                      onPointerEnter={(event) => {
                        if (event.pointerType === "mouse" || event.pointerType === "pen") {
                          setSelectedIndex(index);
                        }
                      }}
                      onFocus={() => setSelectedIndex(index)}
                      onBlur={(event) => {
                        if (!event.currentTarget.parentElement?.contains(event.relatedTarget as Node)) {
                          setSelectedIndex(null);
                        }
                      }}
                      onKeyDown={(event) => handleKeyDown(event, index)}
                      onPointerDown={(event) => handlePointerDown(event, index)}
                    />
                    {isSelected ? (
                      <circle
                        cx={point.x}
                        cy={point.y}
                        r={6.5}
                        className={styles.selectedRing}
                      />
                    ) : (
                      <circle cx={point.x} cy={dotY} r={2.2} className={styles.dot} />
                    )}
                  </m.g>
                );
              })}

              {points.map((point, index) => (
                <text
                  key={`label-${point.bucket.key}`}
                  x={point.x}
                  y={252}
                  textAnchor="middle"
                  className={selectedIndex === index ? styles.axisActive : styles.axis}
                >
                  {point.bucket.label}
                </text>
              ))}
            </svg>
          </LazyMotion>
        )}
      </div>
    </section>
  );
}
