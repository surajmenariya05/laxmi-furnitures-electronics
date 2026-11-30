import { NextResponse } from "next/server";
import { prisma } from "@/lib/prisma";
import { getServerSession } from "next-auth";
import { authOptions } from "@/lib/auth";

export const dynamic = "force-dynamic";

export async function GET(req: Request) {
  try {
    const session = await getServerSession(authOptions);
    if (!session) {
      return NextResponse.json({ error: "Unauthorized" }, { status: 401 });
    }

    const { searchParams } = new URL(req.url);
    const search = (searchParams.get("search") || "").trim();
    const pageStr = searchParams.get("page");
    const limitStr = searchParams.get("limit");
    const department = searchParams.get("department");
    
    // Clamp pagination to prevent unbounded memory exhaustion (1-100)
    const page = Math.max(parseInt(pageStr || "1", 10) || 1, 1);
    const limit = Math.min(Math.max(parseInt(limitStr || "50", 10) || 50, 1), 100);
    const skip = (page - 1) * limit;
    const take = limit;

    const paymentStatus = searchParams.get("paymentStatus");

    const where: any = {
      NOT: { billNumber: { startsWith: "QS-" } },
    };

    if (paymentStatus && paymentStatus !== "ALL") {
      where.paymentStatus = paymentStatus;
    }

    if (search) {
      where.OR = [
        { billNumber: { contains: search, mode: "insensitive" as const } },
        { customer: { phone: { contains: search } } },
        { customer: { name: { contains: search, mode: "insensitive" as const } } },
      ];
    }

    if (department && department !== "ALL") {
      where.department = department.toUpperCase();
    }

    const bills = await prisma.bill.findMany({
      where,
      skip,
      take,
      include: {
        customer: true,
        booking: {
          select: {
            id: true,
            bookingNumber: true,
          },
        },
        user: {
          select: {
            name: true,
            username: true,
          },
        },
        billItems: {
          include: {
            product: true,
            productUnit: true,
          },
        },
      },
      orderBy: {
        createdAt: "desc",
      },
    });

    const total = limit > 0 ? await prisma.bill.count({ where }) : bills.length;
    const hasMore = limit > 0 ? skip + bills.length < total : false;

    if (pageStr || limitStr) {
      return NextResponse.json({
        items: bills,
        hasMore,
        total
      });
    }

    return NextResponse.json(bills);
  } catch (error) {
    console.error("Error fetching bills:", error);
    return NextResponse.json({ error: "Failed to fetch bills" }, { status: 500 });
  }
}

import { formatName } from "@/lib/format";

