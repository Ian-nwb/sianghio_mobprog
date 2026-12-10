import 'package:flutter/material.dart';

// Values used in many places: the app name, my profile name,
// the colors, the image paths, and the image helper widgets.

// Enhancement 4 (Lab 2A): the app is renamed to Sianghio Larpbook.
class AppStrings {
  AppStrings._();

  static const String appName = 'Sianghio Larpbook';

  // Enhancement 1: the profile name is my name.
  static const String profileName = 'Ian Kenneth Sianghio';
}

// Enhancement 5 (Lab 2A): the Sianghio Larpbook color palette
// (red and warm white).
class AppColors {
  AppColors._();

  // Main brand color, used for the app bar title, the like button,
  // and the selected bottom navigation item.
  static const Color primary = Color(0xFFFF1900);
  // Soft red, used behind avatars without a picture.
  static const Color primaryLight = Color(0xFFFFD6D1);
  static const Color white = Colors.white;
  static const Color black = Color(0xFF2B1D1B);
  static const Color grey = Color(0xFF8C7A78);
  static const Color lightGrey = Color(0xFFF5E9E7);
  static const Color background = Color(0xFFFFF6F4);
}

// Image paths and URLs used by the screens.
class AppImages {
  AppImages._();

  static const String ianAvatar = 'assets/images/avatar.jpg';
  static const String johnPaulAvatar = 'assets/images/avatar2.png';
  static const String postImage = 'assets/images/post_image.png';

  // Network images (Enhancement 1): avatars with each person's initials.
  // Eunich's avatar is left empty on purpose to show the fallback icon.
  static const String trishaAvatar =
      'https://ui-avatars.com/api/?name=Trisha+Neverio&background=FF1900&color=fff&format=png';
  static const String yagodaAvatar =
      'https://ui-avatars.com/api/?name=Yagoda+Maratas&background=FF1900&color=fff&format=png';
  static const String ceejhayAvatar =
      'https://ui-avatars.com/api/?name=Ceejhay+Caponga&background=FF1900&color=fff&format=png';
  static const String ivanAvatar =
      'https://ui-avatars.com/api/?name=Ivan+Alonsagay&background=FF1900&color=fff&format=png';
  static const String nessyAvatar =
      'https://ui-avatars.com/api/?name=Nessy+Lagudgud&background=FF1900&color=fff&format=png';
  static const String angeliqueAvatar =
      'https://ui-avatars.com/api/?name=Angelique+Tenoso&background=FF1900&color=fff&format=png';
  static const String mikaAvatar =
      'https://ui-avatars.com/api/?name=Mika+Manimbo&background=FF1900&color=fff&format=png';
  static const String eunichAvatar = '';
  static const String coffeeImage =
      'https://picsum.photos/seed/larpbook-coffee/800/500';
  static const String roadTripImage =
      'https://picsum.photos/seed/larpbook-roadtrip/800/500';
}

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
