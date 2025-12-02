import 'package:flutter/material.dart';
import 'dart:math' as math;

/// CustomPainter để vẽ biểu đồ tròn (Pie Chart)
class PieChartPainter extends CustomPainter {
  final List<PieChartSegment> segments;
  final double strokeWidth;
  final bool showLabels;

  PieChartPainter({
    required this.segments,
    this.strokeWidth = 2.0,
    this.showLabels = true,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (segments.isEmpty) return;

    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) / 2 - strokeWidth;
    final rect = Rect.fromCircle(center: center, radius: radius);

    double startAngle = -math.pi / 2; // Bắt đầu từ trên cùng

    // Tính tổng giá trị để tính phần trăm
    final total = segments.fold<double>(
      0.0,
      (sum, segment) => sum + segment.value,
    );

    if (total == 0) return;

    // Vẽ các segment
    for (int i = 0; i < segments.length; i++) {
      final segment = segments[i];
      final sweepAngle = (segment.value / total) * 2 * math.pi;

      // Vẽ cung tròn
      final paint = Paint()
        ..color = segment.color
        ..style = PaintingStyle.fill;

      canvas.drawArc(
        rect,
        startAngle,
        sweepAngle,
        true,
        paint,
      );

      // Vẽ viền
      final strokePaint = Paint()
        ..color = Colors.white
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth;

      canvas.drawArc(
        rect,
        startAngle,
        sweepAngle,
        true,
        strokePaint,
      );

      // Vẽ label nếu cần
      if (showLabels && segment.label != null) {
        final labelAngle = startAngle + sweepAngle / 2;
        final labelRadius = radius * 0.7;
        final labelX = center.dx + labelRadius * math.cos(labelAngle);
        final labelY = center.dy + labelRadius * math.sin(labelAngle);

        final textPainter = TextPainter(
          text: TextSpan(
            text: segment.label,
            style: TextStyle(
              color: _getContrastColor(segment.color),
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
          textDirection: TextDirection.ltr,
          textAlign: TextAlign.center,
        );
        textPainter.layout();
        textPainter.paint(
          canvas,
          Offset(
            labelX - textPainter.width / 2,
            labelY - textPainter.height / 2,
          ),
        );
      }

      startAngle += sweepAngle;
    }
  }

  Color _getContrastColor(Color color) {
    // Tính độ sáng để chọn màu chữ phù hợp
    final luminance = color.computeLuminance();
    return luminance > 0.5 ? Colors.black87 : Colors.white;
  }

  @override
  bool shouldRepaint(PieChartPainter oldDelegate) {
    return oldDelegate.segments != segments ||
        oldDelegate.strokeWidth != strokeWidth ||
        oldDelegate.showLabels != showLabels;
  }
}

/// Class đại diện cho một segment trong biểu đồ tròn
class PieChartSegment {
  final double value;
  final Color color;
  final String? label;

  PieChartSegment({
    required this.value,
    required this.color,
    this.label,
  });
}

