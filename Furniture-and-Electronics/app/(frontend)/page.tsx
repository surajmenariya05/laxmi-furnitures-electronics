import Navbar from "@/components/frontend/layout/Navbar";
import IntroOverlay from "@/components/frontend/layout/IntroOverlay";
import Hero from "@/components/frontend/hero/Hero";
import AboutSection from "@/components/frontend/about/AboutSection";
import ShopSection from "@/components/frontend/shop/ShopSection";
import ReviewsSection from "@/components/frontend/reviews/ReviewsSection";
import ContactSection from "@/components/frontend/contact/ContactSection";
import Footer from "@/components/frontend/layout/Footer";

export default function HomePage() {
  return (
    <main className="w-full relative min-h-screen bg-[#f0f0f0]">
      <IntroOverlay />
      <Navbar />
      <div id="home">
        <Hero />
      </div>
      <AboutSection />
      <ShopSection />
      <ReviewsSection />
      <ContactSection />
      <Footer />
    </main>
  );
}
