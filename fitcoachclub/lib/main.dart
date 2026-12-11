import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:fitcoachclub/ui/dashboard_screen.dart';
import 'package:fitcoachclub/ui/splash_screen_page.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import 'ObxController/user_controller.dart';
import 'firebaseService/push_notification_service.dart';


Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  debugPrint("BackgroundmessageIsHere  : ${message.data}");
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
    debugPrint("APP KILLED - Notification Clicked");
    debugPrint("DATA: ${message.data}");

    if (Get.key.currentState != null) {
      debugPrint("CHECKMEssage  ${message.data}");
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
