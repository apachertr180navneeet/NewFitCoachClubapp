import 'dart:io';

import 'package:fitcoachclub/apiModel/ViewAttendanceResponseModel/ViewAttendanceResponseModel.dart';
import 'package:fitcoachclub/network/ApiHelper.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:toastification/toastification.dart';

import '../utils/ShowToast.dart';
import '../widgets/CalendarCombineModel.dart';

class Calendarpagedemo extends StatefulWidget {
  const Calendarpagedemo({super.key});

  @override
  State<Calendarpagedemo> createState() => _CalendarpagedemoState();
}

class _CalendarpagedemoState extends State<Calendarpagedemo> {
  final List<DateTime> disabled = [];

  final List<DateTime> present = [];

  final List<DateTime> offDates = [];

  final List<Calendarcombinemodel> arrCombineData = [];

  var selectedDateText = "";
  var isCalendarDataLoaded = true;
  var selectedMothOfCalendar = DateTime.now();
  var percentOfAttendance = 0.0;

  @override
  void initState() {
    super.initState();
    arrCombineData.clear();
    viewAttendance(
      DateTime.now().month.toString(),
      DateTime.now().year.toString(),
    );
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
            (_, screenContext) => MaterialApp(
              debugShowCheckedModeBanner: false,
              home: Scaffold(
                backgroundColor: const Color(0xFFe6f2f2),
                appBar: AppBar(
                  scrolledUnderElevation: 0,
                  backgroundColor: Colors.white,
                  elevation: 0,
                  leading: IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.black),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                  title: Text(
                    'Attendance',
                    style: GoogleFonts.poppins(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  centerTitle: true,
                ),
                body: Container(
                  height: double.infinity,
                  color: Color(0xFFe6f2f2),
                  child: Column(
                    children: [
                      SizedBox(height: 20,),
                      Center(
                        child: RichText(
                          textAlign: TextAlign.center,
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: 'Your presence in this month is ',
                                style: GoogleFonts.poppins(
                                  color: Colors.black,
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              TextSpan(
                                text: '$percentOfAttendance%',
                                style: GoogleFonts.poppins(
                                  color: Color(0xff198e52),
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      setupCalendarData(),
                      Divider(color: Colors.black.withValues(alpha: 0.1)),
                      Expanded(
                        child: ListView.builder(
                          itemCount: arrCombineData.length,
                          shrinkWrap: false,
                          itemBuilder: (context, index) {
                            return Card(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(4),
                              ),
                              color: Colors.white,
                              elevation: 1,
                              margin: EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 5,
                              ),
                              child: Container(
                                padding: EdgeInsets.symmetric(horizontal: 11.w),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                height: 50.h,

                                margin: EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 5,
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      arrCombineData[index].isPresent == true
                                          ? "Present"
                                          : "Absent",
                                      style: GoogleFonts.poppins(
                                        color:
                                            arrCombineData[index].isPresent ==
                                                    true
                                                ? Color(0xff198e52)
                                                : Colors.red,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          "Attendance count ${arrCombineData[index].count}",
                                          style: GoogleFonts.poppins(
                                            color: Colors.black,
                                            fontWeight: FontWeight.w400,
                                          ),
                                        ),
                                        Text(
                                          "${arrCombineData[index].dateTime?.day}-${arrCombineData[index].dateTime?.month}-${arrCombineData[index].dateTime?.year}",
                                          style: GoogleFonts.poppins(
                                            color: Colors.black,
                                            fontWeight: FontWeight.w400,
                                          ),
                                        ),
                                      ],
                                    ),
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
            ),
      ),
    );
  }

  Widget setupCalendarData() {
    if (isCalendarDataLoaded) {
      return Expanded(
        child: Center(child: CircularProgressIndicator(color: Colors.black)),
      );
    } else {
      return CustomCalendar(
        initialMonth: selectedMothOfCalendar,
        disabledDates: disabled,
        presentDates: present,
        offDates: offDates,
        disableWeekends: false,
        onDateSelected: (selectedDate) {
          setState(() {
            selectedDateText =
                "${selectedDate.day}-${selectedDate.month}-${selectedDate.year}";
          });

          debugPrint(
            'SelectedDateisHere: ${selectedDate.day}-${selectedDate.month}-${selectedDate.year}',
          );
        },
        onMonthChanged: (newMonth) {
          debugPrint('Month changed to: ${newMonth.month}-${newMonth.year}');
          setState(() {
            selectedMothOfCalendar = newMonth;
            viewAttendance(newMonth.month.toString(), newMonth.year.toString());
          });
        },
      );
    }
  }

  Future<void> viewAttendance(String month, String year) async {
    setState(() {
      isCalendarDataLoaded = true;
    });
    Map<String, dynamic> body = {"year": year, "month": month};
    var response = await ApiHelper.postRequest(
      url: "https://fitcoachclub.com/api/attendence",
      body: body,
      fromJson: (json) => ViewAttendanceResponseModel.fromJson(json),
    );
    if (response.statusCode == 200) {
      if (response.data?.status == true) {
        setState(() {
          present.clear();
          disabled.clear();
          arrCombineData.clear();
          List<Calendarcombinemodel> validDays;
          disabled.addAll(response.data?.data?.absentDates ?? []);
// Disabled (optional: sort if needed)
          for (final element in disabled) {
            arrCombineData.add(Calendarcombinemodel(element, false, 0));
          }

// Present
          present.addAll(response.data?.data?.presentDates ?? []);
         // present.sort((a, b) => b.compareTo(a)); // latest first

          for (final element in present) {
            arrCombineData.add(Calendarcombinemodel(element, true, 1));
          }

// FINAL SORT (important)
         /* arrCombineData.sort((a, b) {
            if (a.isPresent != b.isPresent) {
              return a.isPresent! ? -1 : 1;
            }
            return b.dateTime!.compareTo(a.dateTime!);
          });
*/

          arrCombineData.sort(
                  (a, b) => b.dateTime!.compareTo(a.dateTime!)
          );


          isCalendarDataLoaded = false;

      /*    var peresentCount = arrCombineData.where((item) => item.isPresent == true).length;
          double percentPresent = (peresentCount / arrCombineData.length) * 100;
          debugPrint("PresentcountData   ${percentPresent.toStringAsFixed(1)}");
          percentOfAttendance = double.parse(percentPresent.toStringAsFixed(1));*/


          DateTime now = DateTime.now();

          int year = int.parse(response.data?.data?.year ?? "0");
          int month = int.parse(response.data?.data?.month ?? "0");

          bool isCurrentMonth =
              year == now.year && month == now.month;

// total days to consider
          int totalDaysToConsider = isCurrentMonth ? now.day : DateUtils.getDaysInMonth(year, month);

          int presentCount = response.data!.data!.presentDates!
              .where((date) => date.day <= totalDaysToConsider)
              .length;
          double percent = totalDaysToConsider == 0
              ? 0
              : (presentCount / totalDaysToConsider) * 100;

          percentOfAttendance =
              double.parse(percent.toStringAsFixed(1));

          debugPrint("Attendance %: $percentOfAttendance");


        });
      } else {
        setState(() {
          present.clear();
          percentOfAttendance = 0.0;
          arrCombineData.clear();
          ShowToast.showToast(
            context: context,
            message: response.errorMessage ?? "",
            type: ToastificationType.error,
          );
          isCalendarDataLoaded = false;
        });
      }
    }
  }
}

class CustomCalendar extends StatefulWidget {
  final DateTime initialMonth;
  final List<DateTime> disabledDates; // Red - Absent
  final List<DateTime> presentDates; // Yellow - Present
  final List<DateTime> offDates; // Grey - Off day
  final bool disableWeekends; // Ã¢Å“â€¦ New
  final Function(DateTime) onDateSelected;
  final Function(DateTime)? onMonthChanged;

  const CustomCalendar({
    super.key,
    required this.initialMonth,
    required this.disabledDates,
    required this.presentDates,
    required this.offDates,
    required this.onDateSelected,
    this.onMonthChanged,
    this.disableWeekends = false, // Default false
  });

  @override
  State<CustomCalendar> createState() => _CustomCalendarState();
}

class _CustomCalendarState extends State<CustomCalendar> {
  late DateTime _displayedMonth;
  DateTime? _selectedDate;

  @override
  void initState() {
    super.initState();
    _displayedMonth = DateTime(
      widget.initialMonth.year,
      widget.initialMonth.month,
    );
  }

  bool _isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  bool _isDisabled(DateTime day) =>
      widget.disabledDates.any((d) => _isSameDay(d, day));

  bool _isPresent(DateTime day) =>
      widget.presentDates.any((d) => _isSameDay(d, day));

  bool _isOffDate(DateTime day) =>
      widget.offDates.any((d) => _isSameDay(d, day));

  bool _isWeekend(DateTime day) =>
      day.weekday == DateTime.saturday || day.weekday == DateTime.sunday;

  List<DateTime> _daysInMonth(DateTime month) {
    final firstDay = DateTime(month.year, month.month, 1);
    final lastDay = DateTime(month.year, month.month + 1, 0);
    return List.generate(
      lastDay.day,
      (index) => DateTime(month.year, month.month, index + 1),
    );
  }

  void _changeMonth(int offset) {
    setState(() {
      _displayedMonth = DateTime(
        _displayedMonth.year,
        _displayedMonth.month + offset,
      );
    });
    widget.onMonthChanged?.call(_displayedMonth);
  }

  @override
  Widget build(BuildContext context) {
    final days = _daysInMonth(_displayedMonth);
    final firstWeekday = days.first.weekday;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12),
      color: const Color(0xFFe6f2f2),
      child: Column(
        children: [
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                onPressed: () => _changeMonth(-1),
                icon: const Icon(Icons.arrow_back_ios, size: 20),
              ),
              Text(
                DateFormat('MMMM yyyy').format(_displayedMonth),
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              IconButton(
                onPressed: () => _changeMonth(1),
                icon: const Icon(Icons.arrow_forward_ios, size: 20),
              ),
            ],
          ),

          // Weekdays row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children:
                ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun']
                    .map(
                      (e) => Expanded(
                        child: Center(
                          child: Text(
                            e,
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    )
                    .toList(),
          ),
          const SizedBox(height: 8),

          // Calendar grid
          GridView.builder(
            padding: const EdgeInsets.all(1),
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: days.length + (firstWeekday - 1),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 7,
              crossAxisSpacing: 5,
              mainAxisSpacing: 2,
            ),
            itemBuilder: (context, index) {
              if (index < firstWeekday - 1) {
                return const SizedBox.shrink();
              }

              final day = days[index - (firstWeekday - 1)];
              final isDisabled = _isDisabled(day);
              final isPresent = _isPresent(day);
              final isOff = _isOffDate(day);
              final isWeekend = widget.disableWeekends && _isWeekend(day);
              final isSelected =
                  _selectedDate != null && _isSameDay(_selectedDate!, day);

              // --- Default Colors ---
              Color textColor = Colors.white;
              Color bgColor = Colors.grey;

              // --- Apply Conditions ---
              if (isWeekend || isOff) {
                textColor = Colors.grey;
              } else if (isDisabled) {
                textColor = Colors.white;
                bgColor = Colors.red;
              } else if (isPresent) {
                textColor = Colors.white;
                bgColor = Color(0xff198e52);
              } else if (isSelected) {
                textColor = Colors.white;
                bgColor = Colors.blue;
              }

            //  final isClickable = !(isDisabled || isOff || isWeekend);
              final isClickable =false;

              return GestureDetector(
                onTap:
                    isClickable
                        ? () {
                          setState(() {
                            _selectedDate = day;
                          });
                          widget.onDateSelected(day);
                        }
                        : null,
                child: Container(
                  decoration: BoxDecoration(
                    color: bgColor,
                    shape: BoxShape.rectangle,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    '${day.day}',
                    style: GoogleFonts.poppins(
                      color: textColor,
                      fontWeight:
                          isSelected ? FontWeight.bold : FontWeight.bold,
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
