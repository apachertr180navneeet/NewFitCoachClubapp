import 'dart:ffi';
import 'dart:io';

import 'package:fitcoachclub/apiModel/GenericModel/GenericResponseModel.dart';
import 'package:fitcoachclub/ui/WeightImagePage.dart';
import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../network/ApiHelper.dart';
import '../utils/PrefKeys.dart';
import '../utils/ProgressDialog.dart';
import '../utils/SharedPrefService.dart';
import '../utils/ShowToast.dart';

class WeightSettingPage extends StatefulWidget {
  const WeightSettingPage({super.key});

  @override
  State<WeightSettingPage> createState() => _WeightSettingPageState();
}

class _WeightSettingPageState extends State<WeightSettingPage> {
  ProgressDialog? _dialog;
  var weightTextController = TextEditingController();
  @override
  void initState() {
    super.initState();
    _dialog = ProgressDialog(context: context);
  }
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      bottom: Platform.isAndroid,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Scaffold(
          resizeToAvoidBottomInset: true,
          backgroundColor: Color(0xFFFDFFF1),
          appBar: AppBar(
            backgroundColor: Color(0xFFFDFFF1),
            elevation: 0,
            leading: IconButton(
              icon: Icon(Icons.arrow_back, color: Colors.black),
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
          body: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(height: 20),
                  Text(
                    'Weight Setting',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.raleway(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Change your goal or view your measurements history',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.raleway(
                      fontSize: 16,
                      color: Colors.black54,
                    ),
                  ),
                  SizedBox(height: 40),
                  _buildOptionCard(context, 'Update your weight', () {
                    Get.bottomSheet(
                      isScrollControlled: true,
                      Container(
                        padding: EdgeInsets.all(20),
                        height: 300,
                        width: double.infinity,
                        color: Colors.white,
                        child: Column(
                          children: [
                            SizedBox(height: 20),
                            Text(
                              "Update your today's weight",
                              textAlign: TextAlign.center,
                              style: GoogleFonts.raleway(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 20),
                            _buildTextField(
                              label: "",
                              hint: "Please enter your weight",
                              keyboardType: TextInputType.number,
                              controller: weightTextController,
                            ),
                            SizedBox(height: 20),
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton(
                                onPressed: () async{
                                 var response =  await updateTodayWeight(weightTextController.text.toString().trim());
                                 if(response==true){
                                   weightTextController.text = "";
                                   Get.back();
                                 }
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFFE1FE13),
                                  padding: const EdgeInsets.symmetric(vertical: 16),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                child: Text(
                                  'Save',
                                  style: GoogleFonts.raleway(
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
                  SizedBox(height: 20),
                  _buildOptionCard(context, 'Update goal', () {}),
                  SizedBox(height: 20),
                  _buildOptionCard(context, 'Enter your weight image', () {
                    Get.to(() => WeightImagePage());
                  }),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildOptionCard(
    BuildContext context,
    String title,
    VoidCallback onTap,
  ) {
    return Card(
      elevation: 2,
      shadowColor: Colors.grey.withValues(alpha: 0.1),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
      child: InkWell(
        onTap: () {
          onTap();
        },
        borderRadius: BorderRadius.circular(16.0),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 24.0),
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: GoogleFonts.raleway(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required String label,
    required String hint,
    TextInputType keyboardType = TextInputType.text,
    TextEditingController? controller,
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
          controller: controller,
          keyboardType: keyboardType,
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
  Future<bool> updateTodayWeight(String weight) async{
    _dialog?.show();
    int attendanceId = await SharedPrefService.getInt(PrefKeys.ATTENDANCE_ID) ?? 0;
    var apiResponse = await ApiHelper.postRequest(
      url: "https://fitcoachclub.com/api/attendence/update-weight",
      body: {"weight": weight,"attendence_id": attendanceId.toString()},
      fromJson: (json) => GenericResponseModel.fromJson(json),
    );
    if (!mounted) return false;
    if (apiResponse.statusCode == 200) {
      _dialog?.hide();
      if(apiResponse.data?.status==true){
        ShowToast.showToast(context: context, message: apiResponse.data?.message ?? "");
        return true;
      }else{
        ShowToast.showToast(context: context, message: apiResponse.errorMessage ?? "");
        return false;
      }


    }else{
      _dialog?.hide();
      return false;
    }
  }
}
