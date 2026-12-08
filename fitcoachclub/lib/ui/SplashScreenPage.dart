import 'dart:io';

import 'package:fitcoachclub/ui/DashboardScreen.dart';
import 'package:fitcoachclub/ui/Samplepage.dart';
import 'package:fitcoachclub/utils/SharedPrefService.dart';
import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../utils/PrefKeys.dart';
import 'LoginPage.dart';
import 'ProductListScreen.dart';

class Splashscreenpage extends StatefulWidget {
  const Splashscreenpage({super.key});

  @override
  State<Splashscreenpage> createState() => _SplashscreenpageState();
}

class _SplashscreenpageState extends State<Splashscreenpage> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getDeviceInfo();
  }
  String versionCode = "";
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      bottom: Platform.isAndroid,
      child: MaterialApp(

        debugShowCheckedModeBanner: false,
        home:  Scaffold(
          body: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF353A40), Color(0xFF121416)],
                begin: Alignment.topLeft,
                end: Alignment.centerRight,
              ),
            ),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  const Spacer(),
                  // TODO: 1. Add your logo to the `assets/images` folder.
                  // TODO: 2. Make sure to uncomment the assets section in your pubspec.yaml
                  /*
                  flutter:
                    assets:
                      - assets/images/
                  */
                  Image.asset(
                    'assets/images/new_logo.png', // Replace with your logo path
                    height: 150,
                  ),
                  const SizedBox(height: 8),
                  const Spacer(),
                  Column(
                    children: [
                      Padding(
                        padding:  EdgeInsets.fromLTRB(20, 20, 20, 20),
                        child: SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                                backgroundColor: Color(0xff2F9D8E),
                              padding:  EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            onPressed: ()async {
                            String token =   await SharedPrefService.getString(PrefKeys.AUTH_TOKEN) ?? "";

                            if(token.isNotEmpty){
                              Get.offAll(() => DashboardScreen());
                            }else{
                              Get.offAll(() => LoginPage());
                            }
                            },
                            child:  Text(
                              'Get started',
                              style: GoogleFonts.poppins(
                                  fontSize: 16,
                                  color: Colors.white,
                                  fontWeight: FontWeight.w800
                              ),
                            ),
                          ),
                        ),
                      ),
                      Text("Made in India with â¤ï¸ Digiyog Techosoft",
                          style: GoogleFonts.poppins(
                              fontSize: 12,
                              color: Colors.white,
                              fontWeight: FontWeight.w500
                          )),
                      SizedBox(height: 10),
                      Text("Version $versionCode",
                          style: GoogleFonts.poppins(
                              fontSize: 10,
                              color: Colors.white,
                              fontWeight: FontWeight.w500
                          )),
                      SizedBox(height: 30),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
  Future<void> getDeviceInfo()async{
    await WidgetsBinding.instance.endOfFrame;
    final PackageInfo packageInfo = await PackageInfo.fromPlatform();
    setState(() {
      versionCode = packageInfo.version;
      debugPrint("VerisonCodeGet  $versionCode");
    });
  }
}
