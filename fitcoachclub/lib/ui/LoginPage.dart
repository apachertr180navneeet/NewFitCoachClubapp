import 'dart:io';

import 'package:fitcoachclub/apiModel/LoginModel/LoginResponseModel.dart';
import 'package:fitcoachclub/network/ApiHelper.dart';
import 'package:fitcoachclub/ui/DashboardScreen.dart';
import 'package:fitcoachclub/utils/PrefKeys.dart';
import 'package:fitcoachclub/utils/SharedPrefService.dart';
import 'package:fitcoachclub/utils/ShowToast.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../utils/ProgressDialog.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool _isPasswordVisible = false;
  ProgressDialog? _dialog;
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();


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
      child: ScreenUtilInit(
        designSize: Size(393, 852),
        minTextAdapt: true,
        splitScreenMode: true,
        builder:
            (_, screenContext) => MaterialApp(
              debugShowCheckedModeBanner: false,
              home: Scaffold(
                body: Container(
                  height: double.infinity,
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFF353A40), Color(0xFF121416)],
                      begin: Alignment.topLeft,
                      end: Alignment.centerRight,
                    ),
                  ),
                  child: SafeArea(
                    child: SingleChildScrollView(
                      physics: BouncingScrollPhysics(),
                      padding: const EdgeInsets.symmetric(horizontal: 24.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const SizedBox(height: 60),
                          Image.asset('assets/images/new_logo.png', height: 40),
                          // Replace with your logo
                          const SizedBox(height: 2),
                          Text(
                            'Login to your Account',
                            textAlign: TextAlign.center,
                            style: GoogleFonts.raleway(
                              color: Colors.white,
                              fontSize: 22.sp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 40),
                          Text(
                            'Email',
                            style: GoogleFonts.raleway(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                            ),
                          ),
                          const SizedBox(height: 2),
                          TextField(
                            controller: _emailController,
                            style: const TextStyle(color: Colors.white),
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: const Color(0xFF3F3F46),
                              prefixIcon: const Icon(
                                Icons.email,
                                color: Colors.white70,
                              ),
                              hintText: 'Enter your email address',
                              hintStyle: const TextStyle(color: Color(0xffC6C6C6,)),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(4.0),
                                borderSide: BorderSide.none,
                              ),
                            ),
                            keyboardType: TextInputType.emailAddress,
                          ),
                          const SizedBox(height: 24),
                          Text(
                            'Password',
                            style: GoogleFonts.raleway(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                            ),
                          ),
                          const SizedBox(height: 2),
                          TextField(
                            controller: _passwordController,
                            obscureText: !_isPasswordVisible,
                            style: const TextStyle(color: Colors.white),
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: const Color(0xFF3F3F46),
                              prefixIcon: const Icon(
                                Icons.lock,
                                color: Colors.white70,
                              ),
                              hintText: 'Enter password',
                              hintStyle: const TextStyle(color: Color(0xffC6C6C6)),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(4.0),
                                borderSide: BorderSide.none,
                              ),
                              suffixIcon: IconButton(
                                icon: Icon(
                                  _isPasswordVisible
                                      ? Icons.visibility_off
                                      : Icons.visibility,
                                  color: Colors.white70,
                                ),
                                onPressed: () {
                                  setState(() {
                                    _isPasswordVisible = !_isPasswordVisible;
                                  });
                                },
                              ),
                            ),
                          ),

                          const SizedBox(height: 60),
                          ElevatedButton(
                            onPressed: () {
                              loginApi();
                             // Get.offAll(const DashboardScreen());
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Color(0xff2F9D8E),
                              padding: const EdgeInsets.symmetric(vertical: 18),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12.0),
                              ),
                            ),
                            child: Text(
                              'Login',
                              style: GoogleFonts.raleway(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          const SizedBox(height: 24),
                          /*  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Don't have an account? ", style: GoogleFonts.raleway(color: Colors.white70, fontSize: 14)),
                      TextButton(
                        onPressed: () {},
                        child: Text(
                          'Sign up',
                          style: GoogleFonts.raleway(
                            color: const Color(0xFFDFFF00),
                            fontSize: 14,
                            fontWeight: FontWeight.bold
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 40),
                  Text('Alternatively Login with:', textAlign: TextAlign.center, style: GoogleFonts.raleway(color: Colors.white70, fontSize: 14)),
                  const SizedBox(height: 24),
                  OutlinedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.apple, color: Colors.white),
                    label: Text('APPLE ID', style: GoogleFonts.raleway(color: Colors.white, fontWeight: FontWeight.bold)),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Color(0xFFDFFF00)),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  OutlinedButton.icon(
                    onPressed: () {},
                    icon: Image.asset('assets/images/google_logo.png', height: 24), // Add google logo to assets
                    label: Text('GOOGLE', style: GoogleFonts.raleway(color: Colors.white, fontWeight: FontWeight.bold)),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Color(0xFFDFFF00)),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                    ),
                  const SizedBox(height: 40),*/
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
      ),
    );
  }

  Future<void> loginApi() async {
    _dialog?.show();
    Map<String, dynamic> body = {
      "email": _emailController.text.toString().trim(),
      "password": _passwordController.text.toString().trim(),
    };
    var response = await ApiHelper.postRequest(
      url: "https://fitcoachclub.com/api/login",
      body: body,
      fromJson: (json) => LoginResponseModel.fromJson(json),
    );
    if (!mounted) return;
    if (response.statusCode == 200) {
      _dialog?.hide();
      if(response.data?.status==true){
        var message = response.data?.message ?? "";
        await SharedPrefService.putString(PrefKeys.AUTH_TOKEN, response.data?.data?.accessToken ?? "");
        await SharedPrefService.putInt(PrefKeys.LOGIN_USER_ID, response.data?.data?.userData?.id ?? 0);
        await SharedPrefService.putString(PrefKeys.LOGIN_USER_NAME, response.data?.data?.userData?.name ?? "");
        await SharedPrefService.putString(PrefKeys.LOGIN_USER_PROFILE_IMAGE, response.data?.data?.userData?.profileImage ?? "");
        await SharedPrefService.putString(PrefKeys.LOGIN_USER_COACH_NAME, response.data?.data?.userData?.coachName ?? "");
        await SharedPrefService.putString(PrefKeys.LOGIN_USER_EMAIL, response.data?.data?.userData?.email ?? "");
      //  ShowToast.showToast(context: context, message: message);
        Get.offAll(()=> DashboardScreen());

      }else{
        var message = response.errorMessage ?? "";
          ShowToast.showToast(context: context, message: message);
      }



    }else{
      _dialog?.hide();
      ShowToast.showToast(context: context, message: "Something went wrong.");
    }
  }
}
