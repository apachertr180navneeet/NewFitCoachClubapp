import 'dart:io';
import 'dart:math' as math;

import 'package:fitcoachclub/apiModel/BMIResponseModel/BMIResponseModel.dart';
import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:syncfusion_flutter_gauges/gauges.dart';

import '../network/ApiHelper.dart';

// 1. Custom data model for a body composition metric
class BodyCompositionMetric {
  final IconData icon;
  final String name;
  final String value;
  final String unit;
  final Color color;

  BodyCompositionMetric({
    required this.icon,
    required this.name,
    required this.value,
    required this.unit,
    required this.color,
  });
}

class Bodycompositionscreen extends StatefulWidget {
  const Bodycompositionscreen({super.key});

  @override
  State<Bodycompositionscreen> createState() => _BodycompositionscreenState();
}

class _BodycompositionscreenState extends State<Bodycompositionscreen> {
  // 2. Dummy data based on the screenshot
  final List<BodyCompositionMetric> _metrics = [
    BodyCompositionMetric(
      icon: Icons.monitor_weight_outlined,
      name: 'Weight',
      value: '72.5',
      unit: 'kg',
      color: Colors.blue.shade700,
    ),
    BodyCompositionMetric(
      icon: Icons.opacity_outlined,
      name: 'Body Fat',
      value: '18.5',
      unit: '%',
      color: Colors.orange.shade700,
    ),
    BodyCompositionMetric(
      icon: Icons.fitness_center_outlined,
      name: 'Muscle Mass',
      value: '55.2',
      unit: 'kg',
      color: Colors.red.shade700,
    ),
    BodyCompositionMetric(
      icon: Icons.accessibility_new_outlined,
      name: 'Skeletal Muscle',
      value: '48.0',
      unit: 'kg',
      color: Colors.purple.shade700,
    ),
    BodyCompositionMetric(
      icon: Icons.square_foot_outlined,
      name: 'Bone Mass',
      value: '3.2',
      unit: 'kg',
      color: Colors.brown.shade700,
    ),
    BodyCompositionMetric(
      icon: Icons.water_drop_outlined,
      name: 'Hydration',
      value: '58.0',
      unit: '%',
      color: Colors.lightBlue.shade700,
    ),
    BodyCompositionMetric(
      icon: Icons.local_fire_department_outlined,
      name: 'Visceral Fat',
      value: '4.0',
      unit: '',
      color: Colors.orange.shade900,
    ),
    BodyCompositionMetric(
      icon: Icons.egg_outlined,
      name: 'Protein',
      value: '19.2',
      unit: '%',
      color: Colors.green.shade700,
    ),
    BodyCompositionMetric(
      icon: Icons.layers_outlined,
      name: 'Subcutaneous Fat',
      value: '12.1',
      unit: '%',
      color: Colors.deepOrange.shade400,
    ),
    BodyCompositionMetric(
      icon: Icons.cake_outlined,
      name: 'Metabolic Age',
      value: '26',
      unit: '',
      color: Colors.pink.shade400,
    ),
    BodyCompositionMetric(
      icon: Icons.fireplace_outlined,
      name: 'BMR',
      value: '1650',
      unit: 'kcal',
      color: Colors.orange.shade800,
    ),
  ];

  double meterValue = 0.0;

  @override
  void initState() {
    super.initState();
    getBMIData();
  }

  // Weight & Index
  String? weightValue;
  double? bmiValue;

  // Fat related
  double? bodyFatValue;
  double? visceralFatValue;
  double? subcutaneousFatValue;

  // Muscle related
  double? muscleMassValue;
  double? skeletalMuscleValue;

  // Body composition
  double? boneMassValue;
  double? hydrationValue;
  double? proteinValue;

  // Age related
  double? metabolicAgeValue;
  double? bodyAgeValue;

