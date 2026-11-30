"use client";

import React, { useState, useRef } from "react";
import { useRouter } from "next/navigation";
import Link from "next/link";
import { FaArrowLeft } from "react-icons/fa";
import { createBooking } from "@/lib/api/booking";
import CustomerDetailsStep from "@/components/dashboard/bookings/new/CustomerDetailsStep";
import ProductPicker from "@/components/dashboard/bookings/new/ProductPicker";
import PackageItemsTable, { PackageItem } from "@/components/dashboard/bookings/new/PackageItemsTable";
import AdvancePaymentCard from "@/components/dashboard/bookings/new/AdvancePaymentCard";
import { useToast } from "@/components/dashboard/providers/ToastProvider";
import { dispatchBookingWhatsAppInBackground } from "@/lib/whatsapp/background-booking-dispatch";

export default function NewBookingPage() {
  const router = useRouter();
  const { showToast } = useToast();

  const [formData, setFormData] = useState({
    customerName: "",
    customerPhone: "",
    customerAddress: "",
    eventDate: "",
    expectedDeliveryDate: "",
    notes: "",
  });

  const [items, setItems] = useState<PackageItem[]>([]);
  const [attachedPhotos, setAttachedPhotos] = useState<
    Array<{ id: string; url: string; name: string; file?: File }>
  >([]);
  const [advancePaid, setAdvancePaid] = useState<number>(0);
  const [discount, setDiscount] = useState<number>(0);
  const [submitting, setSubmitting] = useState(false);
  const submitLockRef = useRef(false);
  const [errorMessage, setErrorMessage] = useState("");

  const handleFormFieldChange = (field: keyof typeof formData, value: string) => {
    setFormData((prev) => ({ ...prev, [field]: value }));
  };

  const handleAddItem = (item: PackageItem) => {
    setItems((prev) => {
      // If product already in list, increment quantity
      const existingIdx = prev.findIndex(
        (i) => i.productId === item.productId && i.department === item.department
      );
      if (existingIdx !== -1) {
        const updated = [...prev];
        updated[existingIdx].quantity += item.quantity;
        return updated;
      }
      return [...prev, item];
    });
  };

  const handleUpdateQuantity = (index: number, newQty: number) => {
    setItems((prev) => {
      const updated = [...prev];
      updated[index].quantity = newQty;
      return updated;
    });
  };

  const handleUpdateItemConfig = (
    index: number,
    config: { customPrice?: number; customisations?: string }
  ) => {
    setItems((prev) => {
      const updated = [...prev];
      updated[index] = { ...updated[index], ...config };
      return updated;
    });
  };

  const handleRemoveItem = (index: number) => {
    setItems((prev) => prev.filter((_, idx) => idx !== index));
  };

  // Effective price: customised selling price if set, else catalog price (MRP)
  const getItemEffectivePrice = (item: PackageItem) => {
    return item.customPrice !== undefined && item.customPrice > 0
      ? item.customPrice
      : item.sellingPrice;
  };

  // Calculations: Total package estimate is calculated on the basis of customised selling price
  const totalEstimatedAmount = items.reduce(
    (sum, item) => sum + getItemEffectivePrice(item) * item.quantity,
    0
  );

  const hasFurniture = items.some((i) => i.department === "FURNITURE");
  const hasElectronics = items.some((i) => i.department === "ELECTRONICS");
  const hasOutOfStockFurniture = items.some(
    (i) => i.department === "FURNITURE" && i.stock !== undefined && (i.stock <= 0 || i.quantity > i.stock)
  );

  const handleSubmit = async () => {
    if (submitLockRef.current) return;
    setErrorMessage("");

    if (!formData.customerName.trim()) {
      setErrorMessage("Please enter customer name.");
      return;
    }
    if (!formData.customerPhone || formData.customerPhone.trim().length !== 10) {
      setErrorMessage("Please enter a valid 10-digit customer phone number.");
      return;
    }
    if (!formData.expectedDeliveryDate) {
      setErrorMessage("Please select target delivery date.");
      return;
    }
    if (items.length === 0) {
      setErrorMessage("Please add at least one product to this package order.");
      return;
    }

    submitLockRef.current = true;
    setSubmitting(true);
    try {
      const bookingPayload = {
        customerName: formData.customerName,
        customerPhone: formData.customerPhone,
        customerAddress: formData.customerAddress,
        eventDate: formData.eventDate || undefined,
        expectedDeliveryDate: formData.expectedDeliveryDate,
        totalEstimatedAmount,
        advancePaid,
        discount,
        notes: formData.notes || undefined,
        items: items.map((i) => {
          const effectivePrice = getItemEffectivePrice(i);
          return {
            productId: i.productId,
            department: i.department,
            quantity: i.quantity,
            mrp: i.sellingPrice, // Catalog price acts as MRP
            unitPrice: effectivePrice, // Customised selling price (or MRP if not bargained)
            lineTotal: effectivePrice * i.quantity,
            customisations: i.customisations?.trim() || undefined,
          };
        }),
      };

      // 1. Create Master Booking first to get the official booking number (e.g. ADB-2026-0005)
      let createdBooking;
      try {
        createdBooking = await createBooking(bookingPayload);
      } catch (firstErr: any) {
        if (firstErr?.status === 409 && firstErr?.code === "RECENT_BOOKING_EXISTS") {
          const ok = window.confirm(
            `Booking #${firstErr.existingBookingNumber} was just created for this customer.\n\nDo you still want to create another booking?`
          );
          if (!ok) {
            return;
          }
          createdBooking = await createBooking({
            ...bookingPayload,
            confirmDuplicate: true,
          });
        } else {
          throw firstErr;
        }
      }

      // 2. Upload attached design photos under the official booking number folder (e.g. bookings/ADB-2026-0005/)
      const uploadedDesignUrls: string[] = [];
      for (const photo of attachedPhotos) {
        if (photo.file) {
          try {
            const uploadFormData = new FormData();
            uploadFormData.append("file", photo.file);
            uploadFormData.append("bookingNumber", createdBooking.bookingNumber);
            uploadFormData.append("bookingId", String(createdBooking.id));
            const upRes = await fetch("/api/v1/bookings/upload-design", {
              method: "POST",
              body: uploadFormData,
            });
            if (upRes.ok) {
              const upJson = await upRes.json();
              if (upJson.publicUrl) {
                uploadedDesignUrls.push(upJson.publicUrl);
              }
            }
          } catch (upErr) {
            console.error("Failed to upload design photo:", upErr);
          }
        }
      }

      // 3. Dispatch WhatsApp in Background (Non-blocking) & Immediately Navigate!
      if (formData.customerPhone && createdBooking?.id) {
        showToast({
          type: "info",
          title: "Booking Created",
          message: `Booking #${createdBooking.bookingNumber} confirmed. Dispatching WhatsApp in background...`,
          duration: 3500,
        });

        dispatchBookingWhatsAppInBackground({
          booking: createdBooking,
          uploadedDesignUrls,
          customerName: formData.customerName,
          customerPhone: formData.customerPhone,
          furnitureBill: (createdBooking as any).furnitureBill,
          showToast,
        });
      } else {
        showToast({
          type: "success",
          title: "Booking Confirmed",
          message: `Booking #${createdBooking.bookingNumber} created successfully.`,
          duration: 4000,
        });
      }

      router.replace("/bookings");
    } catch (err: any) {
      console.error("Booking error:", err);
      setErrorMessage(err.message || "Failed to create advance booking.");
    } finally {
      submitLockRef.current = false;
      setSubmitting(false);
    }
  };

  return (
    <div className="max-w-7xl mx-auto pb-16 space-y-6">
      {/* Top Navigation Breadcrumb */}
      <div className="flex items-center gap-3">
        <Link
          href="/bookings"
          className="p-2 text-gray-500 hover:text-gray-900 bg-white hover:bg-gray-100 rounded-lg border border-gray-200 transition-colors"
          title="Back to bookings"
        >
          <FaArrowLeft className="w-4 h-4" />
        </Link>
        <div>
          <h1 className="text-2xl font-extrabold text-gray-900 tracking-tight">
            Advance Bookings
          </h1>
          <p className="text-xs text-gray-500 mt-0.5">
            Book furniture and electronics for events, functions, and scheduled deliveries.
          </p>
        </div>
      </div>

      <div className="grid grid-cols-1 lg:grid-cols-3 gap-6 items-start">
        {/* Left Column: Form Details & Product Picker & Item Table */}
        <div className="lg:col-span-2 space-y-6">
          {/* Step 1: Customer Details */}
          <CustomerDetailsStep
            formData={formData}
            onChange={handleFormFieldChange}
          />

          {/* Step 2: Product Picker */}
          <ProductPicker onAddItem={handleAddItem} />

          {/* Step 3: Selected Package Items Table */}
          <PackageItemsTable
            items={items}
            onUpdateQuantity={handleUpdateQuantity}
            onUpdateItemConfig={handleUpdateItemConfig}
            onRemoveItem={handleRemoveItem}
            attachedPhotos={attachedPhotos}
            onPhotosChange={setAttachedPhotos}
          />
        </div>

        {/* Right Column: Financial Summary & Submit */}
        <div className="lg:col-span-1 lg:sticky lg:top-6">
          <AdvancePaymentCard
            totalEstimatedAmount={totalEstimatedAmount}
            advancePaid={advancePaid}
            onAdvanceChange={setAdvancePaid}
            discount={discount}
            onDiscountChange={setDiscount}
            submitting={submitting}
            onSubmit={handleSubmit}
            errorMessage={errorMessage}
            hasFurniture={hasFurniture}
            hasElectronics={hasElectronics}
            hasOutOfStockFurniture={hasOutOfStockFurniture}
          />
        </div>
      </div>
    </div>
  );
}
