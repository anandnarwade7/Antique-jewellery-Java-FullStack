package com.jewels.util;

import com.jewels.model.CartItem;
import com.lowagie.text.*;
import com.lowagie.text.pdf.*;

import java.io.FileOutputStream;
import java.util.List;

public class InvoiceGenerator {

    public static void generateInvoice(String filePath, int orderId, String customerName, List<CartItem> items, double totalAmount) {
        Document document = new Document();

        try {
            PdfWriter.getInstance(document, new FileOutputStream(filePath));
            document.open();

            Font titleFont = FontFactory.getFont(FontFactory.HELVETICA_BOLD, 20);
            Font boldFont = FontFactory.getFont(FontFactory.HELVETICA_BOLD, 12);
            Font normalFont = FontFactory.getFont(FontFactory.HELVETICA, 12);

            Paragraph title = new Paragraph("Invoice", titleFont);
            title.setAlignment(Element.ALIGN_CENTER);
            document.add(title);

            document.add(new Paragraph("Order ID: " + orderId, boldFont));
            document.add(new Paragraph("Customer: " + customerName, normalFont));
            document.add(new Paragraph(" ")); // empty line

            PdfPTable table = new PdfPTable(4);
            table.setWidthPercentage(100);
            table.setSpacingBefore(10f);
            table.setSpacingAfter(10f);

            addTableHeader(table, boldFont);
            addRows(table, items, normalFont);

            document.add(table);

            Paragraph total = new Paragraph("Total Amount: ₹" + totalAmount, boldFont);
            total.setAlignment(Element.ALIGN_RIGHT);
            document.add(total);

            document.close();
            System.out.println("✅ Invoice PDF generated at: " + filePath);
        } catch (Exception e) {
            e.printStackTrace();
            System.out.println("❌ Failed to generate invoice.");
        }
    }

    private static void addTableHeader(PdfPTable table, Font font) {
        table.addCell(new PdfPCell(new Phrase("Product", font)));
        table.addCell(new PdfPCell(new Phrase("Price (₹)", font)));
        table.addCell(new PdfPCell(new Phrase("Quantity", font)));
        table.addCell(new PdfPCell(new Phrase("Total (₹)", font)));
    }

    private static void addRows(PdfPTable table, List<CartItem> items, Font font) {
        for (CartItem item : items) {
            table.addCell(new Phrase(item.getName(), font));
            table.addCell(new Phrase(String.valueOf(item.getPrice()), font));
            table.addCell(new Phrase(String.valueOf(item.getQuantity()), font));
            table.addCell(new Phrase(String.valueOf(item.getTotalPrice()), font));
        }
    }
}
