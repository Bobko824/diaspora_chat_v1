import 'package:flutter/material.dart';

const String kHabeshaWallpaperAsset = 'assets/images/coffee ceremony.jpeg';
const String kChatPortraitWallpaperAsset =
    'assets/images/Gemini_Generated_Image_e3d862f7744c8369.jpeg';

class AppWallpaperLayer extends StatelessWidget {
  const AppWallpaperLayer({
    super.key,
    required this.child,
    this.assetPath = kHabeshaWallpaperAsset,
    this.overlayColor = const Color(0xFF1A0B1E),
    this.overlayOpacity = 0.68,
  });

  final Widget child;
  final String assetPath;
  final Color overlayColor;
  final double overlayOpacity;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        RepaintBoundary(
          child: IgnorePointer(
            child: Image.asset(
              assetPath,
              fit: BoxFit.cover,
              alignment: Alignment.center,
              gaplessPlayback: true,
              cacheWidth: 1080,
              filterQuality: FilterQuality.medium,
              errorBuilder: (_, _, _) => ColoredBox(color: overlayColor),
            ),
          ),
        ),
        IgnorePointer(
          child: ColoredBox(
            color: overlayColor.withValues(alpha: overlayOpacity),
          ),
        ),
        child,
      ],
    );
  }
}