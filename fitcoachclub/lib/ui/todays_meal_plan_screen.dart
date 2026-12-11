import 'dart:io';

import 'package:fitcoachclub/apiModel/MealResponseModel/meal_response_model.dart';
import 'package:fitcoachclub/widgets/glide.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import '../network/api_helper.dart';

// 1. Custom data model for a meal plan item
class Meal {
  final String time;
  final String period;
  final String title;
  final String subtitle;
  final String calories;
  final String imageUrl;
  final bool isCompleted;

  Meal({
    required this.time,
    required this.period,
    required this.title,
    required this.subtitle,
    required this.calories,
    required this.imageUrl,
    required this.isCompleted,
  });
}

class Todaysmealplanscreen extends StatefulWidget {
  const Todaysmealplanscreen({super.key});

  @override
  State<Todaysmealplanscreen> createState() => _TodaysmealplanscreenState();
}

class _TodaysmealplanscreenState extends State<Todaysmealplanscreen> {
  // 2. Dummy data for demonstration
  final List<Meal> _meals = [];
  String? image = "";

  @override
  void initState() {
    super.initState();
    getTodaysMesal();
  }

  @override
  Widget build(BuildContext context) {
    final int completedMeals =
        _meals.where((meal) => isMealCompleted(meal.time)).length;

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
                backgroundColor: Colors.white,
                elevation: 0,
                leading: IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.black),
                  onPressed: () => Navigator.of(context).pop(),
                ),
                title: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Today\'s Meal Plan',
                      style: GoogleFonts.poppins(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      '$completedMeals/${_meals.length} Meals Completed',
                      style: GoogleFonts.poppins(
                        color: Colors.grey[600],
                        fontSize: 14.sp,
                      ),
                    ),
                  ],
                ),
              ),
              body: SingleChildScrollView(
                padding: EdgeInsets.all(14.sp),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildHeaderImage(),
                    SizedBox(height: 20.h),
                    Text(
                      'Overall Body Health',
                      style: GoogleFonts.poppins(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 12.h),
                    _buildTimeline(_meals),
                  ],
                ),
              ),
            ),
      ),
    );
  }

  Widget _buildHeaderImage() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16.0),
      child: Glide(
       imageUrl:  image ?? "",
        height: 180,
        width: double.infinity,
        fit: BoxFit.cover,
        placeholder: 'assets/images/product_placeholder.png',
      ),
    );
  }

  Widget _buildTimeline(List<Meal> meals) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: meals.length,
      itemBuilder: (context, index) {
        final meal = meals[index];
        final isLast = index == meals.length - 1;

        final isCompleted = isMealCompleted(meal.time);
        final prevCompleted =
            index > 0 ? isMealCompleted(meals[index - 1].time) : false;

        return IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              // ðŸ•’ Time Column
              SizedBox(
                width: 40.w,
                child: Text(
                  textAlign: TextAlign.center,
                  meal.period,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 12.sp,
                  ),
                ),
              ),

              // â± Timeline
              Column(
                children: [
                  Expanded(
                    child: Container(
                      width: 2.w,
                      color:
                          index == 0
                              ? Colors.transparent
                              : prevCompleted
                              ? const Color(0xff2F9D8E)
                              : Colors.grey.shade300,
                    ),
                  ),
                  Container(
                    width: 20.w,
                    height: 20.h,
                    decoration: BoxDecoration(
                      color:
                          isCompleted
                              ? const Color(0xff2F9D8E)
                              : Colors.grey.shade300,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.check, color: Colors.white, size: 12.sp),
                  ),
                  Expanded(
                    child: Container(
                      width: 2.w,
                      color:
                          isLast
                              ? Colors.transparent
                              : isCompleted
                              ? const Color(0xff2F9D8E)
                              : Colors.grey.shade300,
                    ),
                  ),
                ],
              ),

              SizedBox(width: 12.w),

              // ðŸ½ Meal Card
              Expanded(child: _buildMealCard(meal)),
            ],
          ),
        );
      },
    );
  }

  Widget _buildMealCard(Meal meal) {
    final isCompleted = isMealCompleted(meal.time);

    return Container(
      margin: const EdgeInsets.only(top: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0x33329181)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          children: [
            Row(
              children: [
                /* ClipRRect(
                  borderRadius: BorderRadius.circular(50),
                  child: Image.network(
                    meal.imageUrl,
                    width: 45,
                    height: 45,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(width: 12),*/
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        meal.title,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      Text(
                        meal.subtitle,
                        style: TextStyle(color: Colors.grey.shade600),
                      ),
                    ],
                  ),
                ),
                Container(
                  width: 22,
                  height: 22,
                  decoration: BoxDecoration(
                    color:
                        isCompleted
                            ? const Color(0xff2F9D8E)
                            : Colors.grey.shade300,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.check, color: Colors.white, size: 14),
                ),
              ],
            ),
            /* const Divider(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  meal.calories,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
                Row(
                  children: const [
                    Icon(Icons.check, color: Colors.green, size: 18),
                    SizedBox(width: 4),
                    Text("Zero"),
                  ],
                )
              ],
            ),*/
          ],
        ),
      ),
    );
  }

  bool isMealCompleted(String timeAmPm) {
    final now = DateTime.now();

    final parts = timeAmPm.split(" ");
    if (parts.length != 2) return false;

    final timeParts = parts[0].split(":");
    if (timeParts.length != 2) return false;

    int hour = int.parse(timeParts[0]);
    final int minute = int.parse(timeParts[1]);
    final String period = parts[1].toUpperCase();

    if (period == "PM" && hour != 12) hour += 12;
    if (period == "AM" && hour == 12) hour = 0;

    final mealTime = DateTime(now.year, now.month, now.day, hour, minute);

    return now.isAfter(mealTime);
  }

  Future<void> getTodaysMesal() async {
    Map<String, dynamic> body = {};
    var response = await ApiHelper.postRequest(
      url: "https://fitcoachclub.com/api/meal-type",
      body: body,
      fromJson: (json) => MealResponseModel.fromJson(json),
    );
    if (response.statusCode == 200) {
      if (response.data?.data?.description?.isNotEmpty == true) {
        setState(() {
          image = "https://fitcoachclub.com/storage/app/uploads/images/meal-types/${response.data?.data?.image}";
          response.data?.data?.description?.forEach((item) {
            _meals.add(
              Meal(
                time: item.time ?? "",
                period: formatTimeMultiline(item.time),
                title: item.title ?? "",
                subtitle: item.description ?? "",
                calories: '200 Cal',
                imageUrl: 'https://placehold.co/100x100/png',
                isCompleted: true,
              ),
            );
          });
        });
      } else {
        setState(() {
          _meals.clear();
        });
      }
    }
  }

  String formatTimeMultiline(String? time) {
    if (time == null || time.trim().isEmpty) return '';

    final parts = time.trim().split(RegExp(r'\s+'));

    if (parts.length < 2) return time; // fallback: return original

    final timePart = parts[0]; // 8:00
    final amPmPart = parts[1]; // AM / PM

    return '$timePart\n$amPmPart';
  }
}
