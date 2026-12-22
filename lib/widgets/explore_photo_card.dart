import 'package:flutter/material.dart';

class ExploreCardData {
  const ExploreCardData({
    required this.title,
    required this.assetPath,
    required this.routeName,
    this.countLabel,
    this.isHero = false,
  });

  final String title;
  final String assetPath;
  final String routeName;
  final String? countLabel;
  final bool isHero;
}

class ExplorePhotoCard extends StatelessWidget {
  const ExplorePhotoCard({
    super.key,
    required this.data,
    required this.onTap,
  });

  final ExploreCardData data;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Material(
        color: const Color(0xFF241029),
        child: InkWell(
          onTap: onTap,
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.asset(
                data.assetPath,
                fit: BoxFit.cover,
                errorBuilder: (_, error, stackTrace) => const DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFF4B164C), Color(0xFF1A091D)],
                    ),
                  ),
                ),
              ),
              const DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.black26,
                      Colors.transparent,
                      Color(0xCC120516),
                    ],
                  ),
                ),
              ),
              if (data.countLabel != null)
                Positioned(
                  top: 10,
                  left: 10,
                  child: _BadgePill(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.person_outline, size: 14, color: Colors.white),
                        const SizedBox(width: 4),
                        Text(
                          data.countLabel!,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              Positioned(
                top: 10,
                right: 10,
                child: _BadgePill(
                  child: const Icon(Icons.north_east, size: 16, color: Colors.white),
                ),
              ),
              Positioned(
                left: 14,
                right: 14,
                bottom: 12,
                child: Text(
                  data.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: data.isHero ? 20 : 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BadgePill extends StatelessWidget {
  const _BadgePill({required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.black45,
        borderRadius: BorderRadius.circular(999),
      ),
      child: child,
    );
  }
}