import 'package:fl_chart/fl_chart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class Graphdemoscreen extends StatefulWidget {
  const Graphdemoscreen({super.key});

  @override
  State<Graphdemoscreen> createState() => _GraphdemoscreenState();
}

class _GraphdemoscreenState extends State<Graphdemoscreen> {
  int selectedYear = DateTime.now().year;
  int selectedMonth = DateTime.now().month;
  List<WeightData> weightData = [];

  @override
  void initState() {
    super.initState();
    _generateWeightData();
  }

  void _generateWeightData() {
    setState(() {
      weightData = [
        WeightData(date: DateTime(2025, 11, 1), weight: 65.2),
        WeightData(date: DateTime(2025, 11, 2), weight: 65.1),
        WeightData(date: DateTime(2025, 11, 3), weight: 65.0),

        WeightData(date: DateTime(2025, 11, 7), weight: 64.8),
        WeightData(date: DateTime(2025, 11, 8), weight: 64.7),
        WeightData(date: DateTime(2025, 11, 9), weight: 64.6),

        WeightData(date: DateTime(2025, 11, 20), weight: 64.0),
        WeightData(date: DateTime(2025, 11, 21), weight: 63.9),
        WeightData(date: DateTime(2025, 11, 22), weight: 63.8),
        WeightData(date: DateTime(2025, 11, 23), weight: 63.9),
        WeightData(date: DateTime(2025, 11, 24), weight: 63.8),

        WeightData(date: DateTime(2025, 11, 28), weight: 63.5),
        WeightData(date: DateTime(2025, 11, 29), weight: 63.5),
        WeightData(date: DateTime(2025, 11, 30), weight: 63.4),
      ];
    });
  }

