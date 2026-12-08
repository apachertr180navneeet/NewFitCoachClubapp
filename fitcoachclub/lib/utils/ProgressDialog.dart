import 'package:flutter/material.dart';

import 'AppColor.dart';

class ProgressDialog {
  BuildContext context;
  late BuildContext _dialogContext; // To keep track of dialog context

  ProgressDialog({required this.context});

  void show() {
    showDialog(
      context: context,
      barrierDismissible: false, // Prevent tap outside to dismiss
      builder: (BuildContext dialogContext) {
        _dialogContext = dialogContext;
        return PopScope(
          canPop: false,
          child: AlertDialog(
            backgroundColor: Colors.transparent,
            elevation: 0,
            content: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  decoration: const BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                    color: Colors.transparent,
                  ),
                  width: 80,
                  height: 80,
                  padding: const EdgeInsets.all(20),
                  child: const SizedBox(
                    width: 40,
                    height: 40,
                    child: CircularProgressIndicator(color: Colors.black),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void hide() {
    Navigator.of(
      _dialogContext,
    ).pop(); // Pop only the dialog, not the entire page
  }
}
