import 'package:fitcoachclub/apiModel/DashboardProfileResponseModel/DashboardProfileResponseModel.dart';
import 'package:fitcoachclub/ui/CalendarPageDemo.dart';
import 'package:fitcoachclub/utils/PrefKeys.dart';
import 'package:fitcoachclub/utils/SharedPrefService.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:focus_detector_v2/focus_detector_v2.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:marquee/marquee.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:toastification/toastification.dart';

import '../ObxController/UserController.dart';
import '../apiModel/CheckAttendanceResponse/CheckAttendanceResponseModel.dart';
import '../apiModel/GraphResponseModel/GraphResponseModel.dart';
import '../apiModel/NotificationResponseModel/NotificaitonsResponseModel.dart';
import '../apiModel/viewProfileModel/ViewProfileResponseModel.dart';
import '../models/MonthItem.dart';
import '../network/ApiHelper.dart';
import '../utils/ProgressDialog.dart';
import '../utils/ShowToast.dart';
import '../widgets/TopicTile.dart';
import 'ActivitiesListScreen.dart';
import 'GraphDemoScreen.dart';
import 'InformativeVideosScreen.dart';
import 'NewBodyCompositionScreen.dart';
import 'NotificationScreen.dart';
import 'TodaysMealPlanScreen.dart';
import 'WeightImagePage.dart';

class HomeScreenPage extends StatefulWidget {
  const HomeScreenPage({super.key});

  @override
  State<HomeScreenPage> createState() => _HomeScreenPageState();
}

class _HomeScreenPageState extends State<HomeScreenPage> {
  DateTime _selectedDate = DateTime.now();
  int? _selectedYear;
  late List<int> _years;
  List<WeightData> weightData = [];
  var is15DaySelected = true;
  var is30DaySelected = false;
  var isLoading = true;
  var loginUserName = "";
  final UserController userController = Get.put(UserController());
  ProgressDialog? _dialog;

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

  String selectedDayType = "15";
  String greetingText = "";

  String plan = "";
  String appTarget = "";
  String goalWeight = "0.0";
  String currentWeight = "0.0";
  String startingWeight = "0.0";
  String calculateWeight = "0.0";
  String daysLeft = "0";

  bool? isApiRunning = true;

  late double percentMeterValue;

  bool? isDaysApiCalledDone = false;

  String tagLine = "";

  int isWeightUploaded = 0;
  bool _hasShownLowDaysDialog = false;

  bool showRedDotOfNotification = false;

