import 'dart:io';

import 'package:fitcoachclub/ui/youtube_player.dart';
import 'package:fitcoachclub/widgets/glide.dart';
import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../apiModel/YoutubeVideosResponseModel/youtube_videos_response_model.dart';
import '../network/api_helper.dart';

class Videos {
  final String title;
  final String coachName;
  final String videoUrl;
  final int id;

  Videos({
    required this.title,
    required this.coachName,
    required this.videoUrl,
    required this.id,
  });
}

class Informativevideosscreen extends StatefulWidget {
  const Informativevideosscreen({super.key});

  @override
  State<Informativevideosscreen> createState() =>
      _InformativevideosscreenState();
}

class _InformativevideosscreenState extends State<Informativevideosscreen> {
  final List<Videos> _videos = [];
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
        getVideos(_page);
      });
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _scrollController.addListener(_scrollListener);
    getVideos(_page);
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
            'Informative Videos',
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
          itemCount: _videos.length,
          itemBuilder: (context, index) {
            var data = _videos[index];
            return GestureDetector(
              onTap: () {
                Get.to(() => YoutubeplayerScreen(videoId: data.videoUrl));
              },
              child: Card(
                margin: const EdgeInsets.only(bottom: 16.0),
                elevation: 2,
                shadowColor: Colors.grey.withValues(alpha: 0.1),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16.0),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // ðŸŽ¬ Thumbnail
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Glide(
                          imageUrl:
                          "https://img.youtube.com/vi/${data.videoUrl}/maxresdefault.jpg",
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

                      const SizedBox(height: 4),

                      Text(
                        "By : ${data.coachName}",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w400,
                          fontSize: 12,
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

  Future<void> getVideos(int page) async {
    Map<String, dynamic> body = {"page": page};
    var response = await ApiHelper.postRequest(
      url: "https://fitcoachclub.com/api/videos",
      body: body,
      fromJson: (json) => YoutubeVideosResponseModel.fromJson(json),
    );
    if (response.statusCode == 200) {
      if (response.data?.status == true) {
        if (response.data?.data?.data?.isNotEmpty == true) {
          setState(() {
            response.data?.data?.data?.forEach((item) {
              setState(() {
                _videos.add(
                  Videos(
                    id: item.id ?? 0,
                    title: item.name ?? "",
                    coachName: item.coachName ?? "",
                    videoUrl: item.link ?? "",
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
