import 'dart:io';

import 'package:fitcoachclub/apiModel/BodyCompositionResponseModel/BodyCompositionResponseModel.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:girix_code_gauge/girix_code_gauge.dart';
import 'package:google_fonts/google_fonts.dart';

import '../network/ApiHelper.dart';
import 'DisclamerPage.dart';

class Newbodycompositionscreen extends StatefulWidget {
  const Newbodycompositionscreen({super.key});

  @override
  State<Newbodycompositionscreen> createState() =>
      _NewbodycompositionscreenState();
}

class BodyCompositionMetric {
  final IconData icon;
  final String? name;
  final String? value;
  final String unit;
  final Color color;
  final double? minValue;
  final double? maxValue;

  BodyCompositionMetric({
    required this.icon,
    required this.name,
    required this.value,
    required this.unit,
    required this.color,
    required this.minValue,
    required this.maxValue,
  });
}

class _NewbodycompositionscreenState extends State<Newbodycompositionscreen> {
  final List<BodyCompositionMetric> _metrics = [];

  bool isApiCalled = true;
  double? overAllHealth = 0;

  @override
  void initState() {
    super.initState();
    getBodyComposition();
  }

  @override
  Widget build(BuildContext context) {
    final itemWidth = MediaQuery.of(context).size.width / 2;
    final itemHeight = 150.0.h;
    final aspectRatio = itemWidth / itemHeight;
    return SafeArea(
      top: false,
      bottom: Platform.isAndroid,
      child: ScreenUtilInit(
        designSize: Size(393, 852),
        minTextAdapt: true,
        splitScreenMode: true,
        builder:
            (_, screenContext) => Scaffold(
              backgroundColor: Color(0xFFF2FFFD),
              appBar: AppBar(
                scrolledUnderElevation: 0,
                backgroundColor: Colors.white,
                elevation: 0,
                leading: IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.black),
                  onPressed: () => Navigator.of(context).pop(),
                ),
                title: Text(
                  'Body Composition',
                  style: GoogleFonts.raleway(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                centerTitle: true,
              ),
              body: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: EdgeInsets.all(16.sp),
                    color: Colors.white,
                    child: Container(
                      padding: EdgeInsets.all(14.sp),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(
                          color: Color(0x33329181),
                          width: 1.w,
                        ),
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Overall Body Health",
                            style: GoogleFonts.raleway(
                              color: Colors.black,
                              fontSize: 16.sp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 8.h),
                          GestureDetector(
                            onTap: () {
                              Get.to(() => Disclamerpage());
                            },
                            child: Text(
                              "Ã¢â€œËœ Data Sources & Disclaimer",
                              style: GoogleFonts.raleway(
                                color: Colors.blue.withValues(alpha: 0.75),
                                fontSize: 12.sp,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          Container(
                            margin: EdgeInsets.only(top: 12.h),
                            padding: EdgeInsets.all(14.sp),
                            decoration: BoxDecoration(
                              color: Color(0xffE6F3F1),
                              border: Border.all(color: Color(0x33329181)),
                              borderRadius: BorderRadius.circular(10.r),
                            ),
                            child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      "$overAllHealth/100",
                                      style: GoogleFonts.raleway(
                                        color: Colors.black.withValues(alpha: 0.74),
                                        fontSize: 22.sp,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Text(
                                      getHealthStatus(overAllHealth ?? 0),
                                      style: GoogleFonts.raleway(
                                        color: Colors.black.withValues(alpha: 0.74),
                                        fontSize: 17.sp,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 10.h),
                                threeColorLinearGauge(
                                  min: 0,
                                  max: 100,
                                  value: overAllHealth ?? 0,
                                ),
                              ],
                            ),
                          ),
                          Center(
                            child: Text(
                              textAlign: TextAlign.center,
                              style: GoogleFonts.raleway(
                                color: Colors.black.withValues(alpha: 0.74),
                                fontSize: 12.sp,
                              ),
                              "Wellness indicator for tracking progress only",
                            ).marginOnly(top: 5.h),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Text(
                    "Overall Body Health",
                    style: GoogleFonts.raleway(
                      color: Colors.black,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ).marginOnly(left: 17),
                  Expanded(
                    child: GridView.builder(
                      padding: EdgeInsets.all(12.sp),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        childAspectRatio: aspectRatio,
                      ),
                      itemCount: _metrics.length,
                      itemBuilder: (context, index) {
                        return IntrinsicHeight(
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              border: Border.all(color: Color(0x33329181)),
                              borderRadius: BorderRadius.circular(10.r),
                            ),
                            padding: EdgeInsets.all(8.sp),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              // Ã°Å¸â€Â¥ MOST IMPORTANT
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  _metrics[index].name ?? "",
                                  style: GoogleFonts.raleway(
                                    color: Colors.black.withValues(alpha: 0.74),
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                SizedBox(height: 4.h),
                                Text(
                                  "${_metrics[index].value ?? "0.0"} ${_metrics[index].unit}",
                                  style: GoogleFonts.raleway(
                                    color: Color(0xff329181),
                                    fontSize: 20.sp,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                SizedBox(height: 4.h),
                                Text(
                                  "Reference Range (WHO)\n${_metrics[index].minValue ?? 0} to ${_metrics[index].maxValue ?? 0}",
                                  style: GoogleFonts.raleway(
                                    color: Colors.black.withValues(alpha: 0.4),
                                    fontSize: 11.sp,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                SizedBox(height: 8.h),
                                _buildCard(index),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
      ),
    );
  }

  Widget _buildCard(int index) {
    if (isApiCalled) {
      return Container();
    } else {
      return threeColorLinearGauge(
        min: _metrics[index].minValue ?? 0,
        max: _metrics[index].maxValue ?? 100,
        value: double.parse(_metrics[index].value ?? "0"),
      );
    }
  }

  Future<void> getBodyComposition() async {
    Map<String, dynamic> body = {};
    var response = await ApiHelper.postRequest(
      url: "https://fitcoachclub.com/api/body-composition",
      body: body,
      fromJson: (json) => BodyCompositionResponseModel.fromJson(json),
    );
    if (response.statusCode == 200) {
      if (response.data?.data?.isNotEmpty == true) {
        setState(() {
          overAllHealth = response.data?.overallScore ?? 0;
          response.data?.data?.forEach((item) {
            final clampedValue = clampMetricValue(
              value: item.value,
              min: item.min?.toDouble() ?? 0.0,
              max: item.max?.toDouble() ?? 0.0,
            );
            _metrics.add(
              BodyCompositionMetric(
                icon: Icons.monitor_weight_outlined,
                name: item.name ?? "",
                value: clampedValue.toStringAsFixed(2),
                // always clean UI,
                unit: '',
                color: Colors.blue.shade700,
                minValue: item.min?.toDouble() ?? 0.0,
                maxValue: item.max?.toDouble() ?? 0.0,
              ),
            );
          });
          isApiCalled = false;
        });
      }
    }
  }

  String getHealthStatus(double score) {
    if (score >= 70) {
      return "Good";
    } else if (score >= 40) {
      return "Average";
    } else {
      return "Poor";
    }
  }

  double clampMetricValue({
    required double? value,
    required double? min,
    required double? max,
  }) {
    final safeMin = (min ?? 0).toDouble();
    final safeMax = (max ?? safeMin).toDouble();

    // Fix invalid range (min > max)
    final normalizedMin = safeMin <= safeMax ? safeMin : safeMax;
    final normalizedMax = safeMin <= safeMax ? safeMax : safeMin;

    final safeValue = (value ?? normalizedMin).toDouble();

    return safeValue.clamp(normalizedMin, normalizedMax);
  }

  Widget threeColorLinearGauge({
    required double min,
    required double max,
    required double value,
  }) {
    debugPrint("ValueData  $value");
    return SizedBox(
      width: double.infinity, // Ã°Å¸â€Â¥ take full grid item width
      child: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth.w; // Ã¢â€ Â grid item width

          return Stack(
            alignment: Alignment.centerLeft,
            children: [
              /// BACKGROUND SEGMENTS
              Row(
                children: [
                  Container(
                    width: width / 3.w,
                    height: 6.h,
                    color: Colors.blue,
                  ),
                  Container(
                    width: width / 3.w,
                    height: 6.h,
                    color: Colors.green,
                  ),
                  Container(width: width / 3.w, height: 6.h, color: Colors.red),
                ],
              ),

              /// PROGRESS BAR
              GxProgressLinearGauge(
                needle: LinearNeedle(
                  offset: 20,
                  enabled: true,
                  color: Colors.black,
                  size: const Size(10, 10),
                  position: LinearGaugeNeedlePosition.bottom,
                  needleType: LinearGaugeNeedleType.triangle,
                ),
                showLabel: true,
                height: 6,
                value: GaugeValue(value: value, min: min, max: max),
                style: ProgressLinearStyle(
                  color: Colors.transparent,
                  thickness: 6,
                  dense: false,
                  strokeCap: StrokeCap.square,
                  backgroundColor: Colors.transparent,
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Color _getColor(double value) {
    if (value <= 33) return Colors.green;
    if (value <= 66) return Colors.blue;
    return Colors.red;
  }
}
