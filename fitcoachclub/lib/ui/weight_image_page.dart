import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:toastification/toastification.dart';

import '../apiModel/GenericModel/generic_response_model.dart';
import '../network/api_helper.dart';
import '../utils/pref_keys.dart';
import '../utils/progress_dialog.dart';
import '../utils/shared_pref_service.dart';
import '../utils/show_toast.dart';

class WeightImagePage extends StatefulWidget {
  const WeightImagePage({super.key});

  @override
  State<WeightImagePage> createState() => _WeightImagePageState();
}

class _WeightImagePageState extends State<WeightImagePage> {
  final ImagePicker _picker = ImagePicker();
  XFile? _imageFile;
  var isImageAdded = false;
  ProgressDialog? _dialog;
  final TextEditingController _weightTextController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _dialog = ProgressDialog(context: context);
  }

  Future<void> _pickImage(ImageSource source) async {
    final XFile? pickedFile = await _picker.pickImage(source: source);
    if (pickedFile != null) {
      setState(() {
        _imageFile = pickedFile;
        isImageAdded = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      bottom: Platform.isAndroid,
      child: Scaffold(
        backgroundColor: const Color(0xFFF2FFFD),
        appBar: AppBar(
          scrolledUnderElevation: 0,
          backgroundColor: Colors.white,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.black),
            onPressed: () => Navigator.of(context).pop(),
          ),
          title: Text(
            'Weight Setting',
            style: GoogleFonts.raleway(
              color: Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: true,
        ),
        body: Padding(
          padding: const EdgeInsets.all(20.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Change your goal or view your measurements history',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.raleway(fontSize: 16, color: Colors.black54),
                ),
                const SizedBox(height: 10),
                _buildImageUploadSection(),
                const SizedBox(height: 10),
                _buildTextField(
                  label: "Your today's weight",
                  hint: "Enter your today's weight",
                  keyboardType: TextInputType.number,
                  controller: _weightTextController,
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () async{
                      if (_imageFile == null) {
                        ShowToast.showToast(
                          context: context,
                          message: "Please attach image.",
                          type: ToastificationType.error,
                        );
                      } else if (_weightTextController.text.isEmpty) {
                        ShowToast.showToast(
                          context: context,
                          message: "Please enter weight.",
                          type: ToastificationType.error,
                        );
                      } else {
                        var file = _imageFile != null ? File(_imageFile!.path) : null;
                        File? compressedFile = await compressImage(file);
                        if(compressedFile !=null){
                          uploadImage(compressedFile, _weightTextController.text.toString());
                        }

                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      'Upload your weight',
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<File?> compressImage(File? file) async {
    final dir = await getTemporaryDirectory();

    final targetPath = p.join(
      dir.path,
      "${DateTime.now().millisecondsSinceEpoch}.jpg",
    );

    final XFile? compressedXFile =
        await FlutterImageCompress.compressAndGetFile(
          file?.absolute.path ?? "",
          targetPath,
          quality: 40, // 0 - 100
          format: CompressFormat.jpeg,
        );

    if (compressedXFile == null) return null;

    return File(compressedXFile.path);
  }

  Widget _buildImageUploadSection() {
    return Container(
      padding: const EdgeInsets.all(10.0),
      decoration: BoxDecoration(
        color: const Color(0xFFF2FFFD),
        borderRadius: BorderRadius.circular(16.0),
      ),
      child: Column(
        children: [
          Text(
            'Enter Your Weight image',
            style: GoogleFonts.raleway(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Upload Weight image',
            style: GoogleFonts.raleway(fontSize: 16, color: Colors.black54),
          ),
          const SizedBox(height: 24),
          WeightImageBox(),
        ],
      ),
    );
  }

  Widget WeightImageBox() {
    if (isImageAdded) {
      return Stack(
        children: [
          Column(
            children: [
              SizedBox(
                height: 300,
                width: double.infinity,
                child: CustomPaint(
                  painter: DashedBorderPainter(),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      vertical: 20,
                      horizontal: 20,
                    ),
                    child: SizedBox(
                      width: double.infinity,
                      height: double.infinity,
                      child: Image(
                        image: FileImage(File(_imageFile!.path)),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          Positioned(
            top: 0,
            right: 0,
            child: GestureDetector(
              onTap: () {
                setState(() {
                  isImageAdded = false;
                  _imageFile = null;
                });
              },
              child: Container(
                width: 40.w,
                height: 40.h,
                margin: EdgeInsets.all(5),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black),
                  color: Colors.black,
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.clear, color: Colors.white),
              ),
            ),
          ),
        ],
      );
    } else {
      return CustomPaint(
        painter: DashedBorderPainter(),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
          child: Column(
            children: [
              const Icon(
                Icons.cloud_upload_outlined,
                size: 50,
                color: Colors.black54,
              ),
              const SizedBox(height: 16),
              Text(
                'Browse and chose the files you want to upload from your Phone',
                textAlign: TextAlign.center,
                style: GoogleFonts.raleway(fontSize: 14, color: Colors.black54),
              ),
              const SizedBox(height: 24),
              FloatingActionButton(
                elevation: 0,
                onPressed: () {
                  _pickImage(ImageSource.camera);
                },
                backgroundColor: Colors.black,
                child: const Icon(Icons.add, color: Colors.white, size: 30),
              ),
            ],
          ),
        ),
      );
    }
  }

  Widget _buildTextField({
    required String label,
    required String hint,
    TextInputType keyboardType = TextInputType.text,
    TextEditingController? controller,
    bool? isDisable = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.raleway(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 8),
        TextField(
          enabled: !isDisable!,
          cursorColor: Colors.black,
          controller: controller,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          inputFormatters: [
            FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d{0,2}')),
          ],
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white,
            hintText: hint,
            hintStyle: GoogleFonts.raleway(color: Colors.black38),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.0),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.0),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.0),
              borderSide: const BorderSide(color: Color(0xFFE1FE13)),
            ),
          ),
        ),
      ],
    );
  }

  Future<void> uploadImage(File? file, String weight) async {
    _dialog?.show();
    int attendanceId =
        await SharedPrefService.getInt(PrefKeys.ATTENDANCE_ID) ?? 0;
    var apiResponse = await ApiHelper.uploadMultipart(
      endpoint: "https://fitcoachclub.com/api/attendence/update-weight",
      fieldName: "weight_image",
      file: file,
      fields: {'attendence_id': attendanceId.toString(), "weight": weight},
    );
    if (!mounted) return;
    if (apiResponse.statusCode == 200) {
      _dialog?.hide();
      //  updateTodayWeight(_weightTextController.text.toString());
      ShowToast.showToast(
        context: context,
        message: "Weight upload successfully.",
        type: ToastificationType.success,
      );
      Get.back();
      //
    }
  }

  Future<bool> updateTodayWeight(String weight) async {
    _dialog?.show();
    int attendanceId =
        await SharedPrefService.getInt(PrefKeys.ATTENDANCE_ID) ?? 0;
    var apiResponse = await ApiHelper.postRequest(
      url: "https://fitcoachclub.com/api/attendence/update-weight",
      body: {"weight": weight, "attendence_id": attendanceId.toString()},
      fromJson: (json) => GenericResponseModel.fromJson(json),
    );
    if (!mounted) return false;
    if (apiResponse.statusCode == 200) {
      _dialog?.hide();
      if (apiResponse.data?.status == true) {
        ShowToast.showToast(
          context: context,
          message: apiResponse.data?.message ?? "",
        );
        Get.back();
        return true;
      } else {
        ShowToast.showToast(
          context: context,
          message: apiResponse.errorMessage ?? "",
        );
        return false;
      }
    } else {
      _dialog?.hide();
      return false;
    }
  }
}

class DashedBorderPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint =
        Paint()
          ..color = Colors.grey.shade400
          ..strokeWidth = 2
          ..style = PaintingStyle.stroke;

    const dashWidth = 8.0;
    const dashSpace = 4.0;
    double startX = 0;
    while (startX < size.width) {
      canvas.drawLine(Offset(startX, 0), Offset(startX + dashWidth, 0), paint);
      startX += dashWidth + dashSpace;
    }

    double startY = 0;
    while (startY < size.height) {
      canvas.drawLine(
        Offset(size.width, startY),
        Offset(size.width, startY + dashWidth),
        paint,
      );
      startY += dashWidth + dashSpace;
    }

    startX = size.width;
    while (startX > 0) {
      canvas.drawLine(
        Offset(startX, size.height),
        Offset(startX - dashWidth, size.height),
        paint,
      );
      startX -= dashWidth + dashSpace;
    }

    startY = size.height;
    while (startY > 0) {
      canvas.drawLine(Offset(0, startY), Offset(0, startY - dashWidth), paint);
      startY -= dashWidth + dashSpace;
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
