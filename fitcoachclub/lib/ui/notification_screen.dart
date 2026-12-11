import 'dart:io';

import 'package:fitcoachclub/apiModel/NotificationResponseModel/notificaitons_response_model.dart';
import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

import '../network/api_helper.dart';

class Notificationscreen extends StatefulWidget {
  const Notificationscreen({super.key});

  @override
  State<Notificationscreen> createState() => _NotificationscreenState();
}

class _NotificationscreenState extends State<Notificationscreen> {
  final List<Datum> _arrNotifications = [];
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
   getNotifications(1);
  }
  @override
  Widget build(BuildContext context) {
    return SafeArea(top: false, bottom: Platform.isAndroid, child: Scaffold(
      backgroundColor: Color(0xFFF2FFFD),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          'Notification',
          style: GoogleFonts.raleway(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [],
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(12.0),
        itemCount: _arrNotifications.length,
        itemBuilder: (context, index) {
          var data = _arrNotifications[index];
          return GestureDetector(
            onTap: () {

            },
            child: Card(
              color: Colors.white,
              margin: const EdgeInsets.only(bottom: 16.0),
              elevation: 2,
              shadowColor: Colors.grey.withValues(alpha: 0.1),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4.0),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.notifications,size: 20,color: Colors.black,),
                        SizedBox(width: 10,),
                        Text(
                          formatDate(data.createdAt ?? ""),
                          style: GoogleFonts.poppins(
                            fontSize: 12,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                   Text("${data.notificationTitle}",style: GoogleFonts.poppins(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),),
                    Text("${data.notificationText}",style: GoogleFonts.poppins(
                      fontWeight: FontWeight.normal,
                      fontSize: 12,
                    ),)
                  ],
                ),
              ),
            ),
          );
        },
      ),
    ));
  }
  Future<void> getNotifications(int page) async {
    Map<String, dynamic> body = {"page": page};
    var response = await ApiHelper.postRequest(
      url: "https://fitcoachclub.com/api/users/notifications",
      body: body,
      fromJson: (json) => NotificaitonsResponseModel.fromJson(json),
    );
    if (response.statusCode == 200) {
      if (response.data?.status == true) {
        if (response.data?.data?.data?.isNotEmpty == true) {
          setState(() {
            _arrNotifications.addAll(response.data?.data?.data as List<Datum>);
          });
        }
      }
    }
  }
  String formatDate(String date) {
    final DateTime parsed = DateTime.parse(date).toLocal();
    return DateFormat('dd MMM yyyy â€¢ hh:mm a').format(parsed);
  }
}
