import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../widgets/TopicTile.dart';
import 'ActivitiesListScreen.dart';
import 'AllPurchasedProductScreen.dart';
import 'announcement_and_achivement_screen.dart';
import 'BodyCompositionScreen.dart';
import 'InvoiceScreen.dart';
import 'PaymentHistoryScreen.dart';
import 'ProductListScreen.dart';
import 'RecipeListScreen.dart';

class Advicepage extends StatefulWidget {
  const Advicepage({super.key});

  @override
  State<Advicepage> createState() => _AdvicepageState();
}
class AdviceTileModel {
  final String title;
  final String image;
  final double height;
  final VoidCallback onTap;

  AdviceTileModel({
    required this.title,
    required this.image,
    required this.height,
    required this.onTap,
  });
}

class _AdvicepageState extends State<Advicepage> {

  @override
  void initState() {
    super.initState();


  }
  @override
  Widget build(BuildContext context) {
    final List<AdviceTileModel> adviceTiles = [
      AdviceTileModel(
        title: "Achievement and\nAnnouncement",
        image:
        "https://img.freepik.com/free-vector/realistic-oscars-film-awards-background_23-2151250619.jpg",
        height: 120.h,
        onTap: () => Get.to(() => Announcementandachivementscreen()),
      ),
      AdviceTileModel(
        title: "Product Catalog",
        image:
        "https://img.freepik.com/free-photo/arrangement-black-friday-shopping-carts-with-copy-space_23-2148667047.jpg",
        height: 120.h,
        onTap: () =>
            Get.to(() => Productlistscreen(screenIndex: 3, showBackButton: true)),
      ),
      AdviceTileModel(
        title: "All Purchased\nProducts",
        image:
        "https://retail-merchandiser.com/wp-content/uploads/sites/8/2023/09/Online-retail-shops-800x445.jpeg",
        height: 120.h,
        onTap: () => Get.to(() => Allpurchasedproductscreen()),
      ),
      AdviceTileModel(
        title: "Recipe",
        image:
        "https://img.freepik.com/free-photo/buddha-bowl-dish-with-vegetables-legumes-top-view_1150-42589.jpg",
        height: 120.h,
        onTap: () => Get.to(() => Recipelistscreen()),
      ),
      AdviceTileModel(
        title: "Payment History",
        image:
        "https://static.vecteezy.com/system/resources/thumbnails/047/430/794/small/digital-online-payment-concept-business-with-online-payment-and-shopping-online-payment-banking-online-money-transfer-confirmed-concept-online-banking-payment-transfer-photo.jpg",
        height: 120.h,
        onTap: () => Get.to(() => Paymenthistoryscreen()),
      ),
      AdviceTileModel(
        title: "Event & Activity",
        image:
        "https://res.cloudinary.com/worldpackers/image/upload/c_limit,f_auto,q_auto,w_1140/o6iej9l0pwnd7iw7ge5x",
        height: 120.h,
        onTap: () => Get.to(() => Activitieslistscreen()),
      ),
    ];
    return ScreenUtilInit(
      designSize: Size(393, 852),
      minTextAdapt: true,
      splitScreenMode: true,
      builder:
          (_, screenContext) => Scaffold(
            backgroundColor:  Color(0xFFF2FFFD),
            body: Container(
              color: Color(0xFFF2FFFD),
              height: double.infinity,
              width: double.infinity,
              child: Column(
                children: [
                  SizedBox(
                    width: double.infinity,
                    height: 100.h,
                    child: Stack(
                      children: [
                        Image(
                          width: double.infinity,
                          fit: BoxFit.cover,
                          image: AssetImage(
                            "assets/images/ic_advice_toolbar.png",
                          ),
                        ),
                        Container(color: Colors.black.withValues(alpha: 0.5)),
                        Center(
                          child: Text(
                            "Information",
                            style: GoogleFonts.raleway(
                              color: Colors.white,
                              fontSize: 26.sp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ).marginOnly(top: 50),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: ListView.builder(
                        padding: EdgeInsets.zero,
                        itemCount: adviceTiles.length,
                        itemBuilder: (context, index) {
                          final item = adviceTiles[index];
                          return GestureDetector(
                            onTap: item.onTap,
                            child: TopicTile(
                              imageUrl: item.image,
                              title: item.title,
                              height: item.height,
                              textSize: 18.sp,
                            ).marginOnly(bottom: 10.h),
                          );
                        },
                      ).marginOnly(top: 20.h),
                    ),
                  ),

                ],
              ),
            ),
          ),
    );
  }
}
