import 'dart:convert';

import 'package:fitcoachclub/apiModel/PlaceOrder/PlaceOrderResponseModel.dart';
import 'package:fitcoachclub/utils/ShowToast.dart';
import 'package:fitcoachclub/widgets/Glide.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../apiModel/ProductListResponseModel/ProductListResponseModel.dart';
import '../network/ApiHelper.dart';
import 'CheckOutScreen.dart';
import 'ProductDetailsScreen.dart';

// Custom Product Class
class Product {
  final int productId;
  final String imageUrl;
  final String name;
  final String description;
  final double price;

  Product({
    required this.productId,
    required this.imageUrl,
    required this.name,
    required this.description,
    required this.price,
  });

  Map<String, dynamic> toJson() {
    return {
      'productId': productId,
      'imageUrl': imageUrl,
      'name': name,
      'description': description,
      'price': price,
    };
  }
}

// Custom CartItem Class
class CartItem {
  final Product product;
  int quantity;

  CartItem({required this.product, this.quantity = 1});

  Map<String, dynamic> toJson() {
    return {'product': product.toJson(), 'quantity': quantity};
  }
}

class Productlistscreen extends StatefulWidget {
  Productlistscreen(
      {super.key,
      this.notiTitle,
      this.screenIndex,
      required this.showBackButton});

  String? notiTitle = "";
  int? screenIndex = 0;

  bool showBackButton;

  @override
  State<Productlistscreen> createState() => _ProductlistscreenState();
}

class _ProductlistscreenState extends State<Productlistscreen> {
  final ScrollController _scrollController = ScrollController();
  bool _isLoadingMore = false;
  int _page = 1;

