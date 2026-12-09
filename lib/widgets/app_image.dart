import 'package:flutter/material.dart';
import '../constants.dart';

// Enhancement 1: one place that decides how to show an image.
// - A value starting with http:// or https:// loads from the network.
// - Any other value loads from the assets folder.
// - An empty (or null) value, or an image that fails to load,
//   shows a fallback instead.

bool hasImage(String? source) => source != null && source.trim().isNotEmpty;

bool isNetworkImage(String source) =>
    source.startsWith('http://') || source.startsWith('https://');

class AppImage extends StatelessWidget {
  const AppImage({
    super.key,
    required this.source,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.fallback,
  });

  final String? source;
  final double? width;
  final double? height;
  final BoxFit fit;

  // What to show when there is no image. Defaults to a grey box
  // with an image icon.
  final Widget? fallback;

  @override
  Widget build(BuildContext context) {
    final placeholder = SizedBox(
      width: width,
      height: height,
      child:
          fallback ??
          Container(
            color: AppColors.lightGrey,
            alignment: Alignment.center,
            child: const Icon(Icons.image_outlined, color: AppColors.grey),
          ),
    );

    final value = source;
    if (!hasImage(value)) return placeholder;

    if (isNetworkImage(value!)) {
      return Image.network(
        value,
        width: width,
        height: height,
        fit: fit,
        // Show the placeholder while the image downloads.
        loadingBuilder: (context, child, progress) =>
            progress == null ? child : placeholder,
        errorBuilder: (context, error, stackTrace) => placeholder,
      );
    }

    return Image.asset(
      value,
      width: width,
      height: height,
      fit: fit,
      errorBuilder: (context, error, stackTrace) => placeholder,
    );
  }
}

// A round profile picture. Falls back to a person icon.
class AppAvatar extends StatelessWidget {
  const AppAvatar({super.key, required this.source, required this.radius});

  final String? source;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return ClipOval(
      child: AppImage(
        source: source,
        width: radius * 2,
        height: radius * 2,
        fallback: Container(
          color: AppColors.primaryLight,
          alignment: Alignment.center,
          child: Icon(Icons.person, color: AppColors.primary, size: radius),
        ),
      ),
    );
  }
}
