import 'dart:io';

import 'package:fitcoachclub/utils/show_toast.dart';
import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:qr_code_scanner_plus/qr_code_scanner_plus.dart';

import '../ObxController/user_controller.dart';
import '../apiModel/ScanQrCode/scan_qr_code_response_model.dart';
import '../network/api_helper.dart';
import '../utils/progress_dialog.dart';

class QRViewExample extends StatefulWidget {
  const QRViewExample({super.key});

  @override
  State<StatefulWidget> createState() => _QRViewExampleState();
}

class _QRViewExampleState extends State<QRViewExample> {
  Barcode? result;

  ProgressDialog? _dialog;
  QRViewController? controller;
  final GlobalKey qrKey = GlobalKey(debugLabel: 'QR');
  bool _isScanning = false;
  final UserController userController = Get.put(UserController());
  // In order to get hot reload to work we need to pause the camera if the platform
  // is android, or resume the camera if the platform is iOS.
  @override
  void reassemble() {
    super.reassemble();
    if (Platform.isAndroid) {
      controller!.pauseCamera();
    }
    controller!.resumeCamera();
  }
@override
  void initState() {
    // TODO: implement initState
    super.initState();
    _dialog = ProgressDialog(context: context);
  }
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      bottom: Platform.isAndroid,
      child: Scaffold(
        backgroundColor: Color(0xFFF2FFFD),
        appBar:  AppBar(
          backgroundColor: Color(0xFFF2FFFD),
          elevation: 0,
          scrolledUnderElevation: 0,
          leading: IconButton(
            icon: Icon(Icons.arrow_back, color: Colors.black),
            onPressed: () => Navigator.of(context).pop(),
          ),
          title: Text(
            'Scan',
            style: GoogleFonts.raleway(
              color: Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: true,
          actions: [
            /*   Stack(
                alignment: Alignment.center,
                children: [
                  IconButton(
                    icon: Icon(Icons.shopping_cart_outlined, color: Colors.black),
                    onPressed: () {},
                  ),
                  if (totalItems > 0)
                    Positioned(
                      top: 8,
                      right: 8,
                      child: Container(
                        padding: EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.black, width: 0.5),
                          color: Color(0xffE1FF11),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        constraints: BoxConstraints(minWidth: 16, minHeight: 16),
                        child: Text(
                          totalItems.toString(),
                          style: TextStyle(color: Colors.black, fontSize: 10),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                ],
              ),*/
          ],
        ),
        body: Column(
          children: <Widget>[
            Container(
              width: double.infinity,
              padding:  EdgeInsets.only(top: 50, bottom: 16),
              child: Column(
                children:  [
                  CircleAvatar(radius: 30, backgroundColor: Color(0xff2F9D8E),child: Center(child: Text(userController.daysLeft.value,style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                    fontSize: 21,
                  ),),),),
                  SizedBox(height: 8),
                  Text("Scan QR Code",
                      style: GoogleFonts.raleway(fontSize: 26, fontWeight: FontWeight.bold)),
                  Text("For Attendance in club",style: GoogleFonts.poppins(color: Colors.black, fontSize: 14),),
                ],
              ),
            ),
            Expanded(flex: 1, child: _buildQrView(context)),
            Expanded(
              flex: 1,
              child: FittedBox(
                fit: BoxFit.contain,
                child: Container(),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildQrView(BuildContext context) {
    // For this example we check how width or tall the device is and change the scanArea and overlay accordingly.
    var scanArea = 300.0;
    // To ensure the Scanner view is properly sizes after rotation
    // we need to listen for Flutter SizeChanged notification and update controller
    return QRView(
      key: qrKey,
      onQRViewCreated: _onQRViewCreated,
      overlay: QrScannerOverlayShape(
        overlayColor: Color(0xFFF2FFFD),
          borderColor: Color(0xff2F9D8E), borderRadius: 10, borderLength: 150, borderWidth: 5, cutOutSize: scanArea),
      onPermissionSet: (ctrl, p) => _onPermissionSet(context, ctrl, p),
    );
  }

  void _onQRViewCreated(QRViewController controller) {
    this.controller = controller;

    controller.scannedDataStream.listen((scanData) async {
      if (_isScanning) return; // ðŸš« block multiple scans

      _isScanning = true; // ðŸ”’ lock scanning

      result = scanData;

      await controller.pauseCamera(); // stop camera immediately

      scanQrCode(result?.code);


    });
  }
  @override
  void dispose() {
    _isScanning = false;
    super.dispose();
  }


  void _onPermissionSet(BuildContext context, QRViewController ctrl, bool p) {

    if (!p) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('no Permission')),
      );
    }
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
          Get.back();
        }else{
          ShowToast.showToast(
            context: context,
            message: apiResponse.errorMessage ?? "",
          );
        }
        Get.back();
      } else {
        _dialog?.hide();
        Get.back();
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
}