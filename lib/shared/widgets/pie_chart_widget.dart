import 'package:flutter/material.dart';
import 'pie_chart_painter.dart';

/// Widget hiển thị biểu đồ tròn (Pie Chart)
class PieChartWidget extends StatelessWidget {
  final List<PieChartSegment> segments;
  final double size;
  final double strokeWidth;
  final bool showLabels;
  final List<Widget>? legend;

  const PieChartWidget({
    super.key,
    required this.segments,
    this.size = 200,
    this.strokeWidth = 2.0,
    this.showLabels = true,
    this.legend,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: size,
          height: size,
          child: CustomPaint(
            painter: PieChartPainter(
              segments: segments,
              strokeWidth: strokeWidth,
              showLabels: showLabels,
            ),
          ),
        ),
        if (legend != null && legend!.isNotEmpty) ...[
          const SizedBox(height: 16),
          Wrap(
            spacing: 16,
            runSpacing: 8,
            alignment: WrapAlignment.center,
            children: legend!,
          ),
        ],
      ],
    );
  }
}

/// Widget hiển thị legend item cho biểu đồ
class LegendItem extends StatelessWidget {
  final Color color;
  final String label;
  final String? value;

  const LegendItem({
    super.key,
    required this.color,
    required this.label,
    this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 16,
          height: 16,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white, width: 2),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
        if (value != null) ...[
          const SizedBox(width: 4),
          Text(
            value!,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Colors.grey[700],
            ),
          ),
        ],
      ],
    );
  }
}

