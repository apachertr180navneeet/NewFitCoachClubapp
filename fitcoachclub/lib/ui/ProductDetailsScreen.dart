import 'dart:convert';
import 'dart:io';

import 'package:fitcoachclub/ui/ProductListScreen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../apiModel/PlaceOrder/PlaceOrderResponseModel.dart';
import '../apiModel/ProductDetailsResponseModel/ProductResponseModel.dart';
import '../network/ApiHelper.dart';
import '../utils/ProgressDialog.dart';
import '../utils/ShowToast.dart'; // Assuming Product class is in this file

class Productdetailsscreen extends StatefulWidget {
  final Product product;

  const Productdetailsscreen({super.key, required this.product});

  @override
  State<Productdetailsscreen> createState() => _ProductdetailsscreenState();
}

class _ProductdetailsscreenState extends State<Productdetailsscreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  String? productName;
  String? productDescription;
  String? productPrice;
  final List<String> images = [];

  ProgressDialog? _dialog;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getDetails(widget.product.productId);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _dialog = ProgressDialog(context: context);
    });
  }

  @override
  Widget build(BuildContext context) {
    // For demonstration, we use the same image multiple times

    return SafeArea(
      top: false,
      bottom: Platform.isAndroid,
      child: Scaffold(
        backgroundColor: const Color(0xFFe6f2f2),
        appBar: AppBar(
          scrolledUnderElevation: 0,
          backgroundColor:  Colors.white,
          elevation: 0,
          title: Text(
            'Product Detail',
            style: GoogleFonts.raleway(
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
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _buildImageCarousel(images),
                    const SizedBox(height: 24),
                    Text(
                      productName ?? "",
                      style: GoogleFonts.poppins(
                        fontSize: 20,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ).marginSymmetric(horizontal: 16),
                    const SizedBox(height: 8),
                    Text(
                      'â‚¹${productPrice ?? ''}',
                      style: GoogleFonts.poppins(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                      ),
                    ).marginSymmetric(horizontal: 16),
                    const SizedBox(height: 10),
                    Text(
                      'Product Description',
                      style: GoogleFonts.raleway(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ).marginSymmetric(horizontal: 16),
                    Html(
                      data: productDescription ?? "",
                    ).marginSymmetric(horizontal: 16),
                  ],
                ),
              ),
            ),
          /*  Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 30),
              child: ElevatedButton(
                onPressed: () {
                  List<Map<String, dynamic>> orderList = [
                    {"id": widget.product.productId ?? 0, "qty": 1},
                  ];
                var data=  jsonEncode(
                    orderList
                  );
                  checkout(data);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xff2F9D8E),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.shopping_cart,color: Colors.white,),
                    SizedBox(width: 4),
                    Text(
                      'Buy Now',
                      style: GoogleFonts.raleway(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                  ],
                ),
              ),
            ),*/
          ],
        ),
      ),
    );
  }

  Widget _buildImageCarousel(List<String> images) {
    return Column(
      children: [
        SizedBox(
          height: 300,
          child: PageView.builder(
            controller: _pageController,
            itemCount: images.length,
            onPageChanged: (index) {
              setState(() {
                _currentPage = index;
              });
            },
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.network(images[index], fit: BoxFit.contain),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(images.length, (index) {
            return AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.symmetric(horizontal: 4),
              height: 8,
              width: _currentPage == index ? 24 : 8,
              decoration: BoxDecoration(
                color: _currentPage == index ? Color(0xff2F9D8E) : Colors.grey[400],
                borderRadius: BorderRadius.circular(4),
              ),
            );
          }),
        ),
      ],
    );
  }

  Future<void> getDetails(int productId) async {
    Map<String, dynamic> body = {"product_id": productId};
    var response = await ApiHelper.postRequest(
      url: "https://fitcoachclub.com/api/products/details",
      body: body,
      fromJson: (json) => ProductResponseModel.fromJson(json),
    );
    if (response.statusCode == 200) {
      if (response.data?.status == true) {
        setState(() {
          productName = response.data?.data?.name;
          productDescription = response.data?.data?.description;
          productPrice = response.data?.data?.price;
          response.data?.data?.productImages?.forEach((item) {
            images.add('https://fitcoachclub.com/storage/app/uploads/images/products/${item.image}');
          });
        });
      }
    }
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
      if (response.data?.status == true) {
        _dialog?.hide();
        ShowToast.showToast(
          context: context,
          message: response.data?.message ?? "",
        );
        Get.back();
      }else{
        _dialog?.hide();
      }
    }
  }
}
