import 'dart:io';

import 'package:fitcoachclub/ui/invoice_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../apiModel/MyOrdersResponseModel/my_orders_response_model.dart';
import '../network/api_helper.dart';

// 1. Custom data model for a purchased order
class PurchasedOrder {
  final int id;
  final String orderId;
  final DateTime? date;
  final int productCount;
  final double totalAmount;

  PurchasedOrder({
    required this.id,
    required this.orderId,
    required this.date,
    required this.productCount,
    required this.totalAmount,
  });
}

class Allpurchasedproductscreen extends StatefulWidget {
  const Allpurchasedproductscreen({super.key});

  @override
  State<Allpurchasedproductscreen> createState() =>
      _AllpurchasedproductscreenState();
}

class _AllpurchasedproductscreenState
    extends State<Allpurchasedproductscreen> {
  // 2. Dummy data for demonstration
  final List<PurchasedOrder> _orders = [];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getProductHistory();

  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      bottom: Platform.isAndroid,
      child: Scaffold(
        backgroundColor: const Color(0xFFe6f2f2),
        appBar: AppBar(
          scrolledUnderElevation: 0,
          backgroundColor: Colors.white,
          elevation: 0,
          title: Text(
            'Purchase History',
            style: GoogleFonts.poppins(
              color: Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: true,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.black),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ),
        body: ListView.builder(
          padding: const EdgeInsets.all(16.0),
          itemCount: _orders.length,
          itemBuilder: (context, index) {
            final order = _orders[index];
            return GestureDetector(child: _buildOrderCard(order),onTap: (){
              Get.to(()=>Invoicescreen(productHistoryId: order.id));
            },);
          },
        ),
      ),
    );
  }

  Widget _buildOrderCard(PurchasedOrder order) {
    return Card(
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 16.0),
      elevation: 2,
      shadowColor: Colors.grey.withValues(alpha: 0.15),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(4.0),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Order ID: ${order.orderId}',
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                Text(
                  "${order.date?.day}/${order.date?.month}/${order.date?.year}",
                  style: GoogleFonts.poppins(
                    color: Colors.grey[600],
                    fontSize: 14,
                  ),
                ),
              ],
            ),
            const Divider(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 10,vertical: 5),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: Colors.black.withValues(alpha: 0.1)
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.shopping_bag_rounded,size: 15,),
                      SizedBox(width: 5,),
                      Text(
                        '${order.productCount} Products',
                        style: GoogleFonts.poppins(
                          color: Colors.black87,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  'Total: â‚¹${order.totalAmount.toStringAsFixed(2)}',
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
  Future<void> getProductHistory() async {
    Map<String, dynamic> body = {};
    var response = await ApiHelper.postRequest(
      url: "https://fitcoachclub.com/api/orders",
      body: body,
      fromJson: (json) => MyOrdersResponseModel.fromJson(json),
    );

    if (response.statusCode == 200) {
      if (response.data?.status == true) {
       setState(() {
         _orders.clear();
         response.data?.data?.forEach((item) {
           _orders.add(
               PurchasedOrder(
                 id: item.id ?? 0,
                 orderId: item.orderNumber ?? "",
                 date: item.orderDate,
                 productCount: item.productQuantity ?? 0,
                 totalAmount: double.parse(item.netAmount ?? "0.0"),
               )
           );
         });
       });
      }
    }
  }
}
