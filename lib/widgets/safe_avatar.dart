import 'package:flutter/material.dart';

class SafeAvatar extends StatefulWidget {
  const SafeAvatar({
    super.key,
    this.imageUrl,
    required this.fallbackText,
    this.radius = 20,
  });

  final String? imageUrl;
  final String fallbackText;
  final double radius;

  @override
  State<SafeAvatar> createState() => _SafeAvatarState();
}

class _SafeAvatarState extends State<SafeAvatar> {
  bool _loadFailed = false;

  @override
  void didUpdateWidget(covariant SafeAvatar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.imageUrl != widget.imageUrl) {
      _loadFailed = false;
    }
  }

  bool get _hasValidNetworkUrl {
    final url = widget.imageUrl?.trim();
    if (url == null || url.isEmpty) return false;
    final uri = Uri.tryParse(url);
    return uri != null && (uri.scheme == 'http' || uri.scheme == 'https');
  }

  String get _initials {
    final parts = widget.fallbackText
        .trim()
        .split(RegExp(r'\s+'))
        .where((part) => part.isNotEmpty)
        .toList();
    if (parts.isEmpty) return '?';
    if (parts.length == 1) {
      return parts.first.substring(0, 1).toUpperCase();
    }
    return '${parts.first.substring(0, 1)}${parts.last.substring(0, 1)}'
        .toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final showNetwork = _hasValidNetworkUrl && !_loadFailed;

    return CircleAvatar(
      radius: widget.radius,
      backgroundImage: showNetwork ? NetworkImage(widget.imageUrl!.trim()) : null,
      onBackgroundImageError: showNetwork
       ? (exception, stackTrace) {
              if (mounted && !_loadFailed) {
                setState(() => _loadFailed = true);
              }
            }
          : null,
      child: showNetwork
          ? null
          : Text(
              _initials,
              style: TextStyle(fontSize: widget.radius * 0.65),
            ),
    );
  }
}