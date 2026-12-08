import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class YoutubeplayerScreen extends StatefulWidget {
  const YoutubeplayerScreen({super.key, required this.videoId});

  final String videoId;

  @override
  State<YoutubeplayerScreen> createState() => _YoutubeplayerState();
}

class _YoutubeplayerState extends State<YoutubeplayerScreen> {
  late YoutubePlayerController _controller;
  bool _showBackButton = true;
  @override
  void initState() {
    super.initState();
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
    _controller = YoutubePlayerController(
      initialVideoId: widget.videoId, // âœ… SAFE here
      flags: const YoutubePlayerFlags(
        autoPlay: true,
        mute: false,
        controlsVisibleAtStart: true
      ),
    );
    _controller.addListener(() {
      final visible = _controller.value.isControlsVisible;
      if (visible != _showBackButton) {
        setState(() {
          _showBackButton = visible;
        });
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          YoutubePlayer(
            controller: _controller,
            bottomActions: const [
              CurrentPosition(),
              ProgressBar(isExpanded: true),
              RemainingDuration(),
              PlaybackSpeedButton(),
            ],
            showVideoProgressIndicator: true,
          ),

          // â¬… Back Button Overlay
          Positioned(
            top: MediaQuery.of(context).padding.top + 12,
            left: 12,
            child: AnimatedOpacity(
              opacity: _showBackButton ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 300),
              child: IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.white),
                onPressed: () => Navigator.pop(context),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
