import 'dart:io';

import 'package:fitcoachclub/apiModel/GenericModel/generic_response_model.dart';
import 'package:fitcoachclub/apiModel/viewProfileModel/view_profile_response_model.dart';
import 'package:fitcoachclub/network/api_helper.dart';
import 'package:fitcoachclub/ui/change_password_screen.dart';
import 'package:fitcoachclub/ui/edit_profile_screen.dart';
import 'package:fitcoachclub/ui/login_page.dart';
import 'package:fitcoachclub/utils/date_util.dart';
import 'package:fitcoachclub/utils/pref_keys.dart';
import 'package:fitcoachclub/utils/shared_pref_service.dart';
import 'package:fitcoachclub/utils/show_toast.dart';
import 'package:fitcoachclub/widgets/glide.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_swipe_button/flutter_swipe_button.dart';
import 'package:focus_detector_v2/focus_detector_v2.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:share_plus/share_plus.dart';
import 'package:toastification/toastification.dart';
import 'package:url_launcher/url_launcher.dart';

import '../utils/progress_dialog.dart';
import '../widgets/star_ratings.dart';
import 'notification_screen.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  String loginUserName = "";

  String loginProfilePic = "";
  String memberSince = "";
  String qrCode = "";
  double rating = 1;
  ProgressDialog? _dialog;
  @override
  void initState() {
    super.initState();
    _dialog = ProgressDialog(context: context);
  }

  @override
  Widget build(BuildContext context) {
    return FocusDetector(
      onFocusGained: () {
        getProfile();
      },
      child: ScreenUtilInit(
        designSize: Size(393, 852),
        minTextAdapt: true,
        splitScreenMode: true,
        builder:
            (_, screenContext) => Scaffold(
              backgroundColor: Color(0xFFF2FFFD),
              body: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildHeader(),
                    _buildProfileSection(),
                    Divider(thickness: 1.h, indent: 20, endIndent: 20),
                    SizedBox(height: 16.h),
                    _buildGeneralSection(),
                  ],
                ),
              ),
            ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      color: const Color(0xFFF2FFFD),
      padding: EdgeInsets.only(left: 20, right: 20, bottom: 24, top: 60.h),
      child: Column(
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 40.r,
                backgroundColor: Color(0xff2F9D8E),
                child: ClipOval(
                  child: SizedBox(
                    width: 72.w, // radius * 2 - padding
                    height: 72.w,
                    child: Glide(imageUrl: loginProfilePic, fit: BoxFit.cover),
                  ),
                ),
              ),
              SizedBox(width: 16.w),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    loginUserName,
                    style: GoogleFonts.raleway(
                      fontWeight: FontWeight.bold,
                      fontSize: 24.sp,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    memberSince,
                    style: GoogleFonts.raleway(
                      color: Colors.black54,
                      fontSize: 16.sp,
                    ),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: 24.h),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                Get.to(() => const EditProfileScreen());
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xff2F9D8E),
                padding: EdgeInsets.symmetric(vertical: 16.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4.r),
                ),
              ),
              child: Text(
                'Edit profile',
                style: GoogleFonts.raleway(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16.sp,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileSection() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.0.w, vertical: 0.0.h),
      child: Column(
        children: [
          GestureDetector(child: _buildMenuItem(icon: Icons.notifications_none, text: 'Notification'),onTap: (){
            Get.to(()=>Notificationscreen());
          },),
          GestureDetector(
            child: _buildMenuItem(
              icon: Icons.star_border,
              text: 'Coach/Admin Review',
            ),
            onTap: () {
              Get.bottomSheet(
                StatefulBuilder(
                  builder: (context, setModalState) {
                    return Container(
                      width: double.infinity,
                      color: Colors.white,
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SizedBox(height: 20.h),
                          Text(
                            "Please take a moment to rate and review your Coach/Admin.",
                            style: GoogleFonts.poppins(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                              fontSize: 15.sp,
                            ),
                          ),
                          SizedBox(height: 20.h),
                          StarRatings(
                            starCount: 5,
                            rating: rating,
                            filledIcon: const Icon(
                              Icons.star,
                              color: Colors.amber,
                              size: 50,
                            ),
                            emptyIcon: const Icon(Icons.star_border, size: 50),
                            size: 60,
                            onRatingChanged: (value) {
                              setModalState(() {
                                rating = value;
                              });
                            },
                          ),
                          SizedBox(height: 20.h),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: () {
                                reviewYourCoach(rating);
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.black,
                                padding: EdgeInsets.symmetric(vertical: 16.h),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(4.r),
                                ),
                              ),
                              child: Text(
                                'Give Rating',
                                style: GoogleFonts.raleway(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16.sp,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 20.h),
                          Align(
                            alignment: Alignment.center,
                            child: GestureDetector(
                              onTap: () {
                                Get.back();
                              },
                              child: Text(
                                "Cancel",
                                style: GoogleFonts.poppins(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15.sp,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 20.h),
                        ],
                      ),
                    );
                  },
                ),
              );
            },
          ),
          GestureDetector(
            child: _buildMenuItem(icon: Icons.qr_code_2, text: 'Coach\'s QR Code'),
            onTap: () {
              Get.bottomSheet(
                Container(
                  padding: EdgeInsets.all(30),
                  height: 350.h,
                  width: double.infinity,
                  color: Colors.white,
                  child: Column(
                    children: [
                      Text(
                        "Scan Me",
                        style: GoogleFonts.poppins(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 20.sp,
                        ),
                      ),
                      SizedBox(
                        width: 250.w,
                        height: 250.h,
                        child: Glide(
                          fit: BoxFit.contain,
                          imageUrl: qrCode,
                          width: 100.w,
                          height: 100.h,
                          placeholder: "assets/images/product_placeholder.png",
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
          GestureDetector(
            child: _buildMenuItem(
              icon: Icons.password,
              text: 'Change Password',
            ),
            onTap: () {
              Get.to(() => ChangePasswordScreen());
            },
          ),
        ],
      ),
    );
  }

  Widget _buildGeneralSection() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.0.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(left: 16.0.w, bottom: 8.0.h),
            child: Text(
              'General',
              style: GoogleFonts.raleway(
                fontWeight: FontWeight.bold,
                fontSize: 20.sp,
              ),
            ),
          ),
          GestureDetector(
            child: _buildMenuItem(
              icon: Icons.share_outlined,
              text: 'Share Fit Coach Club App',
            ),
            onTap: () {
              shareAppStoreLink(context);
            },
          ),
          GestureDetector(
            child: _buildMenuItem(icon: Icons.star_outline, text: 'App Review'),
            onTap: () {
              openStoreForReview();
            },
          ),
          GestureDetector(
            child: _buildMenuItem(icon: Icons.logout, text: 'Log out'),
            onTap: () {
              Get.bottomSheet(
                Container(
                  width: double.infinity,
                  color: Colors.white,
                  height: 220.h,
                  padding: EdgeInsets.all(15.sp),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 10.h),
                      Text(
                        "Confirmation",
                        style: GoogleFonts.poppins(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 20.sp,
                        ),
                      ),
                      SizedBox(height: 10.h),
                      Text(
                        "Swipe to Logout",
                        style: GoogleFonts.poppins(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 17.sp,
                        ),
                      ),
                      SizedBox(height: 15.h),
                      SwipeButton.expand(
                        elevationThumb: 5,
                        elevationTrack: 5,
                        thumb: Icon(
                          Icons.double_arrow_rounded,
                          color: Colors.white,
                        ),
                        activeThumbColor: Color(0xff2F9D8E),
                        activeTrackColor: Colors.black,
                        onSwipe: () async {
                          await SharedPrefService.clearAll();
                          Get.offAll(LoginPage());
                        },
                        child: Text(
                          "Swipe...",
                          style: GoogleFonts.poppins(
                            fontSize: 15.sp,
                            color: Colors.white,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      SizedBox(height: 15.h),
                      Align(
                        alignment: Alignment.center,
                        child: GestureDetector(
                          onTap: () {
                            Get.back();
                          },
                          child: Text(
                            'Cancel',
                            style: GoogleFonts.poppins(
                              fontSize: 15.sp,
                              color: Colors.black,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItem({required IconData icon, required String text}) {
    return ListTile(
      leading: Icon(icon, color: Colors.black87),
      title: Text(
        text,
        style: GoogleFonts.raleway(
          fontSize: 16.sp,
          fontWeight: FontWeight.w600,
        ),
      ),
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
        qrCode = apiResponse.data?.qr_code ?? "";
        loginUserName = apiResponse.data?.data?.name ?? "";
        loginProfilePic =
            "https://fitcoachclub.com/storage/app/uploads/images/users/${apiResponse.data?.data?.profileImage}";
        memberSince =
            "Member since ${DateUtil.format(apiResponse.data?.data?.createdAt ?? "", "MMM yyyy")}";
      });
    }
  }

  Future<void> reviewYourCoach(double rating) async {
    _dialog?.show();
    Map<String, dynamic> body = {"rating": rating.toString()};
    var apiResponse = await ApiHelper.postRequest(
      url: "https://fitcoachclub.com/api/rating/add",
      body: body,
      fromJson: (json) => GenericResponseModel.fromJson(json),
    );

    setState(() {
      this.rating = 1;
      if (apiResponse.statusCode == 200) {
        _dialog?.hide();
        if(apiResponse.data?.status==true){
          ShowToast.showToast(context: context, message: apiResponse.data?.message ?? "",type: ToastificationType.success);
        }else{
          var message = apiResponse.errorMessage ?? "";
          ShowToast.showToast(context: context, message: message,type: ToastificationType.error);
        }
        Get.back();
      }
    });
  }

  Future<void> openPlayStoreReview() async {
    final Uri url = Uri.parse(
      "https://play.google.com/store/apps/details?id=com.fitcoachclub.fitcoachclub",
    );

    if (!await launchUrl(
      url,
      mode: LaunchMode.externalApplication, // Required for Android
    )) {
      throw Exception("Could not launch Play Store");
    }
  }

  Future<void> openStoreForReview() async {
    Uri url;

    if (Platform.isAndroid) {
      // Play Store link
      url = Uri.parse(
        "https://play.google.com/store/apps/details?id=com.fitcoachclub.fitcoachclub",
      );
    } else if (Platform.isIOS) {
      // iOS App Store review link
      url = Uri.parse(
        "https://apps.apple.com/in/app/fit-coach-club/id6757948844?action=write-review",
      );
    } else {
      throw Exception("Unsupported platform");
    }

    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw Exception("Could not open Store");
    }
  }

  Future<void> shareAppStoreLink(BuildContext context) async {
    String url;

    if (Platform.isAndroid) {
      url =
      "https://play.google.com/store/apps/details?id=com.fitcoachclub.fitcoachclub";
    } else if (Platform.isIOS) {
      url = "https://apps.apple.com/in/app/fit-coach-club/id6757948844";
    } else {
      url = "https://www.yourfallbacksite.com";
    }

    final box = context.findRenderObject() as RenderBox?;

    await Share.share(
      url,
      subject: "Check out Fit Coach Club ðŸ’ª\n\n",
      sharePositionOrigin:
      box!.localToGlobal(Offset.zero) & box.size,

    );
  }

}
