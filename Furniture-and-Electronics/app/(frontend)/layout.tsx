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
    <>
      <link rel="preload" as="video" href="/videos/Intro.mp4" type="video/mp4" />
      <script
        dangerouslySetInnerHTML={{
          __html: `try{if(sessionStorage.getItem('laxmi_intro_played')==='1'||window.matchMedia('(prefers-reduced-motion: reduce)').matches){document.documentElement.dataset.introDone='1';}}catch(e){}`,
        }}
      />
      <SmoothScrollProvider>
        <div className="frontend-wrapper min-h-screen flex flex-col bg-[#f0f0f0] text-neutral-900">
          {children}
        </div>
      </SmoothScrollProvider>
    </>
  );
}
