import Navbar from "@/components/frontend/Navbar";
import Hero from "@/components/frontend/Hero";
import AboutSection from "@/components/frontend/AboutSection";
import ShopSection from "@/components/frontend/shop/ShopSection";
import ReviewsSection from "@/components/frontend/ReviewsSection";
import ContactSection from "@/components/frontend/ContactSection";
import Footer from "@/components/frontend/Footer";

export default function HomePage() {
  return (
    <main className="w-full relative min-h-screen bg-[#f0f0f0]">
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
