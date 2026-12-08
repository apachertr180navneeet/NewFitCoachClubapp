import 'dart:io';

import 'package:fitcoachclub/apiModel/PaymentHistoryResponseModel/PaymentHistoryResponseModel.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../apiModel/viewProfileModel/ViewProfileResponseModel.dart';
import '../models/MonthItem.dart';
import '../network/ApiHelper.dart';
import '../utils/PrefKeys.dart';
import '../utils/SharedPrefService.dart';

class Paymenthistoryscreen extends StatefulWidget {
  const Paymenthistoryscreen({super.key});

  @override
  State<Paymenthistoryscreen> createState() => _PaymenthistoryscreenState();
}

class _PaymenthistoryscreenState extends State<Paymenthistoryscreen> {
  final List<MonthItem> _months = [
    MonthItem("Jan", "01"),
    MonthItem("Feb", "02"),
    MonthItem("Mar", "03"),
    MonthItem("Apr", "04"),
    MonthItem("May", "05"),
    MonthItem("Jun", "06"),
    MonthItem("Jul", "07"),
    MonthItem("Aug", "08"),
    MonthItem("Sep", "09"),
    MonthItem("Oct", "10"),
    MonthItem("Nov", "11"),
    MonthItem("Dec", "12"),
  ];
  MonthItem? _selectedMonth;
  final DateTime _selectedDate = DateTime.now();
  int? _selectedYear;
  late List<int> _years;
  int currentPage = 1;
  List<Datum> paymentHistoryData = [];
  String remainingAmount = "";

