import 'dart:async';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

class PdfPrintFormat extends StatelessWidget {
  const PdfPrintFormat({super.key});

  Future<Uint8List> _generatePdf() async {
    final pdf = pw.Document();
    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        build: (pw.Context context) {
          return pw.Column(
            children: [
              pw.Text(
                'Invoice Receipt',
                style: pw.TextStyle(
                  fontSize: 28,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
              pw.SizedBox(height: 20),
              pw.Text(
                'Customer: Abebe Kebede',
                style: const pw.TextStyle(fontSize: 16),
              ),
              pw.Text(
                'Total Paid: 500 ETB',
                style: const pw.TextStyle(fontSize: 16),
              ),
              pw.Divider(),
              pw.Text('Thank you for your business!'),
            ],
          );
        },
      ),
    );
    return pdf.save();
  }

  Future<void> _printPdf() async {
    final Uint8List pdfBytes = await _generatePdf();

    await Printing.layoutPdf(
      onLayout: (PdfPageFormat format) async => pdfBytes,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Pdf and Print Demo')),
      body: ElevatedButton.icon(
        onPressed: _printPdf,
        icon: Icon(Icons.print),
        label: Text('Generate & Print Pdf'),
      ),
    );
  }
}
