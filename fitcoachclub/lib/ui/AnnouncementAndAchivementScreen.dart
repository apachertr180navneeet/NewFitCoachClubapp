import 'dart:io';

import 'package:fitcoachclub/widgets/Glide.dart';
import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

import '../apiModel/AnnouncementResponseModel/AnnouncementResponseModel.dart';
import '../network/ApiHelper.dart';

// Custom data model for each item
class AnnouncementItem {
  final String icon;
  final Color iconColor;
  final String type;
  final String title;
  final String description;

  AnnouncementItem({
    required this.icon,
    required this.iconColor,
    required this.type,
    required this.title,
    required this.description,
  });
}

class Announcementandachivementscreen extends StatefulWidget {
  const Announcementandachivementscreen({super.key});

  @override
  State<Announcementandachivementscreen> createState() =>
      _AnnouncementandachivementscreenState();
}

class _AnnouncementandachivementscreenState
    extends State<Announcementandachivementscreen> {
  final List<AnnouncementItem> _items = [];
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
        getAnnouncement(_page);
      });
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _scrollController.addListener(_scrollListener);
    getAnnouncement(_page);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      bottom: Platform.isAndroid,
      child: Scaffold(
        backgroundColor: Color(0xFFF2FFFD),
        appBar: AppBar(
          scrolledUnderElevation: 0,
          backgroundColor: Colors.white,
          elevation: 0,
          title: Text(
            'Announcements & Achievements',
            style: GoogleFonts.poppins(
              color: Colors.black,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: true,
        ),
        body: ListView.separated(
          controller: _scrollController,
          padding: const EdgeInsets.symmetric(vertical: 16.0),
          itemCount: _items.length,
          separatorBuilder: (context, index) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            final item = _items[index];
            return _buildAnnouncementCard(item);
          },
        ),
      ),
    );
  }

  Widget _buildAnnouncementCard(AnnouncementItem item) {
    final bool isAnnouncement = item.type == 'Announcement';

    return Card(
      color: Colors.white,
      margin: const EdgeInsets.symmetric(horizontal: 16.0),
      elevation: 2,
      shadowColor: Colors.grey.withValues(alpha: 0.15),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4.0)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: item.iconColor.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(12),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Glide(
                  imageUrl: item.icon,
                  fit: BoxFit.cover,
                  height: 60,
                  width: 60,
                  placeholder: 'assets/images/ic_logo.png',
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        isAnnouncement ? Icons.campaign_outlined : Icons.star,
                        color:
                            isAnnouncement
                                ? Colors.blue.shade800
                                : Colors.amber.shade700,
                        size: 16,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        item.type,
                        style: GoogleFonts.poppins(
                          color: Colors.black54,
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    item.title,
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> getAnnouncement(int page) async {
    Map<String, dynamic> body = {"page": page};
    var response = await ApiHelper.postRequest(
      url: "https://fitcoachclub.com/api/achievements",
      body: body,
      fromJson: (json) => AnnouncementResponseModel.fromJson(json),
    );

    if (response.statusCode == 200) {
      if (response.data?.status == true) {
        if (response.data?.data?.data?.isNotEmpty == true) {
          setState(() {
            response.data?.data?.data?.forEach((item) {
              _items.add(
                AnnouncementItem(
                  icon:
                      "https://fitcoachclub.com/storage/app/uploads/images/achievements/${item.image}" ??
                      "",
                  iconColor: Colors.blue.shade800,
                  type: item.type ?? "",
                  title: item.title ?? "",
                  description:
                      'Join us for updates and live Q&A with leadership on Friday, October 27th at 10 AM.',
                ),
              );
            });
            _isLoadingMore = false;
          });
        } else {
          setState(() {
            _isLoadingMore = true;
          });
        }
      }
    }
  }
}
