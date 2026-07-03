import 'dart:typed_data';
import 'dart:ui' as ui;
import 'dart:ui';
import 'package:boost_solutions/controller/auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

class InvoicePage extends StatelessWidget {
  final String customerName;
  final String customerMobile;
  final String account;
  final String dollar;
  final int rate;
  final int amount;
  final String paymentMethod;
  final DateTime transactionDate;
  final String status;
  final String? paymentScreenShot;

  final GlobalKey _invoiceKey = GlobalKey();

  InvoicePage({
    super.key,
    required this.customerName,
    required this.customerMobile,
    required this.account,
    required this.dollar,
    required this.rate,
    required this.amount,
    required this.paymentMethod,
    required this.transactionDate,
    required this.status,
    this.paymentScreenShot,
  });

  @override
  Widget build(BuildContext context) {
    final formattedDate = DateFormat('dd/MM/yyyy').format(transactionDate);
    final AuthController _authController = Get.put(AuthController());

    return Scaffold(
      appBar: AppBar(leading: GestureDetector(
          onTap: () {
            Navigator.pop(context);
          },
          child: Icon(Icons.arrow_back)
      ),),
      body: Padding(
        padding: const EdgeInsets.all(8),
        child: ListView(
          children: [
            // Header
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Column(
                  children: [
                    // Right: Print button
                    Align(
                      alignment: Alignment.centerRight,
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 10),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                        onPressed: () => _printInvoice(context),
                        icon: const Icon(
                            Icons.print, size: 18, color: Colors.white),
                        label: const Text(
                          "Print",
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),
                RepaintBoundary(
                  key: _invoiceKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Stack(
                        children: [
                          Align(
                            alignment: Alignment.center,
                            child: Image.asset(
                              'assets/images/logo.png',
                              height: 60,
                              fit: BoxFit.contain,
                            ),
                          )
                        ],
                      ),
                      const SizedBox(height: 8,),

                      const Text(
                        "House-08(5th floor), Block-A, Road-07, Mirpur-10, Dhaka-1216 (Opposite of Indoor Stadium)",
                        textAlign: TextAlign.center,
                      ),
                      const Text(
                        "Mobile: +8801814801801",
                        style: TextStyle(fontWeight: FontWeight.bold),
                        textAlign: TextAlign.center,
                      ),
                      const Text(
                        "boost.mohasagorit.solutions",
                        textAlign: TextAlign.center,
                      ),

                      const SizedBox(height: 16),

                      // Invoice title
                      Text(
                        "Invoice",
                        style: Theme
                            .of(context)
                            .textTheme
                            .titleLarge!
                            .copyWith(
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.5,
                        ),
                      ),

                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Customer: ${_authController.userModel.value
                                  .name}"),
                              Text("Mobile: ${_authController.userModel.value
                                  .phone}"),
                              Text("Status: ${_mapStatus(status)}"),
                            ],
                          ),
                          Text("Date: $formattedDate"),
                        ],
                      ),
                      const Divider(height: 32),

                      Table(
                        border: TableBorder.all(color: Colors.grey.shade300),
                        columnWidths: const{
                          0: FlexColumnWidth(2),
                          1: FlexColumnWidth(0.85),
                          2: FlexColumnWidth(1),
                          3: FlexColumnWidth(1.2),
                        },
                        children: [
                          TableRow(
                              decoration: BoxDecoration(color: Color(
                                  0xFFECECEC)),
                              children: [
                                Padding(padding: EdgeInsets.all(8.0),
                                  child: Text("Account",
                                      style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      )),
                                ),
                                Padding(padding: EdgeInsets.all(8.0),
                                  child: Text("Quantity", style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 12)),
                                ),
                                Padding(padding: EdgeInsets.all(8.0),
                                  child: Text("Unit Price", style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 12)),
                                ),
                                Padding(padding: EdgeInsets.all(8.0),
                                  child: Text("Subtotal",

                                      style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 12)),
                                ),
                              ]
                          ),
                          TableRow(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: ConstrainedBox(
                                    constraints: const BoxConstraints(minWidth: 80),
                                    child: Text(
                                      account,
                                      textAlign: TextAlign.center,
                                      softWrap: true,
                                      maxLines: null,
                                      overflow: TextOverflow.visible, // 🔥 important
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),
                                Padding(padding: EdgeInsets.all(8.0),
                                  child: Text(
                                      textAlign: TextAlign.center,
                                      "$dollar\$", style: TextStyle(
                                      fontWeight: FontWeight.bold)),
                                ),
                                Padding(padding: EdgeInsets.all(8.0),
                                  child: Text(
                                      textAlign: TextAlign.center,
                                      "$rate৳", style: TextStyle(
                                      fontWeight: FontWeight.bold)),
                                ),
                                Padding(padding: EdgeInsets.all(8.0),
                                  child: Text(
                                      textAlign: TextAlign.center,

                                      "$amount৳", style: TextStyle(

                                      fontWeight: FontWeight.bold)),
                                ),
                              ]
                          ),
                        ],
                      ),
                      const SizedBox(height: 20,),
                      IntrinsicHeight(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Expanded(
                              flex: 2,
                              child: Container(
                                padding: EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                    color: Colors.white70,
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(
                                        color: Colors.grey.shade300)
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text("Transaction Details:",
                                      style: TextStyle(
                                          fontWeight: FontWeight.bold),),
                                    SizedBox(height: 8,),
                                    Text("Payment Method: $paymentMethod"),
                                    Text("Date: $formattedDate"),
                                    Text("Amount: $amount ৳"),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              flex: 1,
                              child: Container(
                                padding: EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: Colors.white70,
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(
                                      color: Colors.grey.shade300),
                                ),
                                child: Align(
                                  alignment: Alignment.topLeft,
                                  child: SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment
                                          .spaceBetween,
                                      children: [
                                        Text("Total: ",
                                            style: const TextStyle(
                                                fontSize: 12,
                                                fontWeight: FontWeight.bold)
                                        ),
                                        Text("$amount৳",
                                            style: const TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.bold,
                                            )
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 5,),
                      paymentScreenShot != null && paymentScreenShot!.isNotEmpty
                          ? Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text("Payment Screenshot:",
                              style: TextStyle(fontWeight: FontWeight.bold)),
                          const SizedBox(height: 4),
                          Image.network(paymentScreenShot!,
                              height: 400, width: 600, fit: BoxFit.contain),
                        ],
                      )
                          : Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text("No Screenshot Found",
                              style: TextStyle(
                                  fontStyle: FontStyle.italic,
                                  color: Colors.grey)),
                          const SizedBox(height: 8),
                          const Icon(Icons.image_not_supported,
                              size: 80, color: Colors.grey),
                        ],
                      ),

                    ],
                  ),
                ),
              ],
            ),

          ],
        ),
      ),
    );
  }

  String _mapStatus(String status) {
    switch (status) {
      case "0":
        return "Pending";
      case "1":
        return "Processing";
      case "2":
        return "Completed";
      case "3":
        return "Rejected";
      default:
        return "Unknown";
    }
  }

  /// Capture Invoice Widget and generate PDF
  Future<void> _printInvoice(BuildContext context) async {
    try {
      // capture widget as image
      RenderRepaintBoundary boundary =
      _invoiceKey.currentContext!.findRenderObject()
      as RenderRepaintBoundary;

      ui.Image image = await boundary.toImage(pixelRatio: 3.0);
      ByteData? byteData =
      await image.toByteData(format: ui.ImageByteFormat.png);
      Uint8List pngBytes = byteData!.buffer.asUint8List();

      // create PDF with captured image
      final pdf = pw.Document();
      final imageProvider = pw.MemoryImage(pngBytes);
  final pageWidth = PdfPageFormat.a4.width;
  final imgH = image.height.toDouble();

      pdf.addPage(
        pw.Page(
          pageFormat: PdfPageFormat.a4,
          build: (context) => pw.Container(
            width: pageWidth,
            child: pw.ClipRect(
              child: pw.Transform.translate(
                // move image up by pageHeight per page (PDF points)
                offset: PdfPoint(0, 0),
                child: pw.Image(
                  imageProvider,
                  // set exact drawn size in PDF points
                  height: imgH
                ),
              ),
            ),
          ),
        ),
      );

      // show print / save dialog
      await Printing.layoutPdf(
        onLayout: (format) async => pdf.save(),
      );
    } catch (e) {
      debugPrint("Error printing invoice: $e");
    }
  }

}