  @override
  void initState() {
    super.initState();
    _years = List<int>.generate(10, (index) => DateTime.now().year - index);
    _selectedYear = _years.first;
    // âœ… Auto-select current month
    final currentMonth = DateTime.now().month.toString().padLeft(2, '0');

    _selectedMonth = _months.firstWhere((month) => month.value == currentMonth);
    getPaymentHistory(
      month: DateTime.now().month.toString(),
      year: DateTime.now().year.toString(),
      page: currentPage,
    );
    getProfile();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      bottom: Platform.isAndroid,
      child: ScreenUtilInit(
        designSize: Size(393, 852),
        minTextAdapt: true,
        splitScreenMode: true,
        builder:
            (_, screenContext) => Scaffold(
              backgroundColor: const Color(0xFFF0F4F8),
              appBar: AppBar(
                scrolledUnderElevation: 0,
                backgroundColor: Colors.white,
                elevation: 0,
                centerTitle: true,
                leading: IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.black),
                  onPressed: () => Navigator.of(context).pop(),
                ),
                title: Text(
                  'Payment History',
                  style: GoogleFonts.poppins(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              body: Column(
                children: [
                  Text("Remaining Amount : $remainingAmount",
                  style: GoogleFonts.poppins(
                    color: Colors.red,
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w600,
                  )

                  ),
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 16.0.w),
                          decoration: BoxDecoration(
                            border: Border.all(
                              width: 1,
                              color: Color(0xffDFE1E7),
                            ),
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<MonthItem>(
                              value: _selectedMonth,
                              isExpanded: true,
                              icon: const Icon(Icons.keyboard_arrow_down),
                              hint: Text(
                                "Select Month",
                                style: GoogleFonts.poppins(
                                  color: Color(0xff818898),
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              items:
                                  _months.map((month) {
                                    return DropdownMenuItem<MonthItem>(
                                      value: month,
                                      child: Text(
                                        month.name,
                                        style: GoogleFonts.poppins(
                                          color: Color(0xff818898),
                                          fontSize: 12.sp,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    );
                                  }).toList(),
                              onChanged: (MonthItem? newValue) {
                                setState(() {
                                  _selectedMonth = newValue;
                                  currentPage = 1;
                                });

                                // âœ… Month value like 01, 02, 03
                                debugPrint(
                                  "Selected Month Value: ${newValue?.value}",
                                );

                                getPaymentHistory(
                                  month: (_selectedMonth?.value).toString(),
                                  year: _selectedYear.toString(),
                                  page: currentPage,
                                );
                              },
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 16.w),
                      Expanded(
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 16.0.w),
                          decoration: BoxDecoration(
                            border: Border.all(
                              width: 1,
                              color: Color(0xffDFE1E7),
                            ),
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<int>(
                              value: _selectedYear,
                              isExpanded: true,
                              icon: const Icon(Icons.keyboard_arrow_down),
                              items:
                                  _years.map((int year) {
                                    return DropdownMenuItem<int>(
                                      value: year,
                                      child: Text(
                                        year.toString(),
                                        style: GoogleFonts.poppins(
                                          color: Color(0xff818898),
                                          fontSize: 12.sp,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    );
                                  }).toList(),
                              onChanged: (int? newValue) {
                                setState(() {
                                  _selectedYear = newValue;
                                  currentPage = 1;
                                });
                                getPaymentHistory(
                                  month: (_selectedMonth?.value).toString(),
                                  year: _selectedYear.toString(),
                                  page: currentPage,
                                );
                              },
                            ),
                          ),
                        ),
                      ),
                    ],
                  ).marginOnly(top: 20.h, left: 20.w, right: 20.w),
                  SizedBox(height: 16.h),
                  Expanded(
                    child: ListView.builder(
                      itemCount: paymentHistoryData.length,
                      itemBuilder: (context, index) {
                        var model = paymentHistoryData[index];
                        return IntrinsicHeight(
                          child: Card(
                            elevation: 1,
                            color: Colors.white,
                            child: Stack(
                              children: [
                                Center(
                                  child: Opacity(
                                    opacity: 0.3,
                                    child: Image(
                                      image: AssetImage(
                                        model.paymentType =="Pending" ? 'assets/images/pending_stamp.png' :
                                        'assets/images/success_stamp.png',
                                      ),
                                      height: 90,
                                      alignment: Alignment.center,
                                    ),
                                  ),
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          model.orderId == null ? "Payment" : "Order ID: ${model.orderId}",
                                          style: GoogleFonts.poppins(
                                            color: Colors.black,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 15.sp,
                                          ),
                                        ),
                                        Container(
                                          padding: EdgeInsets.symmetric(
                                            horizontal: 5.w,
                                            vertical: 2.h,
                                          ),
                                          decoration: BoxDecoration(
                                            color:
                                                model.paymentType == "Pending"
                                                    ? Colors.red
                                                    : Colors.green,
                                            borderRadius: BorderRadius.circular(
                                              10.r,
                                            ),
                                          ),
                                          child: Text(
                                            model.paymentType ?? "",
                                            style: GoogleFonts.poppins(
                                              color: Colors.white,
                                              fontWeight: FontWeight.w600,
                                              fontSize: 12.sp,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 10.h),
                                    RichText(
                                      text: TextSpan(
                                        children: [
                                          WidgetSpan(
                                            alignment:
                                                PlaceholderAlignment.middle,
                                            child: Padding(
                                              padding: EdgeInsets.only(
                                                bottom: 5.h,
                                              ),
                                              child: Image.asset(
                                                model.orderId == null
                                                    ? 'assets/images/ic_day_add.png'
                                                    : 'assets/images/ic_item_purchase.png',
                                                width: 15.w,
                                                height: 15.h,
                                              ),
                                            ),
                                          ),
                                          WidgetSpan(child: SizedBox(width: 8.w)),
                                          // spacing
                                          WidgetSpan(
                                            child: Text(
                                              model.title ?? "",
                                              style: GoogleFonts.poppins(
                                                color: Colors.black,
                                                fontSize: 15.sp,
                                                fontWeight: FontWeight.w400,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    SizedBox(height: 10.h),
                                    Container(
                                      width: double.infinity,
                                      alignment: Alignment.centerLeft,
                                      child: RichText(
                                        text: TextSpan(
                                          children: [
                                            TextSpan(
                                              text: 'Total Amount: â‚¹',
                                              style: GoogleFonts.poppins(
                                                color: Colors.black,
                                                fontSize: 14.sp,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                            TextSpan(
                                              text: model.totalAmount ?? "0.0",
                                              style: GoogleFonts.poppins(
                                                color: Colors.black,
                                                fontSize: 14.sp,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ).paddingAll(20.sp),
                              ],
                            ),
                          ),
                        ).marginSymmetric(horizontal: 20.w);
                      },
                    ),
                  ),
                ],
              ),
            ),
      ),
    );
  }

  Future<void> getPaymentHistory({
    required String month,
    required String year,
    required int page,
  }) async {
    if(page==1){
      paymentHistoryData.clear();
    }
    Map<String, dynamic> body = {"year": year, "month": month, "page": page};
    var response = await ApiHelper.postRequest(
      url: "https://fitcoachclub.com/api/payment-history",
      body: body,
      fromJson: (json) => PaymentHistoryResponseModel.fromJson(json),
    );
    if (response.statusCode == 200) {
      if (response.data?.data?.data?.isNotEmpty == true) {
        setState(() {
          paymentHistoryData.addAll(response.data?.data?.data ?? []);
        });
      }else{
        setState(() {
          paymentHistoryData = [];
        });
      }
    }
  }
  Future<void> getProfile() async {
    int userId = await SharedPrefService.getInt(PrefKeys.LOGIN_USER_ID) ?? 0;
    Map<String, dynamic> body = {"user_id": userId};
    var apiResponse = await ApiHelper.postRequest(
      url: "https://fitcoachclub.com/api/users/view-profile",
      body: body,
      fromJson: (json) => ViewProfileResponseModel.fromJson(json),
    );

    if (apiResponse.statusCode == 200) {
      setState(() {
        remainingAmount = (apiResponse.data?.data?.dueAmount ?? 0.0).toString().replaceAll("-", "");
      });
    }
  }
}
