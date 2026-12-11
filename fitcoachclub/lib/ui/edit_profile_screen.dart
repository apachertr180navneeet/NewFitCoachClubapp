import 'dart:io';

import 'package:fitcoachclub/utils/show_toast.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../apiModel/viewProfileModel/view_profile_response_model.dart';
import '../network/api_helper.dart';
import '../utils/pref_keys.dart';
import '../utils/progress_dialog.dart';
import '../utils/shared_pref_service.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  ProgressDialog? _dialog;

  @override
  void initState() {
    super.initState();
    _dialog = ProgressDialog(context: context);
    getProfile();
  }

  final ImagePicker _picker = ImagePicker();
  XFile? _imageFile;
  String loginProfilePic = "";
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _mobileNumberController = TextEditingController();
  final TextEditingController _currentWeightController = TextEditingController();
  final TextEditingController _goalWeightController = TextEditingController();

  Future<void> _pickImage(ImageSource source) async {
    final XFile? pickedFile = await _picker.pickImage(source: source);
    if (pickedFile != null) {
      setState(() {
        _imageFile = pickedFile;
      });
    }
  }

  void _showImageSourceActionSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return SafeArea(
          child: Wrap(
            children: <Widget>[
              ListTile(
                leading: const Icon(Icons.photo_library),
                title: const Text('Photo Library'),
                onTap: () {
                  _pickImage(ImageSource.gallery);
                  Navigator.of(context).pop();
                },
              ),
              ListTile(
                leading: const Icon(Icons.photo_camera),
                title: const Text('Camera'),
                onTap: () {
                  _pickImage(ImageSource.camera);
                  Navigator.of(context).pop();
                },
              ),
            ],
          ),
        );
      },
    );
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
            'Edit Profile',
            style: GoogleFonts.raleway(
              color: Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: true,
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 20),
              Center(
                child: Stack(
                  children: [
                    CircleAvatar(
                      radius: 60,
                      backgroundColor: const Color(0xff2F9D8E),
                      child: CircleAvatar(
                        radius: 57,
                        backgroundImage:
                            _imageFile == null
                                ? NetworkImage(loginProfilePic) // Placeholder
                                : FileImage(File(_imageFile!.path))
                                    as ImageProvider,
                      ),
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: GestureDetector(
                        onTap: () => _showImageSourceActionSheet(context),
                        child: const CircleAvatar(
                          radius: 20,
                          backgroundColor: Color(0xff2F9D8E),
                          child: Icon(Icons.camera_alt, color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 40),
              _buildTextField(
                label: 'Name',
                hint: 'Enter your name',
                controller: _nameController,
              ),
              const SizedBox(height: 20),
              _buildTextField(
                label: 'Mobile Number',
                hint: 'Enter your mobile number',
                keyboardType: TextInputType.phone,
                controller: _mobileNumberController,
              ),
              const SizedBox(height: 20),
              _buildTextField(
                label: 'Joining Weight (in KG)',
                hint: 'Enter your joining weight (in KG)',
                keyboardType: TextInputType.number,
                controller: _currentWeightController,
                isDisable: true
              ),
              const SizedBox(height: 20),
              _buildTextField(
                label: 'Your Goal (in KG)',
                hint: 'Enter your goal weight (in KG)',
                keyboardType: TextInputType.number,
                controller: _goalWeightController,
                  isDisable: true
              ),
              const SizedBox(height: 40),
              ElevatedButton(
                onPressed: () async{
                  var file = _imageFile != null ? File(_imageFile!.path) : null;
                  File? compressedFile = await compressImage(file);
                  if(compressedFile !=null) {
                    updateProfile(compressedFile);
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xff2F9D8E),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                child: Text(
                  'Update your profile',
                  style: GoogleFonts.raleway(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
            ],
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
              borderSide: const BorderSide(color: Color(0xff2F9D8E)),
            ),
          ),
        ),
      ],
    );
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
        _nameController.text = apiResponse.data?.data?.name ?? "";
        _mobileNumberController.text = apiResponse.data?.data?.mobileNumber ?? "";
        _currentWeightController.text = (apiResponse.data?.data?.currentWeight ?? 0).toString();
        _goalWeightController.text = (apiResponse.data?.data?.weightGoal ?? 0).toString();
        loginProfilePic =
            "https://fitcoachclub.com/storage/app/uploads/images/users/${apiResponse.data?.data?.profileImage}";
      });
    }
  }

  Future<void> updateProfile(File? file) async {
    _dialog?.show();
    var apiResponse = await ApiHelper.uploadMultipart(
      endpoint: "https://fitcoachclub.com/api/users/update-profile",
      fieldName: "profile_image",
      file: file,
      fields: {
        'name': _nameController.text.toString(),
        'mobile_number': _mobileNumberController.text.toString(),
        'current_weight': _currentWeightController.text.toString(),
        'weight_goal': _goalWeightController.text.toString(),
      },
    );
    if (!mounted) return;
    if (apiResponse.statusCode == 200) {
      _dialog?.hide();
      ShowToast.showToast(
        context: context,
        message: "Profile Updated Successfully",
      );
    }
  }
}
