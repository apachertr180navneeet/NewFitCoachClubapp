import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:fitcoachclub/ui/DashboardScreen.dart';
import 'package:fitcoachclub/ui/ProductListScreen.dart';
import 'package:fitcoachclub/ui/SplashScreenPage.dart';
import 'package:fitcoachclub/utils/ShowToast.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:toastification/toastification.dart';

import 'ObxController/UserController.dart';
import 'firebaseService/PushNotificationService.dart';


Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  print("BackgroundmessageIsHere  : ${message.data}");
}
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  runApp(const MyApp());
}
Future<void> _handleInitialMessage() async {
  RemoteMessage? message =
  await FirebaseMessaging.instance.getInitialMessage();

  if (message != null) {
    print("APP KILLED - Notification Clicked");
    print("DATA: ${message.data}");

    if (Get.key.currentState != null) {
      print("CHECKMEssage  ${message.data}");
      final UserController userController = Get.put(UserController());

      userController.notificationType.value = message.data['title'];
      Get.offAll(()=>DashboardScreen());
    }


  }
}



class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  //https://pub.dev/packages/qr_code_dart_scan

  @override
  void initState() {
    super.initState();
    NotificationService.init();
    _handleInitialMessage();
  }

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      home: Splashscreenpage(),
    );
  }
}
