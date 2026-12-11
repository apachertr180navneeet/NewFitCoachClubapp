import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

import '../apiModel/ActivitiesResponseModel/activities_response_model.dart';
import '../network/api_helper.dart';
import '../widgets/glide.dart';


class ActivityData {
  final String title;
  final String imageUrl;
  final int id;

  ActivityData({
    required this.title,
    required this.imageUrl,
    required this.id,
  });
}
class Activitieslistscreen extends StatefulWidget {
  const Activitieslistscreen({super.key});

  @override
  State<Activitieslistscreen> createState() => _ActivitieslistscreenState();
}

class _ActivitieslistscreenState extends State<Activitieslistscreen> {
  final List<ActivityData> _activityList = [];
  final ScrollController _scrollController = ScrollController();
  bool _isLoadingMore = false;
  int _page = 1;

  void _scrollListener() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 100 &&
        !_isLoadingMore) {
      setState(() {
        _isLoadingMore = true;
        _page++;
        getActivities(_page);
      });
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _scrollController.addListener(_scrollListener);
    getActivities(_page);
  }
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      bottom: Platform.isAndroid,
      child: Scaffold(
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
            'Events & Activities',
            style: GoogleFonts.raleway(
              color: Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: true,
          actions: [],
        ),
        body: ListView.builder(
          controller: _scrollController,
          padding: EdgeInsets.all(12.0),
          itemCount: _activityList.length,
          itemBuilder: (context, index) {
            var data = _activityList[index];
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
                      // ðŸŽ¬ Thumbnail
                      ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: Glide(
                          imageUrl:
                          data.imageUrl,
                          fit: BoxFit.cover,
                          width: double.infinity,
                          height: 180,
                          placeholder: 'assets/images/product_placeholder.png',
                        ),
                      ),

                      const SizedBox(height: 12),

                      Text(
                        data.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
  Future<void> getActivities(int page) async {
    Map<String, dynamic> body = {"page": page};
    var response = await ApiHelper.postRequest(
      url: "https://fitcoachclub.com/api/activities",
      body: body,
      fromJson: (json) => ActivitiesResponseModel.fromJson(json),
    );
    if (response.statusCode == 200) {
      if (response.data?.status == true) {
        if (response.data?.data?.data?.isNotEmpty == true) {
          setState(() {
            response.data?.data?.data?.forEach((item) {
              setState(() {
                _activityList.add(
                  ActivityData(
                    id: item.id ?? 0,
                    title: item.name ?? "",
                    imageUrl: "https://fitcoachclub.com/storage/app/uploads/images/activities/${item.image}"
                  ),
                );
              });
            });
            _isLoadingMore = false;
          });
        }
      }
    }
  }
}