export async function POST(req: Request) {
  try {
    const session = await getServerSession(authOptions);
    if (!session) {
      return NextResponse.json({ error: "Unauthorized" }, { status: 401 });
    }

    const body = await req.json();
    let { 
      customerName, customerPhone, customerAddress, paymentMode, discount = 0, items,
      sgstPercent = 0, cgstPercent = 0, paidAmount
    } = body;

    customerName = formatName(customerName);

    if (!items || !Array.isArray(items) || items.length === 0) {
      return NextResponse.json({ error: "Cart is empty" }, { status: 400 });
    }

    if (!customerName || customerName.trim() === "") {
      return NextResponse.json({ error: "Customer name is required" }, { status: 400 });
    }

    const trimmedPhone = customerPhone ? String(customerPhone).trim() : "";
    if (trimmedPhone && trimmedPhone.length !== 10) {
      return NextResponse.json({ error: "Customer phone number must be 10 digits" }, { status: 400 });
    }

    if (!paymentMode) {
      return NextResponse.json({ error: "Payment mode is required" }, { status: 400 });
    }

    let createdByUserId = parseInt(session.user.id);
    if (!createdByUserId || isNaN(createdByUserId)) {
      createdByUserId = 1;
    }

    // Run creation in transaction
    const result = await prisma.$transaction(async (tx) => {
      const existingUser = await tx.user.findUnique({
        where: { id: createdByUserId },
        select: { id: true },
      });
      if (!existingUser) {
        const firstUser = await tx.user.findFirst({ select: { id: true } });
        createdByUserId = firstUser ? firstUser.id : 1;
      }

      // 1. Create or Find Customer
      let customerId: number | null = null;
      if (trimmedPhone) {
        let customer = await tx.customer.findFirst({
          where: { phone: trimmedPhone },
        });

        if (!customer) {
          customer = await tx.customer.create({
            data: {
              name: customerName || null,
              address: customerAddress || null,
              phone: trimmedPhone,
            },
          });
        } else if ((customerName && customer.name !== customerName) || (customerAddress && customer.address !== customerAddress)) {
          customer = await tx.customer.update({
            where: { id: customer.id },
            data: { 
              name: customerName || customer.name,
              address: customerAddress || customer.address
            },
          });
        }
        customerId = customer.id;
      } else {
        const customer = await tx.customer.create({
          data: {
            name: customerName || null,
            address: customerAddress || null,
            phone: null,
          },
        });
        customerId = customer.id;
      }

      // 2. Generate Collision-Proof Sequential POS Bill Number (numeric only, ignoring FURN-/ELEC-/QS-)
      const maxResult = await tx.$queryRaw<{ max_no: number }[]>`
        SELECT COALESCE(MAX(bill_number::int), 0) AS max_no
        FROM bills
        WHERE bill_number ~ '^[0-9]+$'
      `;
      let nextNum = Number(maxResult[0]?.max_no || 0) + 1;
      let nextBillNo = String(nextNum);
      while (await tx.bill.findUnique({ where: { billNumber: nextBillNo }, select: { id: true } })) {
        nextNum++;
        nextBillNo = String(nextNum);
      }

      // 3. Process Cart Items and calculate totals
      let subtotal = 0;
      const billItemsData = [];
      const itemDepartments = new Set<string>();

      for (const item of items) {
        const { productId, quantity, productUnitId } = item;
        const qty = parseInt(quantity);

        const product = await tx.product.findUnique({
          where: { id: parseInt(productId) },
        });

        if (!product || !product.isActive) {
          throw new Error(`Product with ID ${productId} not found or inactive.`);
        }

        itemDepartments.add((product.department || "FURNITURE").toUpperCase());

        // Configured rate takes priority if specified; otherwise fall back to catalog selling price
        const configuredRate =
          item.configuredPrice !== undefined &&
          item.configuredPrice !== null &&
          !isNaN(Number(item.configuredPrice)) &&
          Number(item.configuredPrice) >= 0
            ? Number(item.configuredPrice)
            : item.unitPrice !== undefined &&
              item.unitPrice !== null &&
              !isNaN(Number(item.unitPrice)) &&
              Number(item.unitPrice) >= 0 &&
              Number(item.unitPrice) !== Number(product.sellingPrice)
            ? Number(item.unitPrice)
            : null;

        const effectivePrice = configuredRate !== null ? configuredRate : Number(product.sellingPrice);
        const lineTotal = effectivePrice * qty;
        subtotal += lineTotal;

        const hasSerialInput = Boolean(
          productUnitId || (item.serialNumber && String(item.serialNumber).trim())
        );

        if (
          product.department !== "FURNITURE" &&
          (product.productType !== "quantity" || hasSerialInput)
        ) {
          // Serialized: quantity must be 1 per unit
          let unitId: number;

          if (productUnitId) {
            const unit = await tx.productUnit.findUnique({
              where: { id: parseInt(productUnitId) },
            });

            if (!unit || unit.status !== "in_stock") {
              throw new Error(`Selected serial number unit is no longer available.`);
            }

            await tx.productUnit.update({
              where: { id: unit.id },
              data: { status: "sold", soldAt: new Date() },
            });
            unitId = unit.id;
          } else if (item.serialNumber && String(item.serialNumber).trim()) {
            const cleanSerial = String(item.serialNumber).trim();
            const existingUnit = await tx.productUnit.findUnique({
              where: { imeiNumber: cleanSerial },
            });

            if (existingUnit) {
              if (existingUnit.status !== "in_stock") {
                throw new Error(`Serial number "${cleanSerial}" is already sold.`);
              }
              await tx.productUnit.update({
                where: { id: existingUnit.id },
                data: { status: "sold", soldAt: new Date() },
              });
              unitId = existingUnit.id;
            } else {
              const newUnit = await tx.productUnit.create({
                data: {
                  productId: product.id,
                  imeiNumber: cleanSerial,
                  status: "sold",
                  costPrice: product.costPrice,
                  soldAt: new Date(),
                },
              });
              unitId = newUnit.id;
            }
          } else {
            throw new Error(`Serial number unit is required for serialized product: ${product.name}`);
          }

          if (product.quantityInStock < 1) {
            throw new Error(`Insufficient stock for product ${product.name}. Available: ${product.quantityInStock}`);
          }

          // Decrement product stock by 1
          await tx.product.update({
            where: { id: product.id },
            data: { quantityInStock: { decrement: 1 } },
          });

          billItemsData.push({
            productId: product.id,
            productUnitId: unitId,
            quantity: 1,
            mrp: Number(product.sellingPrice),
            unitPrice: effectivePrice,
            lineTotal: lineTotal,
          });

        } else {
          // Quantity based product
          if (product.quantityInStock < qty) {
            throw new Error(`Insufficient stock for product ${product.name}. Available: ${product.quantityInStock}`);
          }

          // Decrement product stock
          await tx.product.update({
            where: { id: product.id },
            data: { quantityInStock: { decrement: qty } },
          });

          billItemsData.push({
            productId: product.id,
            quantity: qty,
            mrp: Number(product.sellingPrice),
            unitPrice: effectivePrice,
            lineTotal: lineTotal,
          });
        }
      }

      const discountVal = parseFloat(discount) || 0;
      const grossAfterDiscount = subtotal - discountVal;

      const totalGstPercent = (parseFloat(sgstPercent) || 0) + (parseFloat(cgstPercent) || 0);
      const taxableAmount = grossAfterDiscount / (1 + totalGstPercent / 100);

      const sgstAmt = taxableAmount * ((parseFloat(sgstPercent) || 0) / 100);
      const cgstAmt = taxableAmount * ((parseFloat(cgstPercent) || 0) / 100);

      const totalAmount = grossAfterDiscount;

      const actualPaid = paidAmount !== undefined ? parseFloat(paidAmount) : totalAmount;
      const dueAmount = totalAmount - actualPaid;
      const paymentStatus = dueAmount > 0 ? "PARTIAL" : "PAID";

      // 4. Create the Bill (derive department from cart items when uniform)
      const resolvedDepartment =
        itemDepartments.size === 1
          ? Array.from(itemDepartments)[0]
          : body.department && String(body.department).toUpperCase() !== "ALL"
          ? String(body.department).toUpperCase()
          : "FURNITURE";

      const billData: any = {
        billNumber: nextBillNo,
        customerId,
        createdByUserId,
        department: resolvedDepartment,
        billType: "REGULAR",
        subtotal: taxableAmount,
        discount: discountVal,
        sgstPercent: parseFloat(sgstPercent) || 0,
        cgstPercent: parseFloat(cgstPercent) || 0,
        sgstAmount: sgstAmt,
        cgstAmount: cgstAmt,
        totalAmount,
        paidAmount: actualPaid,
        dueAmount: dueAmount,
        paymentStatus: paymentStatus,
        paymentMode,
        status: "completed",
        billItems: {
          create: billItemsData,
        },
      };

      const bill = await tx.bill.create({
        data: billData,
        include: {
          customer: true,
          billItems: {
            include: {
              product: true,
              productUnit: true,
            },
          },
          financeRecord: {
            include: {
              financeProvider: true
            }
          }
        },
      });

      return bill;
    },
    {
      maxWait: 5000,
      timeout: 15000,
    });

    return NextResponse.json(result, { status: 201 });
  } catch (error: any) {
    console.error("Error creating bill:", error);
    return NextResponse.json({ error: error.message || "Failed to create bill" }, { status: 400 });
  }
}
