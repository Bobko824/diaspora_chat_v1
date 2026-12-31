import 'package:flutter/material.dart';

class SettingsQrBarcodePainter extends CustomPainter {
  SettingsQrBarcodePainter({required this.seed, required this.fg, required this.bg});
  final int seed;
  final Color fg;
  final Color bg;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(Offset.zero & size, Paint()..color = bg);
    const cells = 21;
    final cell = size.width / cells;
    final paint = Paint()..color = fg;

    void drawFinder(int r0, int c0) {
      for (var r = 0; r < 7; r++) {
        for (var c = 0; c < 7; c++) {
          final border = r == 0 || r == 6 || c == 0 || c == 6;
          final inner = r >= 2 && r <= 4 && c >= 2 && c <= 4;
          if (border || inner) {
            canvas.drawRect(Rect.fromLTWH((c0 + c) * cell, (r0 + r) * cell, cell, cell), paint);
          }
        }
      }
    }

    drawFinder(0, 0);
    drawFinder(0, cells - 7);
    drawFinder(cells - 7, 0);

    for (var r = 0; r < cells; r++) {
      for (var c = 0; c < cells; c++) {
        final inFinder = (r < 8 && c < 8) || (r < 8 && c >= cells - 8) || (r >= cells - 8 && c < 8);
        if (inFinder) continue;
        final hash = ((r * 73856093) ^ (c * 19349663) ^ (seed * 83492791)).abs();
        if (hash % 3 != 0) {
          canvas.drawRect(Rect.fromLTWH(c * cell, r * cell, cell * 0.94, cell * 0.94), paint);
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant SettingsQrBarcodePainter old) =>
      old.seed != seed || old.fg != fg || old.bg != bg;
}

void showLinkDeviceDialog(BuildContext context, Color gold) {
  var seed = 409;
  showDialog<void>(
    context: context,
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, setS) => AlertDialog(
        backgroundColor: const Color(0xFF24132C),
        title: const Text('Link Desktop or Device', style: TextStyle(color: Colors.white)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
              child: CustomPaint(
                size: const Size(180, 180),
                painter: SettingsQrBarcodePainter(seed: seed, fg: const Color(0xFF160B1B), bg: Colors.white),
              ),
            ),
            const SizedBox(height: 12),
            Text('Pairing code: HG-${1000 + (seed % 8999)}', style: TextStyle(color: gold, fontWeight: FontWeight.w700)),
            const SizedBox(height: 4),
            const Text('Scan this barcode from Habesha Gold Desktop to link.', textAlign: TextAlign.center, style: TextStyle(color: Colors.white70, fontSize: 12)),
          ],
        ),
        actions: [
          TextButton(onPressed: () => setS(() => seed += 17), child: Text('Refresh code', style: TextStyle(color: gold))),
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Close', style: TextStyle(color: Colors.white70))),
        ],
      ),
    ),
  );
}