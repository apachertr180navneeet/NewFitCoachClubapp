import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:fitcoachclub/apiModel/GenericModel/GenericResponseModel.dart';
import 'package:fitcoachclub/network/ApiHelper.dart';
import 'package:fitcoachclub/ui/AdvicePage.dart';
import 'package:fitcoachclub/ui/HomeScreenPage.dart';
import 'package:fitcoachclub/ui/ProfilePage.dart';
import 'package:fitcoachclub/ui/QRCodePage.dart';
import 'package:fitcoachclub/utils/ShowToast.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../ObxController/UserController.dart';
import '../apiModel/ScanQrCode/ScanQrCodeResponseModel.dart';
import '../utils/ProgressDialog.dart';
import 'ProductListScreen.dart';
import 'QRViewExample.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key, this.initialIndex = 0});

  final int initialIndex;

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;
  late PageController _pageController;
  ProgressDialog? _dialog;
  final UserController userController = Get.put(UserController());

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.initialIndex;
    _dialog = ProgressDialog(context: context);
    _pageController = PageController(initialPage: _selectedIndex);

    debugPrint("NotificationTypeData  ${userController.notificationType.value}");
    WidgetsBinding.instance.addPostFrameCallback((_) {});
    _initAsync();
  }

  Future<void> _initAsync() async {
    await WidgetsBinding.instance.endOfFrame;
    final messaging = FirebaseMessaging.instance;

    // Ã°Å¸â€Â Request permission (iOS only, safe on Android)
    await messaging.requestPermission(alert: true, badge: true, sound: true);

    // Ã°Å¸ÂÅ½ iOS-specific APNS handling
    if (Platform.isIOS) {
      String? apnsToken;
      int retry = 0;

      while (apnsToken == null && retry < 10) {
        apnsToken = await messaging.getAPNSToken();
        await Future.delayed(const Duration(milliseconds: 500));
        retry++;
      }

      if (apnsToken == null) {
        debugPrint("Ã¢ÂÅ’ APNS token not available (iOS)");
        return;
      }
    }

    // Ã¢Å“â€¦ Safe for BOTH Android & iOS
    final String? fcmToken = await messaging.getToken();

    if (fcmToken != null && fcmToken.isNotEmpty) {
      updateDeviceInfo(fcmToken);
      debugPrint("Ã¢Å“â€¦ FCM TOKEN: $fcmToken");
    } else {
      debugPrint("Ã¢ÂÅ’ FCM token is null");
    }
  }

  /*Future<void> _initAsync() async {
    await WidgetsBinding.instance.endOfFrame;
    String? token = await FirebaseMessaging.instance.getToken();
    updateDeviceInfo(token ?? "");
    debugPrint("FCMTOKENDashboard: $token");
  }*/

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onPageChanged(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _onItemTapped(int index) {
    _pageController.jumpToPage(index);
  }

  static const Widget _searchPage = Scaffold(
    body: Center(child: Text('Search')),
  );
  static const Widget _qrPage = Scaffold(body: Center(child: Text('Scan QR')));
  static const Widget _advicePage = Scaffold(
    body: Center(child: Text('Advice')),
  );
  static const Widget _profilePage = Scaffold(
    body: Center(child: Text('Profile')),
  );

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.dark);
    return SafeArea(
      top: false,
      bottom: Platform.isAndroid,
      child: Container(
        color: Colors.white, // Status bar color
        child: Scaffold(
          body: Column(
            children: [
              Expanded(
                child: PageView(
                  physics: NeverScrollableScrollPhysics(),
                  controller: _pageController,
                  onPageChanged: _onPageChanged,
                  children: <Widget>[
                    HomeScreenPage(key: UniqueKey()),
                    Productlistscreen(screenIndex: 1, showBackButton: false),
                    Qrcodepage(),
                    Advicepage(),
                    ProfilePage(),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.only(bottom: 10, top: 20),
                color: Colors.white,
                child: Row(
                  children: [
                    Expanded(
                      child: _buildTabItem(
                        iconPath: 'assets/images/ic_home.png',
                        label: 'Home',
                        index: 0,
                      ),
                    ),
                    Expanded(
                      child: _buildTabItem(
                        iconPath: 'assets/images/shop.png',
                        label: 'Products',
                        index: 1,
                      ),
                    ),
                    Expanded(
                      child: GestureDetector(
                        onTap: () async {
                          // _onItemTapped(2);
                          /*  await Get.to(
                            () => AiBarcodeScanner(
                              freeDays: "25",
                              hideGalleryButton: true,
                              hideSheetDragHandler: true,
                              hideSheetTitle: true,
                              hideGalleryIcon: true,
                              overlayColor: Color(0xFFF5F5DC),
                              borderColor: Colors.black,
                              controller: MobileScannerController(
                                detectionSpeed: DetectionSpeed.noDuplicates,
                              ),
                              onDetect: (BarcodeCapture capture) {
                                */ /*ShowToast.showToast(
                                  context: context,
                                  message: "${capture.barcodes.first.rawValue}",
                                );*/ /*
                                // Handle the scanned barcode
                                debugPrint(
                                  "Barcode detected: ${capture.barcodes.first.rawValue}",
                                );
                                Get.back();
                                scanQrCode(capture.barcodes.first.rawValue);

                              },
                            ),
                          );*/

                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) => const QRViewExample(),
                            ),
                          );
                        },
                        child: Image.asset(
                          "assets/images/ic_qr_menu.png",
                          width: 48,
                          height: 48,
                        ),
                      ),
                    ),
                    Expanded(
                      child: _buildTabItem(
                        iconPath: 'assets/images/ic_advice.png',
                        label: 'Advice',
                        index: 3,
                      ),
                    ),
                    Expanded(
                      child: _buildTabItem(
                        iconPath: 'assets/images/ic_profile.png',
                        label: 'Profile',
                        index: 4,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTabItem({
    required String iconPath,
    required String label,
    required int index,
  }) {
    final isSelected = _selectedIndex == index;
    return InkWell(
      onTap: () => _onItemTapped(index),
      borderRadius: BorderRadius.circular(30),
      child: SizedBox(
        width: MediaQuery.of(context).size.width / 5,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            Image(
              image: AssetImage(iconPath),
              color: isSelected ? Colors.black : Colors.grey,
              width: 24,
              height: 24,
            ),
            Text(
              label,

              style: GoogleFonts.poppins(
                fontSize: 10,
                color: isSelected ? Colors.black : Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> scanQrCode(String? franchiseId) async {
    try {
      _dialog?.show();
      Map<String, dynamic> body = {"franchise_id": franchiseId};
      var apiResponse = await ApiHelper.postRequest(
        url: "https://fitcoachclub.com/api/attendence/add",
        body: body,
        fromJson: (json) => ScanQrCodeResponseModel.fromJson(json),
      );
      if (!mounted) return;
      if (apiResponse.statusCode == 200) {
        _dialog?.hide();
        if (apiResponse.data?.status == true) {
          ShowToast.showToast(
            context: context,
            message: apiResponse.data?.message ?? "",
          );
        } else {
          ShowToast.showToast(
            context: context,
            message: apiResponse.errorMessage ?? "",
          );
        }
      } else {
        _dialog?.hide();
        ShowToast.showToast(
          context: context,
          message: apiResponse.errorMessage ?? "",
        );
      }
    } catch (e) {
      _dialog?.hide();
      debugPrint(e.toString());
    }
  }

  Future<void> updateDeviceInfo(String fcmToken) async {
    final DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    final PackageInfo packageInfo = await PackageInfo.fromPlatform();
    Map<String, dynamic> body = {};
    if (Platform.isAndroid) {
      final AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
      body = {
        "fcm_token": fcmToken,
        "device_id": androidInfo.id ?? "unknown",
        "device_type": "smartphone",
        "device_os": "Android",
        "device_os_version": androidInfo.version.release ?? "",
        "device_manufacturer": androidInfo.manufacturer ?? "",
        "device_model": androidInfo.model ?? "",
        "app_version": packageInfo.version,
      };
    } else if (Platform.isIOS) {
      final IosDeviceInfo iosInfo = await deviceInfo.iosInfo;
      body = {
        "fcm_token": fcmToken,
        "device_id": iosInfo.identifierForVendor ?? "",
        "device_type": "smartphone",
        "device_os": "iOS",
        "device_os_version": iosInfo.systemVersion ?? "",
        "device_manufacturer": iosInfo.name ?? "",
        "device_model": iosInfo.model ?? "",
        "app_version": packageInfo.version,
      };
    }
    debugPrint("DeviceBody  $body");

    ApiHelper.postRequest(
      url: "https://fitcoachclub.com/api/users/update-device-info",
      body: body,
      fromJson: (json) => GenericResponseModel.fromJson(json),
    );
  }
}
