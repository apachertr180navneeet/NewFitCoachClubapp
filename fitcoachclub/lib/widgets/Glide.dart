import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class Glide extends StatelessWidget {
  final String imageUrl;
  final BoxFit? fit;
  final double? height;
  final double? width;
  final String? placeholder;

  const Glide({
    Key? key,
    required this.imageUrl,
    this.fit,
    this.height,
    this.width,
    this.placeholder,
  }) : super(key: key);

  bool get _isValidUrl =>
      imageUrl.trim().isNotEmpty &&
      Uri.tryParse(imageUrl)?.hasAbsolutePath == true &&
      Uri.parse(imageUrl).hasScheme;

  @override
  Widget build(BuildContext context) {
    return _isValidUrl
        ? CachedNetworkImage(
          height: height,
          width: width,
          fit: fit ?? BoxFit.cover,
          imageUrl: imageUrl,
          placeholder:
              (context, url) => Image.asset(
                placeholder ?? 'assets/images/avatar.png',
                fit: BoxFit.cover,
              ),
          errorWidget:
              (context, url, error) =>
                  Image.asset(placeholder ?? 'assets/images/avatar.png', fit: BoxFit.cover),
        )
        : Image.asset(placeholder ?? 'assets/images/avatar.png', fit: BoxFit.cover);
  }
}
