/**
 * @jest-environment node
 *
 * Verification tests for:
 * 1. Duplicate booking guard (409 RECENT_BOOKING_EXISTS + confirmDuplicate override)
 * 2. Voided bill due clearing & exclusion across Due Payments and Bookings
 */

const mockGetServerSession = jest.fn();
jest.mock("next-auth", () => ({
  getServerSession: (...args: any[]) => mockGetServerSession(...args),
}));

jest.mock("../lib/auth", () => ({
  authOptions: {},
}));

jest.mock("../lib/prisma", () => ({
  prisma: {
    booking: {
      findFirst: jest.fn(),
      findMany: jest.fn(),
      findUnique: jest.fn(),
      count: jest.fn(),
      create: jest.fn(),
      update: jest.fn(),
    },
    bill: {
      findMany: jest.fn(),
      findUnique: jest.fn(),
      count: jest.fn(),
      create: jest.fn(),
      update: jest.fn(),
    },
    user: {
      findUnique: jest.fn(),
      findFirst: jest.fn(),
    },
    customer: {
      findFirst: jest.fn(),
      create: jest.fn(),
      update: jest.fn(),
    },
    billItem: { create: jest.fn() },
    bookingItem: { create: jest.fn() },
    deliverySchedule: { create: jest.fn(), updateMany: jest.fn() },
    product: { update: jest.fn() },
    productUnit: { update: jest.fn() },
    $transaction: jest.fn(),
  },
}));

import { prisma } from "../lib/prisma";
import { POST as createBookingPOST } from "../app/api/v1/bookings/route";
import { GET as getDuePaymentsGET } from "../app/api/v1/due-payments/route";
import { POST as voidBillPOST } from "../app/api/v1/bills/[id]/void/route";
import { GET as getBookingHistoryGET } from "../app/api/v1/bookings/history/route";

const mockPrisma = prisma as any;