  // Energy
  double? bmrValue;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      bottom: Platform.isAndroid,
      child: Scaffold(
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
            style: GoogleFonts.poppins(
              color: Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: true,
        ),
        body: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            Transform(
              transform: Matrix4.translationValues(0, -80, 0),
              child: bmiRadialGauge(meterValue),
            ),
            Column(
              children: [
                metricTile(
                  icon: Icons.monitor_weight_outlined,
                  name: 'Weight',
                  value: weightValue ?? "",
                  unit: 'kg',
                ),
                metricTile(
                  icon: Icons.opacity_outlined,
                  name: 'Body Fat',
                  value: "${bodyFatValue ?? 0.0}",
                  unit: '%',
                ),
                metricTile(
                  icon: Icons.fitness_center_outlined,
                  name: 'Muscle Mass',
                  value: "${muscleMassValue ?? 0.0}",
                  unit: 'kg',
                ),
                metricTile(
                  icon: Icons.accessibility_new_outlined,
                  name: 'Skeletal Muscle',
                  value: "${skeletalMuscleValue ?? 0.0}",
                  unit: 'kg',
                ),
                metricTile(
                  icon: Icons.square_foot_outlined,
                  name: 'Bone Mass',
                  value: '3.2',
                  unit: 'kg',
                ),
                metricTile(
                  icon: Icons.water_drop_outlined,
                  name: 'Hydration',
                  value: "${boneMassValue ?? 0.0}",
                  unit: '%',
                ),
                metricTile(
                  icon: Icons.local_fire_department_outlined,
                  name: 'Visceral Fat',
                  value: "${visceralFatValue ?? 0.0}",
                  unit: '',
                ),
                metricTile(
                  icon: Icons.egg_outlined,
                  name: 'Protein',
                  value: "${proteinValue ?? 0.0}",
                  unit: '%',
                ),
                metricTile(
                  icon: Icons.layers_outlined,
                  name: 'Subcutaneous Fat',
                  value: "${subcutaneousFatValue ?? 0.0}",
                  unit: '%',
                ),
                metricTile(
                  icon: Icons.cake_outlined,
                  name: 'Metabolic Age',
                  value: "${metabolicAgeValue ?? 0.0}",
                  unit: '',
                ),
                metricTile(
                  icon: Icons.fireplace_outlined,
                  name: 'BMR',
                  value: "${bmrValue ?? 0.0}",
                  unit: 'kcal',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> getBMIData() async {
    Map<String, dynamic> body = {};
    var response = await ApiHelper.postRequest(
      url: "https://fitcoachclub.com/api/bmi-calculator",
      body: body,
      fromJson: (json) => BmiResponseModel.fromJson(json),
    );

    if (response.statusCode == 200) {
      if (response.data?.status == true) {
        setState(() {
          weightValue = response.data?.data?.weight ?? "";
          bmiValue = response.data?.data?.bmi;
          bodyFatValue = response.data?.data?.bodyFat;
          visceralFatValue = response.data?.data?.visceralFat;
          subcutaneousFatValue = response.data?.data?.subcutaneousFat;
          muscleMassValue = response.data?.data?.muscleMass;
          skeletalMuscleValue = response.data?.data?.skeletalMuscle;
          boneMassValue = response.data?.data?.boneMass;
          hydrationValue = response.data?.data?.hydration;
          proteinValue = response.data?.data?.protein;
          metabolicAgeValue = response.data?.data?.metabolicAge;
          bodyAgeValue = response.data?.data?.bodyAge;
          bmrValue = response.data?.data?.bmr;
          meterValue = bmiValue ?? 0.0;
        });
      }
    }
  }

  Widget metricTile({
    required IconData icon,
    required String name,
    required String value,
    required String unit,
  }) {
    return Column(
      children: [
        ListTile(
          leading: Icon(icon, size: 28),
          title: Text(
            name,
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.normal,
              color: Colors.black,
              fontSize: 16,
            ),
          ),
          trailing: Text(
            '$value $unit',
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.w600,
              fontSize: 18,
            ),
          ),
        ),
        const Divider(indent: 16, endIndent: 16),
      ],
    );
  }

  Widget bmiRadialGauge(double bmiValue) {
    return SfRadialGauge(
      axes: <RadialAxis>[
        RadialAxis(
          showAxisLine: true,
          axisLineStyle: AxisLineStyle(
            color: Colors.black,
            thickness: 30,
            cornerStyle: CornerStyle.bothCurve,
          ),
          canScaleToFit: true,
          minimum: 10,
          maximum: 40,
          interval: 5,
          startAngle: 180,
          endAngle: 0,
          showLastLabel: true,
          showTicks: true,
          labelOffset: 35,
          canRotateLabels: true,
          labelsPosition: ElementsPosition.inside,
          ranges: <GaugeRange>[
            GaugeRange(
              startValue: 10,
              endValue: 18.5,
              color: Colors.blue,
              startWidth: 30,
              endWidth: 30,
            ),
            GaugeRange(
              startValue: 18.5,
              endValue: 24.9,
              color: Colors.green,
              startWidth: 30,
              endWidth: 30,
            ),
            GaugeRange(
              startValue: 25,
              endValue: 29.9,
              color: Colors.orange,
              startWidth: 30,
              endWidth: 30,
            ),
            GaugeRange(
              startValue: 30,
              endValue: 40,
              color: Colors.red,
              startWidth: 30,
              endWidth: 30,
            ),
          ],

          pointers: <GaugePointer>[
            NeedlePointer(
              value: bmiValue,
              enableAnimation: true,
              needleColor: Color(0xFFDADADA),
              animationType: AnimationType.linear,
              animationDuration: 2000,
              needleLength: 0.9,
              knobStyle: const KnobStyle(
                color: Colors.white,
                borderColor: Color(0xFFDADADA),
                knobRadius: 0.06,
                borderWidth: 0.04,
              ),
              tailStyle: const TailStyle(
                color: Color(0xFFDADADA),
                width: 5,
                length: 0.15,
              ),
            ),
          ],

          annotations: <GaugeAnnotation>[
            GaugeAnnotation(
              angle: 90,
              positionFactor: 0.5,
              widget: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    bmiValue.toStringAsFixed(1),
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    getBmiStatus(bmiValue),
                    style: const TextStyle(fontSize: 14, color: Colors.black),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  String getBmiStatus(double bmi) {
    if (bmi < 18.5) return "Underweight";
    if (bmi < 25) return "Normal";
    if (bmi < 30) return "Overweight";
    return "Obese";
  }
}

// 3. Custom Painter for the Gauge
class GaugePainter extends CustomPainter {
  final double progress;

  GaugePainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height * 0.8);
    final radius = math.min(size.width / 2, size.height * 0.8) - 10;
    const startAngle = -math.pi;
    const sweepAngle = math.pi;
    const strokeWidth = 18.0;

    // Background arc
    final backgroundPaint =
        Paint()
          ..color = Colors.grey[200]!
          ..style = PaintingStyle.stroke
          ..strokeWidth = strokeWidth
          ..strokeCap = StrokeCap.round;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      sweepAngle,
      false,
      backgroundPaint,
    );

    // Progress arc
    final progressPaint =
        Paint()
          ..color = Colors.blue.shade800
          ..style = PaintingStyle.stroke
          ..strokeWidth = strokeWidth
          ..strokeCap = StrokeCap.round;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      sweepAngle * progress,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
