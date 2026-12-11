import 'package:material_ui/material_ui.dart';
import 'package:toastification/toastification.dart';

class ShowToast {
  static void showToast({
    required BuildContext context,
    required String message,
    ToastificationType type = ToastificationType.info,
    Duration duration = const Duration(seconds: 3),
    ToastificationStyle style = ToastificationStyle.minimal,
    Alignment alignment = Alignment.topCenter,
    bool dragToClose = false,
  }) {
    toastification.show(
      context: context,
      title: Text(message),
      type: type,
      autoCloseDuration: duration,
      style: style,
      alignment: alignment,
      dragToClose: dragToClose,
    );
  }
}