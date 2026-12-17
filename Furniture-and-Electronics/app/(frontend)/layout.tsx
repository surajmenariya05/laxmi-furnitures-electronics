import type { Metadata } from "next";
import "./frontend.css";
import SmoothScrollProvider from '@/components/frontend/layout/SmoothScrollProvider';

export const metadata: Metadata = {
  title: "Laxmi Electronics & Furnitures",
  description: "Welcome to Laxmi Electronics & Furnitures - Premium Electronics & Home Furnishings",
};

export default function FrontendLayout({
  children,
}: {
  children: React.ReactNode;
}) {
  return (
    <SmoothScrollProvider>
      <div className="frontend-wrapper min-h-screen flex flex-col bg-[#f0f0f0] text-neutral-900">
        {children}
      </div>
    </SmoothScrollProvider>
  );
}
