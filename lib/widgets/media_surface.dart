import 'package:flutter/material.dart';

class MediaSurface extends StatelessWidget {
  const MediaSurface({
    super.key,
    required this.imageUrl,
    required this.fallbackLabel,
    this.borderRadius,
    this.showBottomScrim = true,
    this.child,
  });

  final String? imageUrl;
  final String fallbackLabel;
  final BorderRadius? borderRadius;
  final bool showBottomScrim;
  final Widget? child;

  String get _initials {
    final parts = fallbackLabel
        .trim()
        .split(RegExp(r'\s+'))
        .where((p) => p.isNotEmpty)
        .toList();
    if (parts.isEmpty) return '?';
    if (parts.length == 1) return parts.first.substring(0, 1).toUpperCase();
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final url = imageUrl?.trim() ?? '';
    final hasImage = url.isNotEmpty;
    final isAsset = hasImage && !url.startsWith('http');

    Widget content;
    if (!hasImage) {
      content = _FallbackPortrait(initials: _initials);
    } else if (isAsset) {
      content = Image.asset(
        url,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => _FallbackPortrait(initials: _initials),
      );
    } else {
      content = Image.network(
        url,
        fit: BoxFit.cover,
       errorBuilder: (context, error, stackTrace) => _FallbackPortrait(initials: _initials),
      );
    }

    return ClipRRect(
      borderRadius: borderRadius ?? BorderRadius.zero,
      child: Stack(
        fit: StackFit.expand,
        children: [
          content,
          if (showBottomScrim)
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0x00000000),
                    Color(0x33160A1E),
                    Color(0xCC120719),
                  ],
                  stops: [0.0, 0.55, 1.0],
                ),
              ),
            ),
          ?child,
        ],
      ),
    );
  }
}

class _FallbackPortrait extends StatelessWidget {
  const _FallbackPortrait({required this.initials});

  final String initials;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF2B1638),
      child: Stack(
        fit: StackFit.expand,
        children: [
          const Center(
            child: Icon(
              Icons.person_rounded,
              color: Color(0xFFD8B4FE),
              size: 44,
            ),
          ),
          Positioned(
            top: 10,
            left: 10,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: Colors.black54,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                initials,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 11,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}