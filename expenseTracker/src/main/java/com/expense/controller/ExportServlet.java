package com.expense.controller;

import com.expense.dao.ExpenseDAO;
import com.expense.model.Expense;
import com.expense.model.User;

import com.lowagie.text.Document;
import com.lowagie.text.Paragraph;
import com.lowagie.text.pdf.PdfPTable;
import com.lowagie.text.pdf.PdfWriter;

import org.apache.poi.ss.usermodel.*;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.io.OutputStream;
import java.util.List;

@WebServlet("/ExportServlet")
public class ExportServlet extends HttpServlet {

    private final ExpenseDAO expenseDAO = new ExpenseDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        // Validate login
        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        User u = (User) session.getAttribute("user");
        String type = req.getParameter("type"); // pdf/excel

        try {
            List<Expense> list = expenseDAO.getExpenses(u.getId());

            if ("pdf".equalsIgnoreCase(type)) {
                exportPDF(list, resp);
            } else if ("excel".equalsIgnoreCase(type)) {
                exportExcel(list, resp);
            } else {
                resp.getWriter().write("Invalid export type!");
            }

        } catch (Exception e) {
            throw new ServletException(e);
        }
    }

    // ---------------------------------------------------
    //                   PDF EXPORT
    // ---------------------------------------------------
    private void exportPDF(List<Expense> list, HttpServletResponse resp) throws Exception {

        resp.setContentType("application/pdf");
        resp.setHeader("Content-Disposition", "attachment; filename=expenses.pdf");

        Document pdf = new Document();
        PdfWriter.getInstance(pdf, resp.getOutputStream());

        pdf.open();
        pdf.add(new Paragraph("EXPENSE REPORT"));
        pdf.add(new Paragraph("Generated from ExpenseTracker"));
        pdf.add(new Paragraph(" ")); // gap

        PdfPTable table = new PdfPTable(4);
        table.setWidthPercentage(100);

        table.addCell("Category");
        table.addCell("Amount");
        table.addCell("Date");
        table.addCell("Note");

        for (Expense e : list) {
            table.addCell(e.getCategory());
            table.addCell(String.valueOf(e.getAmount()));
            table.addCell(String.valueOf(e.getExpenseDate()));
            table.addCell(e.getNote() == null ? "" : e.getNote());
        }

        pdf.add(table);
        pdf.close();
    }

    // ---------------------------------------------------
    //                  EXCEL EXPORT
    // ---------------------------------------------------
    private void exportExcel(List<Expense> list, HttpServletResponse resp) throws Exception {

        resp.setContentType("application/vnd.openxmlformats-officedocument.spreadsheetml.sheet");
        resp.setHeader("Content-Disposition", "attachment; filename=expenses.xlsx");

        Workbook workbook = new XSSFWorkbook();
        Sheet sheet = workbook.createSheet("Expenses");

        // Header row
        Row header = sheet.createRow(0);
        header.createCell(0).setCellValue("Category");
        header.createCell(1).setCellValue("Amount");
        header.createCell(2).setCellValue("Date");
        header.createCell(3).setCellValue("Note");

        // Data rows
        int rowNum = 1;
        for (Expense e : list) {
            Row row = sheet.createRow(rowNum++);
            row.createCell(0).setCellValue(e.getCategory());
            row.createCell(1).setCellValue(e.getAmount());
            row.createCell(2).setCellValue(String.valueOf(e.getExpenseDate()));
            row.createCell(3).setCellValue(e.getNote() == null ? "" : e.getNote());
        }

        // Auto resize columns
        for (int i = 0; i < 4; i++) sheet.autoSizeColumn(i);

        OutputStream out = resp.getOutputStream();
        workbook.write(out);
        workbook.close();
        out.close();
    }
}