describe("Booking duplicate guard & voided bill due fixes", () => {
  beforeEach(() => {
    jest.clearAllMocks();
    mockGetServerSession.mockResolvedValue({
      user: { id: "1", role: "owner", name: "Suraj" },
    });
  });

  test("blocks accidental duplicate booking within 3 minutes with 409 RECENT_BOOKING_EXISTS", async () => {
    mockPrisma.booking.findFirst.mockResolvedValueOnce({
      bookingNumber: "ADB-2026-0026",
    });

    const req = new Request("http://localhost/api/v1/bookings", {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({
        customerName: "Rahul Singh Ji Ranawat",
        customerPhone: "6378754067",
        expectedDeliveryDate: "2026-12-01",
        totalEstimatedAmount: 123600,
        items: [
          {
            productId: 10,
            department: "FURNITURE",
            quantity: 1,
            unitPrice: 23000,
            lineTotal: 23000,
          },
        ],
      }),
    });

    const res = await createBookingPOST(req);
    const json = await res.json();

    expect(res.status).toBe(409);
    expect(json.code).toBe("RECENT_BOOKING_EXISTS");
    expect(json.existingBookingNumber).toBe("ADB-2026-0026");
    expect(mockPrisma.$transaction).not.toHaveBeenCalled();
  });

  test("allows second booking when confirmDuplicate is explicitly true", async () => {
    mockPrisma.user.findUnique.mockResolvedValueOnce({ id: 1 });
    mockPrisma.$transaction.mockImplementationOnce(async (cb: any) => {
      const tx = {
        customer: {
          findFirst: jest.fn().mockResolvedValue({ id: 5, address: "AKHOLA" }),
          create: jest.fn(),
          update: jest.fn(),
        },
        booking: {
          count: jest.fn().mockResolvedValue(26),
          findFirst: jest.fn().mockResolvedValue({ bookingNumber: "ADB-2026-0026" }),
          findUnique: jest
            .fn()
            .mockResolvedValueOnce(null)
            .mockResolvedValueOnce({
              id: 27,
              bookingNumber: "ADB-2026-0027",
              customer: { id: 5, name: "Rahul", phone: "6378754067" },
              bookingItems: [],
              bills: [],
            }),
          create: jest.fn().mockResolvedValue({ id: 27, bookingNumber: "ADB-2026-0027" }),
        },
        bill: {
          count: jest.fn().mockResolvedValue(90),
          findFirst: jest.fn().mockResolvedValue({ billNumber: "FURN-2026-0090" }),
          findUnique: jest.fn().mockResolvedValue(null),
          create: jest.fn().mockResolvedValue({ id: 91, billNumber: "FURN-2026-0091" }),
        },
        billItem: { create: jest.fn() },
        product: { update: jest.fn() },
        bookingItem: { create: jest.fn() },
        deliverySchedule: { create: jest.fn() },
      };
      return cb(tx);
    });

    const req = new Request("http://localhost/api/v1/bookings", {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({
        customerName: "Rahul Singh Ji Ranawat",
        customerPhone: "6378754067",
        expectedDeliveryDate: "2026-12-01",
        totalEstimatedAmount: 23000,
        confirmDuplicate: true,
        items: [
          {
            productId: 10,
            department: "FURNITURE",
            quantity: 1,
            unitPrice: 23000,
            lineTotal: 23000,
          },
        ],
      }),
    });

    const res = await createBookingPOST(req);
    expect(res.status).toBe(201);
    expect(mockPrisma.booking.findFirst).not.toHaveBeenCalled();
  });

  test("voiding a bill clears dueAmount, marks isSettled=true, and updates booking remainingBalance", async () => {
    const today = new Date();
    mockPrisma.bill.findUnique.mockResolvedValueOnce({
      id: 91,
      status: "completed",
      createdAt: today,
      bookingId: 27,
      billItems: [{ productId: 10, productUnitId: null, quantity: 1 }],
    });

    const txBillUpdate = jest.fn().mockResolvedValue({
      id: 91,
      status: "voided",
      dueAmount: 0,
      isSettled: true,
    });
    const txBookingUpdate = jest.fn().mockResolvedValue({});

    mockPrisma.$transaction.mockImplementationOnce(async (cb: any) => {
      const tx = {
        bill: { update: txBillUpdate },
        booking: {
          findUnique: jest.fn().mockResolvedValue({
            id: 27,
            bills: [], // voided bill excluded by where: { status: { not: "voided" } }
            bookingItems: [{ isBilled: true, lineTotal: 102600 }],
          }),
          update: txBookingUpdate,
        },
        productUnit: { update: jest.fn() },
        product: { update: jest.fn() },
      };
      return cb(tx);
    });

    const req = new Request("http://localhost/api/v1/bills/91/void", {
      method: "POST",
    });
    const res = await voidBillPOST(req, { params: Promise.resolve({ id: "91" }) });
    expect(res.status).toBe(200);

    expect(txBillUpdate).toHaveBeenCalledWith({
      where: { id: 91 },
      data: { status: "voided", dueAmount: 0, isSettled: true },
    });
    expect(txBookingUpdate).toHaveBeenCalledWith({
      where: { id: 27 },
      data: { remainingBalance: 102600 * 0 }, // 0 active bills due + 0 unbilled items
    });
  });

  test("due-payments query excludes voided bills", async () => {
    mockPrisma.bill.findMany.mockResolvedValueOnce([]);

    const req = new Request("http://localhost/api/v1/due-payments");
    const res = await getDuePaymentsGET(req);
    expect(res.status).toBe(200);

    const callArgs = mockPrisma.bill.findMany.mock.calls[0][0];
    expect(callArgs.where.status).toEqual({ not: "voided" });
  });

  test("booking history excludes voided bills from remainingBalance calculation", async () => {
    mockPrisma.booking.findMany.mockResolvedValueOnce([
      {
        id: 27,
        bookingNumber: "ADB-2026-0027",
        remainingBalance: 123600,
        bills: [
          { id: 91, status: "voided", dueAmount: 102600 },
          { id: 93, status: "voided", dueAmount: 21000 },
        ],
        bookingItems: [{ isBilled: true, lineTotal: 123600 }],
      },
    ]);
    mockPrisma.booking.count.mockResolvedValueOnce(1);

    const req = new Request("http://localhost/api/v1/bookings/history");
    const res = await getBookingHistoryGET(req);
    const json = await res.json();

    expect(res.status).toBe(200);
    const billQueryArgs = mockPrisma.booking.findMany.mock.calls[0][0];
    expect(billQueryArgs.select.bills.where).toEqual({ status: { not: "voided" } });
    expect(json.items[0].id).toBe(27);
  });
});