  void _scrollListener() {
    if (_scrollController.position.pixels >=
            _scrollController.position.maxScrollExtent - 100 &&
        !_isLoadingMore) {
      setState(() {
        _isLoadingMore = true;
        _page++;
        getProducts(_page);
      });
    }
  }

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_scrollListener);
    debugPrint("MyDataToShow  ${widget.notiTitle}");
    getProducts(_page);
  }

  final List<Product> _products = [];

  final List<CartItem> _cartItems = [];

  void _calculateTotals() {
    setState(() {});
  }

  void _addToCart(Product product) {
    _cartItems.add(CartItem(product: product));
    _calculateTotals();
  }

  void _incrementQuantity(CartItem item) {
    setState(() {
      item.quantity++;
    });
  }

  void _decrementQuantity(CartItem item) {
    setState(() {
      if (item.quantity > 1) {
        item.quantity--;
      } else {
        _cartItems.remove(item);
      }
    });
  }

  void _removeFromCart(CartItem item) {
    setState(() {
      _cartItems.remove(item);
    });
  }

  CartItem? _getCartItemForProduct(Product product) {
    try {
      return _cartItems.firstWhere((item) => item.product.productId == product.productId);
    } catch (e) {
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    double cartTotal = _cartItems.fold(
      0,
      (total, current) => total + (current.product.price * current.quantity),
    );
    int totalItems = _cartItems.fold(
      0,
      (total, current) => total + current.quantity,
    );
    final itemWidth = MediaQuery.of(context).size.width.w / 2.w;
    final itemHeight = 300.0.h;
    final aspectRatio = itemWidth / itemHeight;

    return ScreenUtilInit(
        designSize: Size(393, 852),
        minTextAdapt: true,
        splitScreenMode: true,
        builder:
            (_, screenContext) => MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Color(0xFFe6f2f2),
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          scrolledUnderElevation: 0,
          leading: widget.showBackButton
              ? IconButton(
                  icon: Icon(Icons.arrow_back, color: Colors.black),
                  onPressed: () => Navigator.of(context).pop(),
                )
              : null,
          title: Text(
            'Products Catalog',
            style: GoogleFonts.raleway(
              color: Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: true,
          actions: [],
        ),
        body: Column(
          children: [
            Expanded(
              child: GridView.builder(
                controller: _scrollController,
                padding: EdgeInsets.all(12.sp),
                gridDelegate:  SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12.sp,
                  mainAxisSpacing: 12.sp,
                  childAspectRatio: aspectRatio.sp, // Adjust this ratio for your needs
                ),
                itemCount: _products.length,
                itemBuilder: (context, index) {
                  final product = _products[index];
                  final cartItem = _getCartItemForProduct(product);

                  return GestureDetector(
                    onTap: () {
                      Get.to(Productdetailsscreen(product: product));
                    },
                    child: Card(
                      margin: EdgeInsets.zero,
                      color: Colors.white,
                      elevation: 2,
                      shadowColor: Colors.grey.withValues(alpha: 0.1),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4.r),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Glide(
                            imageUrl: product.imageUrl,
                            fit: BoxFit.contain,
                            height: 120.h,
                            width: double.infinity,
                            placeholder:
                                "assets/images/product_placeholder.png",
                          ),
                          Padding(
                            padding:  EdgeInsets.all(8.0.sp),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  product.name,
                                  maxLines:2,
                                  overflow: TextOverflow.ellipsis,
                                  style: GoogleFonts.poppins(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14.sp,
                                  ),
                                ),
                                SizedBox(height: 4.h),
                                Text(
                                  'Ã¢â€šÂ¹${product.price.toStringAsFixed(2)}',
                                  style: GoogleFonts.poppins(
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16.sp,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Spacer(),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8.0, vertical: 4.0),
                            child: cartItem == null
                                ? SizedBox(
                                    width: double.infinity,
                                    child: ElevatedButton(
                                      onPressed: () => _addToCart(product),
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Color(0xff2F9D8E),
                                        foregroundColor: Colors.white,
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(4.r),
                                        ),
                                      ),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Icon(Icons.shopping_cart),
                                          SizedBox(width: 4.w),
                                          Text(
                                            'ADD TO CART',
                                            style: GoogleFonts.poppins(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 12.sp,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  )
                                : Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceEvenly,
                                    children: [
                                      SizedBox(
                                        height: 30.h,
                                        width: 30.w,
                                        child: IconButton(
                                          padding: EdgeInsets.zero,
                                          icon: Icon(Icons.remove, size: 16.sp),
                                          onPressed: () =>
                                              _decrementQuantity(cartItem),
                                        ),
                                      ),
                                      Text(
                                        cartItem.quantity.toString(),
                                        style: GoogleFonts.poppins(
                                          color: Colors.black,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 16.sp,
                                        ),
                                      ),
                                      SizedBox(
                                        height: 30.h,
                                        width: 30.w,
                                        child: IconButton(
                                          padding: EdgeInsets.zero,
                                          icon: Icon(Icons.add, size: 16.sp),
                                          onPressed: () =>
                                              _incrementQuantity(cartItem),
                                        ),
                                      ),
                                    ],
                                  ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            if (_cartItems.isNotEmpty)
              Padding(
                padding:  EdgeInsets.all(16.0.sp),
                child: ElevatedButton(
                  onPressed: () {
                    Get.to(()=>Checkoutscreen(cartItems: _cartItems,screenIndex: widget.screenIndex,));
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xff2F9D8E),
                    minimumSize: Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4.r),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Proceed to Checkout',
                        style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 16.sp),
                      ),
                      Text(
                        'Ã¢â€šÂ¹${cartTotal.toStringAsFixed(2)}',
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.bold,
                            color: Colors.white, fontSize: 16.sp),
                      ),
                    ],
                  ),
                ),
              )
          ],
        ),
      ),
    ));
  }

  Future<void> getProducts(int page) async {
    Map<String, dynamic> body = {"page": page};
    var response = await ApiHelper.postRequest(
      url: "https://fitcoachclub.com/api/products",
      body: body,
      fromJson: (json) => ProductResponseModel.fromJson(json),
    );

    if (response.statusCode == 200) {
      if (response.data?.status == true) {
        if (response.data?.data?.data?.isNotEmpty == true) {
          setState(() {
            response.data?.data?.data?.forEach((item) {
              _products.add(
                Product(
                  productId: item.id ?? 0,
                  imageUrl:
                  'https://fitcoachclub.com/storage/app/uploads/images/products/${item.image ?? ""}',
                  name: item.name ?? "",
                  description: item.shortDescription ?? "",
                  price: double.parse(item.price ?? "0.0"),
                ),
              );
            });
            _isLoadingMore = false;
          });
        }
      }
    }
  }

  Future<void> checkout(String data) async {
    Map<String, dynamic> body = {"order_details": data};
    var response = await ApiHelper.postRequest(
      url: "https://fitcoachclub.com/api/orders/place-order",
      body: body,
      fromJson: (json) => PlaceOrderResponseModel.fromJson(json),
    );
    if (!mounted) return;

    if (response.statusCode == 200) {
      if (response.data?.status == true) {
        ShowToast.showToast(
          context: context,
          message: response.data?.message ?? "",
        );
        Get.back();
      }
    }
  }
}