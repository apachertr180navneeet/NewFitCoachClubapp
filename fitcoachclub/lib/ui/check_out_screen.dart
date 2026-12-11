import 'dart:convert';
import 'dart:io';

import 'package:fitcoachclub/ui/dashboard_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_swipe_button/flutter_swipe_button.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../apiModel/PlaceOrder/place_order_response_model.dart';
import '../network/api_helper.dart';
import '../utils/progress_dialog.dart';
import '../utils/show_toast.dart';
import '../widgets/glide.dart';
import 'product_list_screen.dart';

class Checkoutscreen extends StatefulWidget {
  const Checkoutscreen({super.key, required this.cartItems, required this.screenIndex});

  final int? screenIndex;

  final List<CartItem> cartItems;
  @override
  State<Checkoutscreen> createState() => _CheckoutscreenState();
}

class _CheckoutscreenState extends State<Checkoutscreen> {

  ProgressDialog? _dialog;
  double cartTotalAmount = 0.0;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _dialog = ProgressDialog(context: context);
    debugPrint("CartItemssss  ${jsonEncode(widget.cartItems)}");


    for (final item in widget.cartItems) {
      cartTotalAmount += (item.product.price * item.quantity);
    }

    debugPrint("CartAmounttt $cartTotalAmount");

  }

  @override
  Widget build(BuildContext context) {

    return SafeArea(
      top: false,
      bottom: Platform.isAndroid,
      child: Scaffold(
        backgroundColor: Color(0xFFe6f2f2),
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          scrolledUnderElevation: 0,
          leading: IconButton(
            icon: Icon(Icons.arrow_back, color: Colors.black),
            onPressed: () => Navigator.of(context).pop(),
          ),
          title: Text(
            'Checkout',
            style: GoogleFonts.raleway(
              color: Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: true,
          actions: [

          ],
        ),
        body: Column(
          children: [
            Expanded(child: ListView.builder(
              itemCount: widget.cartItems.length,
                padding: EdgeInsets.all(12.0),
                itemBuilder: (context,index){
              var product = widget.cartItems[index].product;
              var cartItem = widget.cartItems[index];
              return Card(
                margin: EdgeInsets.only(bottom: 16.0),
                elevation: 2,
                shadowColor: Colors.grey.withValues(alpha: 0.1),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16.0),
                ),
                child: Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12.0),
                        child: Glide(
                          imageUrl: product.imageUrl,
                          fit: BoxFit.cover,
                          height: 80,
                          width: 80,
                          placeholder:
                          "assets/images/product_placeholder.png",
                        ),
                      ),
                      SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              product.name,
                              style: GoogleFonts.raleway(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            SizedBox(height: 4),
                            Row(
                              mainAxisAlignment:
                              MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Ã¢â€šÂ¹${product.price.toStringAsFixed(2)}',
                                  style: GoogleFonts.poppins(
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                  ),
                                ),
                                Text(
                                  'Qnt: ${cartItem.quantity}',
                                  style: GoogleFonts.poppins(
                                    color: Colors.black,
                                    fontWeight: FontWeight.w400,
                                    fontSize: 14,
                                  ),
                                )
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            })),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withValues(alpha: 0.2),
                    spreadRadius: 2,
                    blurRadius: 8,
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Text(
                        'Total:',
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                      SizedBox(width: 10),
                      Text(
                        'Ã¢â€šÂ¹${cartTotalAmount.toStringAsFixed(2)}',
                        style: GoogleFonts.poppins(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 22,
                        ),
                      ),
                    ],
                  ),
                  GestureDetector(
                   /* onTap: () {





                    },*/


                    onTap: (){
                      Get.bottomSheet(Container(
                        width: double.infinity,
                        color: Colors.white,
                        height: 220.h,
                        padding: EdgeInsets.all(15.sp),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                          SizedBox(height: 10.h,),
                          Text("Confirm Purchase",
                        style: GoogleFonts.poppins(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 20.sp,
                        ),),
                            SizedBox(height: 10.h,),
                            Text("Swipe to go ahead and place your order.",
                              style: GoogleFonts.poppins(
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                                fontSize: 17.sp,
                              ),),
                            SizedBox(height: 15.h,),
                            SwipeButton.expand(
                              elevationThumb: 5,
                              elevationTrack: 5,
                              thumb: Icon(
                                Icons.double_arrow_rounded,
                                color: Colors.white,
                              ),
                              activeThumbColor: Color(0xff2F9D8E),
                              activeTrackColor: Colors.black,
                              onSwipe: () {
                                Get.back();
                                var data = jsonEncode(
                                  widget.cartItems
                                      .map(
                                        (item) => {
                                      "id": item.product.productId,
                                      "qty": item.quantity,
                                    },
                                  )
                                      .toList(),
                                );
                                debugPrint(
                                  jsonEncode(
                                    widget.cartItems
                                        .map(
                                          (item) => {
                                        "id": item.product.productId,
                                        "qty": item.quantity,
                                      },
                                    )
                                        .toList(),
                                  ),
                                );
                                checkout(data);
                              },
                              child: Text(
                                "Swipe to purchase product",
                                style: GoogleFonts.poppins(
                                  fontSize: 15.sp,
                                  color: Colors.white,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                            SizedBox(height: 15.h,),
                            Align(
                              alignment: Alignment.center,
                              child: GestureDetector(
                                onTap: (){
                                  Get.back();
                                },
                                child: Text(
                                  'Cancel',
                                  style: GoogleFonts.poppins(
                                    fontSize: 15.sp,
                                    color: Colors.black,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                            ),

                        ],),
                      ));
                    },

                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 15,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: Color(0xff2F9D8E),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        "Checkout",
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
  Future<void> checkout(String data) async {
    _dialog?.show();
    Map<String, dynamic> body = {"order_details": data};
    var response = await ApiHelper.postRequest(
      url: "https://fitcoachclub.com/api/orders/place-order",
      body: body,
      fromJson: (json) => PlaceOrderResponseModel.fromJson(json),
    );
    if (!mounted) return;

    if (response.statusCode == 200) {
      _dialog?.hide();
      if (response.data?.status == true) {
        ShowToast.showToast(
          context: context,
          message: response.data?.message ?? "",
        );
        Get.offUntil(
          GetPageRoute(page: () => DashboardScreen(initialIndex: widget.screenIndex ?? 0,)),
              (route) => false,
        );

      }
    }
  }
}
