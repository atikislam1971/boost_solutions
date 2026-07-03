
import 'package:boost_solutions/controller/auth_controller.dart';
import 'package:boost_solutions/invoice_controll/invoicePage.dart';
import 'package:boost_solutions/presentation/edit_transaction.dart';
import 'package:flutter/material.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:path/path.dart' as p;

class DollarRequestCard extends StatefulWidget {
  final Map<String, dynamic> request;

  const DollarRequestCard({super.key, required this.request});

  @override
  State<DollarRequestCard> createState() => _DollarRequestCardState();
}

class _DollarRequestCardState extends State<DollarRequestCard> {


  @override
  Widget build(BuildContext context) {

    String status = widget.request['status'].toString() ;
    String dollar = widget.request['dollar']?.toString() ?? '0';
    String rate=widget.request['rate']?.toString() ?? '0';

    String accountNumber = widget.request['balance'] != null && widget.request['balance']['name'] != null
        ? widget.request['balance']['name'].toString()
        : 'N/A';

    String accountName = widget.request['account'] != null &&
        widget.request['account']['name'] != null
        ? widget.request['account']['name'].toString()
        : 'N/A';

    String amount = widget.request['amount']?.toString() ?? '0';
    String createdAt = widget.request['created_at']?.toString() ?? 'N/A';
    String updatedAt = widget.request['updated_at']?.toString() ?? 'N/A';

    Color statusColor;
    Color textColor;
    switch (status) {
      case '3':
        statusColor =Colors.red.withOpacity(0.5);
        textColor = Colors.red.shade900;
        break;
      case '2':
        statusColor = const Color(0x4001FFAC);
        textColor = const Color(0xFF002C1D);
        break;
      case '1':
        statusColor = Colors.blue.withOpacity(0.5);
        textColor = Colors.blueAccent.shade700;
        break;
      case '0':
        statusColor = Colors.yellow.withOpacity(0.5);
        textColor = Colors.yellow.shade900;
        break;
      default:
        statusColor = Colors.grey.shade200;
        textColor = Colors.black54;
    }

    return Card(
      elevation: 2,
      //margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(6),
        child: Row(
          children: [
            SizedBox(
              width: MediaQuery.of(context).size.width * 0.5,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AutoSizeText(
                    createdAt,
                    style: const TextStyle(fontWeight: FontWeight.normal,fontSize: 12),
                  ),
                  SizedBox(height: 5,),
                  AutoSizeText(
                    accountName,
                    style:  TextStyle(
                      fontWeight: FontWeight.normal,
                      fontSize: 12,
                    ),
                    maxLines: 4,
                  ),
                  SizedBox(height: 10,),
                  AutoSizeText(
                    '\$$dollar x $rate = ৳$amount',
                    style: const TextStyle(fontWeight: FontWeight.normal,fontSize: 12),
                  ),
                ],
              ),
            ),
            SizedBox(width: 4,),
            SizedBox(
              width: 150.w,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 3),
                    decoration: BoxDecoration(
                      color: statusColor,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: status =="0" ?
                    Center(
                      child: AutoSizeText(
                        "Status: Pending ",
                        style: TextStyle(
                            color: textColor,
                            fontWeight: FontWeight.normal,
                            fontSize: 12
                        ),
                      ),
                    ):
                    status == "1" ?
                    AutoSizeText(
                      "Status: Processing",
                      style: TextStyle(
                          color: textColor,
                          fontWeight: FontWeight.normal,
                          fontSize: 12
                      ),
                    ):
                    status == "2" ?
                    AutoSizeText(
                      "Status: Completed ",
                      style: TextStyle(
                          color: textColor,
                          fontWeight: FontWeight.normal,
                          fontSize: 12
                      ),
                    ):
                    AutoSizeText(
                      "Status: Rejected ",
                      style: TextStyle(
                          color: textColor,
                          fontWeight: FontWeight.normal,
                          fontSize: 12
                      ),
                    )
                    ,
                  ),
                  AutoSizeText('$updatedAt', style: const TextStyle( fontWeight: FontWeight.normal, fontSize: 12),),

                  AutoSizeText(
                    'Payment By: $accountNumber ',
                  ),
                 // Row(
                 //   children: [
                 //     Expanded(child: ), /// when use same are invoice view and accountnumber then we can use this Row.
                 //
                 //   ],
                 // ),
                  buildActionButton(
                      status: status,
                      request: widget.request,
                      context: context,
                      accountName: accountName,
                      dollar: dollar,
                      accountNumber: accountNumber
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );

  }

  Widget buildActionButton({
    required String status,
    required Map<String, dynamic> request,
    required BuildContext context,
    required String accountName,
    required String dollar,
    required String accountNumber,
  }) {
    if (status == "1" || status == "0") {
      return GestureDetector(
        onTap: () {
          Get.to(() => EditTransaction(request: request));
        },
        child: Image.asset(
          "assets/images/edit.png",
          width: 15,
          height: 15,
        ),
      );
    } else {
      return GestureDetector(
        onTap: () async {
          final authController = Get.find<AuthController>();
          final user = authController.currentUser.value;

          String? imagePath = request['image']?.toString();
          String? fullImageUrl;

          if (imagePath != null &&
              imagePath.isNotEmpty &&
              imagePath != "null") {
            String fileName = p.basename(imagePath);
            fullImageUrl =
            "https://boost.mohasagorit.solutions/public/storage/images/dollar-request/$fileName";
          } else {
            fullImageUrl = null;
          }

          Get.to(() => InvoicePage(
            customerName: user?.name ?? "UnKnown",
            customerMobile: user?.phone ?? "N/A",
            status: status,
            account: accountName,
            dollar: dollar,
            rate: int.tryParse(request['rate']?.toString() ?? '0') ?? 0,
            amount: int.tryParse(request['amount']?.toString() ?? '0') ?? 0,
            paymentMethod: accountNumber,
            transactionDate:
            DateTime.tryParse(request['created_at'] ?? '') ??
                DateTime.now(),
            paymentScreenShot: fullImageUrl,
          ));
        },
        child: Center(
          child: const Text(
            'Invoice View',
            style: TextStyle(
              color: Colors.blue,
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
        ),
      );
    }
  }

}