  @override
  Widget build(BuildContext context) {
    final months = List.generate(12, (i) => i + 1);
    final years = List.generate(10, (i) => 2020 + i);

    return Scaffold(
      appBar: AppBar(title: const Text("Weight Management Chart")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SizedBox(height: 20),

            SizedBox(
              height: 250,
              child: WeightLineChart(weightData: weightData),
            ),
            GestureDetector(
              child: Text("Clear and add new data"),
              onTap: () {
                setState(() {
                  weightData.clear();
                  weightData.addAll([
                    WeightData(date: DateTime(2025, 11, 1), weight: 65.2),
                    WeightData(date: DateTime(2025, 11, 4), weight: 65.0),
                    WeightData(date: DateTime(2025, 11, 5), weight: 64.9),
                    WeightData(date: DateTime(2025, 11, 6), weight: 64.8),
                    WeightData(date: DateTime(2025, 11, 7), weight: 64.8),
                    WeightData(date: DateTime(2025, 11, 17), weight: 63.5),
                    WeightData(date: DateTime(2025, 11, 19), weight: 63.4),
                    WeightData(date: DateTime(2025, 11, 25), weight: 65.2),
                    WeightData(date: DateTime(2025, 11, 30), weight: 65.1),
                  ]);
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}

class WeightLineChart extends StatelessWidget {
  final List<WeightData> weightData;

  const WeightLineChart({super.key, required this.weightData});

  @override
  Widget build(BuildContext context) {
    final double minWeight =
    weightData.map((e) => e.weight).reduce((a, b) => a < b ? a : b);

    final double maxWeight =
    weightData.map((e) => e.weight).reduce((a, b) => a > b ? a : b);

    const double yPadding = 2;

    final double range = maxWeight - minWeight;
    final double interval = getDynamicInterval(range);

    final double minY = _roundDown(minWeight, interval);
    final double maxY = _roundUp(maxWeight, interval);



    return LineChart(
      LineChartData(
        minY: minY,
        maxY: maxY,

        gridData: FlGridData(
          show: true,
          drawVerticalLine: true,
          horizontalInterval: interval,
          verticalInterval: 5,
          getDrawingVerticalLine: (_) =>
              FlLine(color: Colors.black.withAlpha(20), strokeWidth: 1),
          getDrawingHorizontalLine: (_) =>
              FlLine(color: Colors.black.withAlpha(20), strokeWidth: 1),
        ),

        titlesData: FlTitlesData(
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 40,
              interval: interval,

              getTitlesWidget: _buildLeftTitle,
            ),
          ),

          rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),

          topTitles:
          AxisTitles(sideTitles: SideTitles(showTitles: false)),

          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              interval: 1,
              getTitlesWidget: _buildBottomTitle,
            ),
          ),
        ),

        borderData: FlBorderData(
          show: true,
          border: Border(
            bottom:
            BorderSide(color: Colors.black.withAlpha(5), width: 1),
            left: BorderSide.none,
            right: BorderSide.none,
            top: BorderSide.none,
          ),
        ),

        lineBarsData: [_buildLineBarData()],
        lineTouchData: _buildTouchData(),
      ),
    );
  }

  // ---------------- LEFT Y TITLE ----------------
  Widget _buildLeftTitle(double value, TitleMeta meta) {
    return SideTitleWidget(
      meta: meta,
      space: 8,
      child: Text(
        value.toStringAsFixed(1),
        style: GoogleFonts.poppins(
          fontSize: 10.sp,
          color: const Color(0xff7A7A7A),
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  // ---------------- BOTTOM X TITLE ----------------
  Widget _buildBottomTitle(double value, TitleMeta meta) {
    final index = value.toInt();

    if (index < 0 || index >= weightData.length) {
      return const SizedBox.shrink();
    }

    return SideTitleWidget(
      meta: meta,
      space: 6,
      child: Text(
        weightData[index].date.day.toString(),
        style: GoogleFonts.raleway(
          fontSize: 12.sp,
          color: const Color(0xff7A7A7A),
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  // ---------------- INTERVAL LOGIC ----------------
  double getDynamicInterval(double range) {
    if (range <= 1) return 0.1;
    if (range <= 3) return 0.5;
    if (range <= 6) return 1;
    if (range <= 12) return 2;
    if (range <= 25) return 5;
    return 10;
  }

  // ---------------- ROUNDING HELPERS ----------------
  double _roundDown(double value, double interval) {
    return (value / interval).floor() * interval;
  }

  double _roundUp(double value, double interval) {
    return (value / interval).ceil() * interval;
  }

  // ---------------- LINE DATA ----------------
  LineChartBarData _buildLineBarData() {
    return LineChartBarData(
      isCurved: false,
      barWidth: 3,
      color: const Color(0xFFD9D9D9),
      spots: weightData
          .asMap()
          .entries
          .map((e) => FlSpot(e.key.toDouble(), e.value.weight))
          .toList(),
      dotData: FlDotData(
        show: true,
        getDotPainter: (_, __, ___, ____) => FlDotCirclePainter(
          radius: 3,
          color: Colors.white,
          strokeWidth: 2,
          strokeColor: const Color(0xff2F9D8E),
        ),
      ),
      // Ã°Å¸â€Â¥ FILL COLOR
      belowBarData: BarAreaData(
        show: true,
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            const Color(0xff2F9D8E).withValues(alpha: 0.4),
            const Color(0xff2F9D8E).withValues(alpha: 0.05),
          ],
        ),
      ),
    );
  }

  // ---------------- TOUCH & TOOLTIP ----------------
  LineTouchData _buildTouchData() {
    return LineTouchData(
      enabled: true,
      touchTooltipData: LineTouchTooltipData(
        getTooltipColor: (_) => Colors.black,
        getTooltipItems: (spots) => spots.map((e) {
          final date = weightData[e.x.toInt()].date;
          return LineTooltipItem(
            "${DateFormat('MMM d').format(date)}\n${e.y.toStringAsFixed(2)} kg",
            TextStyle(color: Colors.white, fontSize: 10.sp),
          );
        }).toList(),
      ),
      getTouchedSpotIndicator: (barData, spotIndexes) {
        return spotIndexes.map((index) {
          return TouchedSpotIndicatorData(
            FlLine(color: Colors.black.withAlpha(63), strokeWidth: 5.w),
            FlDotData(
              getDotPainter:
                  (spot, percent, barData, index) =>
                  FlDotCirclePainter(
                    radius: 5,
                    color: Colors.black,
                    strokeWidth: 2,
                    strokeColor: const Color(0xff2F9D8E),
                  ),
            ),
          );
        }).toList();
      },
    );
  }
}

class WeightData {
  final DateTime date;
  final double weight;

  WeightData({required this.date, required this.weight});
}