  @override
  void initState() {
    super.initState();
    percentMeterValue = 2;
    //debugPrint("CheckValueData  ${user.data?.name ?? "NullValue"}");
    _dialog = ProgressDialog(context: context);
    /*final cleaned = profileJson.replaceAll(RegExp(r'[\u0000-\u001F]+'), '');
    final user = GetWavesResponseModel.fromJson(jsonDecode(cleaned));
    user.data?.forEach((element) {
      debugPrint("CheckValueData  ${element.content ?? "EmptyValueCheck"}");
    });*/

    _years = List<int>.generate(10, (index) => DateTime.now().year - index);
    _selectedYear = _years.first;
    // Ã¢Å“â€¦ Auto-select current month
    final currentMonth = DateTime.now().month.toString().padLeft(2, '0');

    _selectedMonth = _months.firstWhere((month) => month.value == currentMonth);
    getGraphData(
      month: DateTime.now().month.toString(),
      year: DateTime.now().year.toString(),
      days: selectedDayType,
    );
    getUserData();
    getNotifications(1);
    getProfile();
    isLoading = true;
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
        debugPrint("SelectedDateeee $_selectedDate");
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return FocusDetector(
      onFocusGained: () {
        setState(() {

        });
      },
      child: ScreenUtilInit(
        designSize: Size(393, 852),
        minTextAdapt: true,
        splitScreenMode: true,
        builder:
            (_, screenContext) => Scaffold(
              backgroundColor: const Color(0xFFF2FFFD),
              appBar: AppBar(
                backgroundColor: Color(0xFFF2FFFD),
                surfaceTintColor: Colors.transparent,
                // disable dull overlay
                elevation: 0,
                leading: getDayWidget(),
                title: Center(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        'Weight Progress',
                        style: GoogleFonts.poppins(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 20.sp,
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Meal plan: ',
                            style: GoogleFonts.poppins(
                              color: Colors.black,
                              fontSize: 14.sp,
                            ),
                          ),

                          Expanded(
                            child:
                                (plan.trim().isEmpty)
                                    ? const SizedBox() // or Text('-')
                                    : SizedBox(
                                      height: 20,
                                      child: Marquee(
                                        text: plan,
                                        style: GoogleFonts.poppins(
                                          color: Colors.black,
                                          fontSize: 12.sp,
                                          fontWeight: FontWeight.bold,
                                        ),
                                        velocity: 25,
                                        blankSpace: 40,
                                      ),
                                    ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                actions: [
                  Container(
                    margin: EdgeInsets.only(right: 12.w),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Color(0xffDFE1E7)),
                    ),
                    child: Stack(
                      children: [
                        IconButton(
                          icon: const Icon(
                            Icons.notifications_none,
                            color: Colors.black,
                          ),
                          onPressed: () {
                            Get.to(() => Notificationscreen());
                          },
                        ),
                        Visibility(
                          visible: showRedDotOfNotification,
                          child: Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.red,
                            ),
                            width: 12.w,
                            height: 12.h,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              body: SingleChildScrollView(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: GestureDetector(
                        onTap: () {
                          checkAttendance();
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 20.w,
                            vertical: 10.h,
                          ),
                          decoration: BoxDecoration(
                            color: Color(0xffE3FFFB),
                            border: Border.all(color: Colors.black, width: 1.w),
                            borderRadius: BorderRadius.circular(20.r),
                          ),
                          child: Text(
                            'Enter your today\'s weight',
                            style: GoogleFonts.poppins(
                              color: Colors.black,
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ).marginOnly(top: 23.h),
                      ),
                    ),
                    SizedBox(height: 24.h),
                    Center(
                      child: Text(
                        loginUserName,
                        style: GoogleFonts.poppins(
                          color: Colors.black,
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Center(
                      child: RichText(
                        textAlign: TextAlign.center,
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: tagLine,
                              style: GoogleFonts.poppins(
                                color: Colors.black,
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            TextSpan(
                              text: '${appTarget}Kg',
                              style: GoogleFonts.poppins(
                                color: Colors.black,
                                fontSize: 13.sp,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 10.h),
                    Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16.r),
                      ),
                      color: Color(0xFFF2FFFD),
                      elevation: 5,
                      child: Container(
                        padding: EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Color(0xFFF2FFFD),
                          borderRadius: BorderRadius.circular(16.r),
                          border: Border.all(
                            color: Colors.black.withAlpha(18),
                            width: 2.w,
                          ),
                        ),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  width: 120.w, // double the radius
                                  height: 120.h,
                                  decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                    gradient: LinearGradient(
                                      colors: [
                                        Color(0xff353A40),
                                        Color(0xff121416),
                                      ],
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                    ),
                                  ),
                                  child: CircularPercentIndicator(
                                    radius: 50.r,
                                    lineWidth: 10.w,
                                    percent: calculateRemainingPercent(
                                      startingWeight: double.parse(
                                        startingWeight,
                                      ),
                                      currentWeight: double.parse(
                                        currentWeight,
                                      ),
                                      goalWeight: double.parse(goalWeight),
                                    ),
                                    animation: true,
                                    animationDuration: 2000,
                                    progressBorderColor: Colors.white,

                                    linearGradient: LinearGradient(
                                      colors: [Colors.red, Colors.red],
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                    ),
                                    backgroundColor: Color(0xff2F9D8E),

                                    circularStrokeCap: CircularStrokeCap.square,

                                    center: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          calculateWeight, // 25.00
                                          style: GoogleFonts.poppins(
                                            color: Colors.white,
                                            fontSize: 15.sp,
                                            fontWeight: FontWeight.w800,
                                          ),
                                        ),
                                        Text(
                                          "kg",
                                          style: GoogleFonts.poppins(
                                            color: Color(0xff8C8C8C),
                                            fontSize: 13.sp,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    Row(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Text(
                                            'Current Weight',
                                            style: GoogleFonts.poppins(
                                              color: Colors.black,
                                              fontSize: 12.sp,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                          Container(
                                            padding: EdgeInsets.symmetric(
                                              horizontal: 20.w,
                                              vertical: 8.h,
                                            ),
                                            decoration: BoxDecoration(
                                              color: Colors.transparent,
                                              borderRadius:
                                                  BorderRadius.circular(20.r),
                                            ),
                                            child: Text(
                                              '$currentWeight kg',
                                              style: GoogleFonts.poppins(
                                                color: Colors.black,
                                                fontSize: 15.sp,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),

                                    SizedBox(height: 16.h),
                                    Container(
                                      width: 187.w,
                                      height: 2.h,
                                      color: Colors.black,
                                    ),
                                    SizedBox(height: 16.h),
                                    Row(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Text(
                                            'Goal Weight',
                                            style: GoogleFonts.poppins(
                                              color: Colors.black,
                                              fontSize: 12.sp,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                          Container(
                                            padding: EdgeInsets.symmetric(
                                              horizontal: 20.w,
                                              vertical: 8.h,
                                            ),
                                            child: Text(
                                              '$goalWeight kg',
                                              style: GoogleFonts.poppins(
                                                color: Colors.black,
                                                fontSize: 15.sp,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                  ],
                                ),

                                // Placeholder for the circular progress indicator
                              ],
                            ),
                            greetingTexts(),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 16.h),
                    Center(
                      child: Text(
                        'Weight Track',
                        style: GoogleFonts.poppins(
                          color: Colors.black,
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w700,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    SizedBox(height: 16.h),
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
                                    getGraphData(
                                      month: (_selectedMonth?.value).toString(),
                                      year: _selectedYear.toString(),
                                      days: selectedDayType,
                                    );
                                  });

                                  // Ã¢Å“â€¦ Month value like 01, 02, 03
                                  debugPrint(
                                    "Selected Month Value: ${newValue?.value}",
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
                                  });
                                  getGraphData(
                                    month: (_selectedMonth?.value).toString(),
                                    year: _selectedYear.toString(),
                                    days: selectedDayType,
                                  );
                                },
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 16.0.h),
                    // Placeholder for the graph
                    SizedBox(height: 250.h, child: createGraph()),
                    SizedBox(height: 16.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Date",
                          style: GoogleFonts.poppins(
                            color: Colors.black,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(width: 10.w),
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              is15DaySelected = true;
                              is30DaySelected = false;
                              selectedDayType = "15";
                            });
                            getGraphData(
                              month: (_selectedMonth?.value).toString(),
                              year: _selectedYear.toString(),
                              days: selectedDayType,
                            );
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 10.w,
                              vertical: 4.h,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10.r),
                              color:
                                  is15DaySelected
                                      ? Color(0xff2F9D8E)
                                      : Colors.black.withValues(alpha: 0.5),
                            ),
                            child: Text(
                              "15 Day",
                              style: GoogleFonts.poppins(
                                color:
                                    is15DaySelected
                                        ? Colors.white
                                        : Colors.white,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 10.w),
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              is15DaySelected = false;
                              is30DaySelected = true;
                              selectedDayType = "30";
                            });
                            getGraphData(
                              month: (_selectedMonth?.value).toString(),
                              year: _selectedYear.toString(),
                              days: selectedDayType,
                            );
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 10.w,
                              vertical: 4.h,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10.r),
                              color:
                                  is30DaySelected
                                      ? Color(0xff2F9D8E)
                                      : Colors.black.withValues(alpha: 0.5),
                            ),
                            child: Text(
                              "30 Day",
                              style: GoogleFonts.poppins(
                                color:
                                    is30DaySelected
                                        ? Colors.white
                                        : Colors.white,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 16.0.h),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xff2F9D8E),
                          padding: EdgeInsets.symmetric(vertical: 16.h),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(5.r),
                          ),
                        ),
                        onPressed: () {
                          Get.to(() => Calendarpagedemo());
                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'View Attendance',
                              style: GoogleFonts.poppins(
                                fontSize: 15.sp,
                                color: Colors.white,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            SizedBox(width: 20.w),
                            Icon(Icons.arrow_forward, color: Colors.white),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 16.0.h),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.black,
                          padding: EdgeInsets.symmetric(vertical: 16.h),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(5.r),
                          ),
                        ),
                        onPressed: () {
                          Get.to(() => Newbodycompositionscreen());
                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Body Composition',
                              style: GoogleFonts.poppins(
                                fontSize: 15.sp,
                                color: Colors.white,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            SizedBox(width: 20.w),
                            Icon(Icons.arrow_forward, color: Colors.white),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 16.0.h),
                    GestureDetector(
                      onTap: () {
                        Get.to(() => Activitieslistscreen());
                      },
                      child: TopicTile(
                        imageUrl:
                            "https://www.myprotein.co.in/images?url=https://blogscdn.thehut.net/app/uploads/sites/495/2020/05/iStock-1149242526_1590743557.jpg&auto=avif&width=2121&fit=crop",
                        title: "Events & Activities",
                        width: 350.w,
                      ),
                    ),
                    SizedBox(height: 8.0.h),
                    Row(
                      children: [
                        GestureDetector(
                          onTap: () {
                            Get.to(() => Todaysmealplanscreen());
                          },
                          child: TopicTile(
                            imageUrl:
                                "https://img.freepik.com/free-photo/young-happy-athletic-woman-having-fruit-smoothie-breakfast-kitchen_637285-6196.jpg?semt=ais_hybrid&w=740&q=80",
                            title: "Today's Meal Plan",
                          ),
                        ),
                        SizedBox(width: 10.w),
                        GestureDetector(
                          onTap: () {
                            Get.to(() => Informativevideosscreen());
                          },
                          child: TopicTile(
                            imageUrl:
                                "https://fitnesscfgyms.com/wp-content/uploads/2021/12/arm-exercises.jpeg",
                            title: "Informative\nVideos",
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
      ),
    );
  }

  Widget createGraph() {
    if (weightData.isNotEmpty) {
      /*weightData.clear();
      weightData.addAll([
        WeightData(date: DateTime(2026, 01, 01), weight: 65.2), // Thu
        WeightData(date: DateTime(2026, 01, 02), weight: 65.1),
        WeightData(date: DateTime(2026, 01, 03), weight: 65.1),

        // 04 Sunday skipped

        WeightData(date: DateTime(2026, 01, 05), weight: 65.0),
        WeightData(date: DateTime(2026, 01, 06), weight: 64.9),
        WeightData(date: DateTime(2026, 01, 07), weight: 64.9),
        WeightData(date: DateTime(2026, 01, 08), weight: 64.8),
        WeightData(date: DateTime(2026, 01, 09), weight: 64.8),
        WeightData(date: DateTime(2026, 01, 10), weight: 64.9), // slight fluctuation

        // 11 Sunday skipped

        WeightData(date: DateTime(2026, 01, 12), weight: 64.7),
        WeightData(date: DateTime(2026, 01, 13), weight: 64.7),
        WeightData(date: DateTime(2026, 01, 14), weight: 64.6),
        WeightData(date: DateTime(2026, 01, 15), weight: 64.6),
        WeightData(date: DateTime(2026, 01, 16), weight: 64.6),
        WeightData(date: DateTime(2026, 01, 17), weight: 64.5),

        // 18 Sunday skipped

        WeightData(date: DateTime(2026, 01, 19), weight: 64.5),
        WeightData(date: DateTime(2026, 01, 20), weight: 64.4),
        WeightData(date: DateTime(2026, 01, 21), weight: 64.4),
        WeightData(date: DateTime(2026, 01, 22), weight: 64.4), // plateau
        WeightData(date: DateTime(2026, 01, 23), weight: 64.3),
        WeightData(date: DateTime(2026, 01, 24), weight: 64.3),

        // 25 Sunday skipped

        WeightData(date: DateTime(2026, 01, 26), weight: 64.2),
        WeightData(date: DateTime(2026, 01, 27), weight: 64.2),
        WeightData(date: DateTime(2026, 01, 28), weight: 64.1),
        WeightData(date: DateTime(2026, 01, 29), weight: 64.1),
        WeightData(date: DateTime(2026, 01, 30), weight: 64.0),
        WeightData(date: DateTime(2026, 01, 31), weight: 64.0),
      ]);*/

      return WeightLineChart(weightData: weightData).marginOnly(right: 15.w);

    } else {
      return Center(
        child: Image(
          image: AssetImage('assets/images/nodata.png'),
          width: 200.w,
          height: 200.h,
          fit: BoxFit.contain,
        ),
      );
    }

    if (isLoading) {
      Future.delayed(Duration(milliseconds: 500), () {
        if (!mounted) return; // <---- FIX
        setState(() {
          isLoading = false;
        });
      });
      return const Center(
        child: CircularProgressIndicator(color: Colors.black),
      );
    } else {
      return WeightLineChart(weightData: weightData);
    }
  }

  Future<void> getUserData() async {
    loginUserName =
        await SharedPrefService.getString(PrefKeys.LOGIN_USER_NAME) ?? "";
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
        loginUserName = apiResponse.data?.data?.name ?? "";
        startingWeight = apiResponse.data?.data?.currentWeight ?? "0.0";
        debugPrint("StartingWeight  ${apiResponse.data?.data?.currentWeight}");
        debugPrint("Uplaodddddd  ${apiResponse.data?.weight_image}");
        isWeightUploaded = apiResponse.data?.weight_image ?? 0;
      });
      getDashboardData();
    }
  }

  Future<void> getDashboardData() async {
    Map<String, dynamic> body = {};
    var apiResponse = await ApiHelper.postRequest(
      url:"https://fitcoachclub.com/api/dashboard/weight",
      body: body,
      fromJson: (json) => DashboardProfileResponseModel.fromJson(json),
      maxRetries: 1,
      retryDelaySeconds: 5,
      onRetryCountdown: (sec) {
      debugPrint("CountDownTimer  $sec");
      if (sec == 1 && mounted) {

        showRetryDialog(
          context: context,
          message: "Something went wrong. Please try again.",
          onRetry: () {
            // Call your API again
            getProfile();
          },
        );
      }
      },
    );
    if (!mounted) return;
    if (apiResponse.statusCode == 200) {
      setState(() {
        plan = apiResponse.data?.mealType?.name ?? "";
        appTarget =
            apiResponse.data?.overallWeightDifference
                ?.toStringAsFixed(1)
                .toString() ??
            "";
        goalWeight = apiResponse.data?.goalWeight.toString() ?? "";
        currentWeight = apiResponse.data?.currentWeight ?? "";
        daysLeft = apiResponse.data?.days.toString() ?? "";
        tagLine = apiResponse.data?.tagline ?? "";
        isDaysApiCalledDone = true;
        double calData =
            (double.parse(apiResponse.data?.goalWeight ?? "0.0") -
                double.parse(
                  apiResponse.data?.currentWeight.toString() ?? "0.0",
                ));
        if (calData > 0) {
          calculateWeight = "+${calData.toStringAsFixed(1)}";
        } else {
          calculateWeight = calData.toStringAsFixed(1);
        }

        userController.daysLeft.value = daysLeft;

        isApiRunning = false;
      });
      _checkLowDaysAndShowDialog(apiResponse.data?.days);
    } else if (apiResponse.statusCode == 408){
      ShowToast.showToast(context: context, message: "Request time out please try again.");
    }
  }

  void _checkLowDaysAndShowDialog(int? days) {
    if (days == null) return;

    if (days <= 3 && !_hasShownLowDaysDialog && mounted) {
      _hasShownLowDaysDialog = true;

      WidgetsBinding.instance.addPostFrameCallback((_) {
        showDialog(
          context: context,
          barrierDismissible: days > 0, // Ã°Å¸Å¡Â« disable tap outside when days == 0
          builder: (_) {
            return PopScope(
              canPop: days > 0, // Ã°Å¸Å¡Â« disable back button
              child: AlertDialog(
                title: Text(
                  days == 0 ? "Plan Expired Ã¢ÂÅ’" : "Plan Ending Soon Ã¢Å¡Â Ã¯Â¸Â",
                ),
                content: Text(
                  days == 0
                      ? "Your plan has expired. Please renew to continue using the app.\n\nPlease Contact to your coach."
                      : "Your plan will expire in $days day${days == 1 ? '' : 's'}.\nPlease renew to continue using the app.",
                ),
                actions: [
                  // Show "Later" ONLY if days > 0
                  if (days > 0)
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: Text(
                        days == 0 ? "Contact to your coach." : "OK",
                        style: TextStyle(color: Colors.black),
                      ),
                    ),
                ],
              ),
            );
          },
        );
      });
    }
  }

  Future<void> checkAttendance() async {
    try {
      _dialog?.show();
      Map<String, dynamic> body = {"franchise_id": ""};
      var apiResponse = await ApiHelper.postRequest(
        url: "https://fitcoachclub.com/api/attendence/check",
        body: body,
        fromJson: (json) => CheckAttendanceResponseModel.fromJson(json),
      );
      if (!mounted) return;
      debugPrint("ApiResponse\n${apiResponse.data}");
      if (apiResponse.statusCode == 200) {
        _dialog?.hide();

        if (apiResponse.data?.status == true) {
          debugPrint("WeightImageUploaddData   $isWeightUploaded");
          if (isWeightUploaded == 1) {
            ShowToast.showToast(
              context: context,
              message: "Weight already uploaded",
              type: ToastificationType.error,
            );
          } else {
            await SharedPrefService.putInt(
              PrefKeys.ATTENDANCE_ID,
              apiResponse.data?.data?.id ?? 0,
            );
            if (!mounted) return;
            FocusScope.of(context).unfocus();
            await Future.delayed(const Duration(milliseconds: 100));
            // Get.to(() => WeightSettingPage());
            Get.to(() => WeightImagePage());
          }
        } else {
          ShowToast.showToast(
            context: context,
            message: apiResponse.errorMessage ?? "",
            type: ToastificationType.error,
          );
        }
      } else {
        _dialog?.hide();
        ShowToast.showToast(
          context: context,
          message: apiResponse.errorMessage ?? "",
          type: ToastificationType.error,
        );
      }
    } catch (e) {
      _dialog?.hide();
      debugPrint(e.toString());
    }
  }

  Future<void> getGraphData({
    required String month,
    required String year,
    required String days,
  }) async {
    Map<String, dynamic> body = {"year": year, "month": month, "days": days};
    var response = await ApiHelper.postRequest(
      url: "https://fitcoachclub.com/api/dashboard",
      body: body,
      fromJson: (json) => GraphResponseModel.fromJson(json),
    );
    if (response.statusCode == 200) {
      if (response.data?.status == true) {
        setState(() {
          weightData.clear();
          response.data?.data?.forEach((item) {
            weightData.add(
              WeightData(
                date: item.date ?? DateTime.now(),
                weight: double.parse(item.weight ?? "0.0"),
              ),
            );
          });
        });
      } else {
        setState(() {
          weightData.clear();
        });
      }
    }
  }

  /* double calculateRemainingPercent({
    required double startingWeight,
    required double currentWeight,
    required double goalWeight,
  }) {
    if (startingWeight <= goalWeight) return 0.0;

    final percent =
        (currentWeight - goalWeight) / (startingWeight - goalWeight);
    percentMeterValue= percent;
    return percent.clamp(0.0, 1.0);
  }*/

  double calculateRemainingPercent({
    required double startingWeight,
    required double currentWeight,
    required double goalWeight,
  }) {
    double percent;
    debugPrint("CheckValueData  $startingWeight");
    debugPrint("CheckValueData  $currentWeight");
    debugPrint("CheckValueData  $goalWeight");

    // Weight loss
    if (startingWeight > goalWeight) {
      percent = (currentWeight - goalWeight) / (startingWeight - goalWeight);
    }
    // Weight gain
    else if (startingWeight < goalWeight) {
      percent = (goalWeight - currentWeight) / (goalWeight - startingWeight);
    }
    // Invalid / no change
    else {
      return 0.0;
    }
    percentMeterValue = percent;

    debugPrint("CheckValueData  $percent");

    return percent.clamp(0.0, 1.0);
  }

  Widget greetingTexts() {
    debugPrint("ApiValue $isApiRunning");
    if (isApiRunning == true) {
      return Text("");
    } else {
      return Text(
        getWeightGreetingMessage(percentMeterValue),
        textAlign: TextAlign.center,
        style: GoogleFonts.poppins(
          fontSize: 15.sp,
          color: Colors.black,
          fontWeight: FontWeight.w600,
        ),
      ).marginOnly(top: 20.h, bottom: 10.h);
    }
  }

  String getWeightGreetingMessage(double remainingPercent) {
    debugPrint("DataCheck $remainingPercent");

    if (remainingPercent <= 0.001) {
      return "Ã°Å¸Å½â€° You did it! Time to maintain and shine.";
    } else if (remainingPercent <= 0.20) {
      return "Ã°Å¸â€Â¥ You are almost thereÃ¢â‚¬â€keep pushing!";
    } else if (remainingPercent <= 0.70) {
      return "Ã°Å¸â€™Âª Your every step counts. Keep going!";
    } else {
      // covers >= 0.70 AND values like 1.16, 1.5, etc.
      return "Ã°Å¸Å¡â‚¬ Every journey starts with one step.";
    }
  }

  Widget getDayWidget() {
    if (isDaysApiCalledDone == true) {
      return Container(
        margin: EdgeInsets.only(left: 12.w),
        decoration: BoxDecoration(
          color:
              double.parse(daysLeft) > 10
                  ? Color(0xff2F9D8E)
                  : Colors.redAccent,
          shape: BoxShape.circle,
          border: Border.all(color: Color(0xffDFE1E7)),
        ),
        child: Center(
          child: Text(
            daysLeft,
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontWeight: FontWeight.w500,
              fontSize: 21.sp,
            ),
          ),
        ),
      );
    } else {
      return Container(
        margin: EdgeInsets.only(left: 12.w),
        decoration: BoxDecoration(
          color: Color(0xff2F9D8E),
          shape: BoxShape.circle,
          border: Border.all(color: Color(0xffDFE1E7)),
        ),
      );
    }
  }

  Future<void> getNotifications(int page) async {
    Map<String, dynamic> body = {"page": page};
    var response = await ApiHelper.postRequest(
      url: "https://fitcoachclub.com/api/users/notifications",
      body: body,
      fromJson: (json) => NotificaitonsResponseModel.fromJson(json),
    );
    if (response.statusCode == 200) {
      if (response.data?.status == true) {
        if (response.data?.data?.data?.isNotEmpty == true) {
          setState(() {
            if ((response.data?.unreadNotification ?? 0) > 0) {
              showRedDotOfNotification = true;
            } else {
              showRedDotOfNotification = false;
            }
          });
        }
      }
    }
  }
  void showRetryDialog({
    required BuildContext context,
    required String message,
    required VoidCallback onRetry,
  }) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          title: const Text("Connection Error"),
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                onRetry();
              },
              child: const Text("Retry"),
            ),
          ],
        );
      },
    );
  }
}
