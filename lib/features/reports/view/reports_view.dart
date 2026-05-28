import 'dart:math';
import 'package:flutter/material.dart';
import 'package:hisab_kitab/theme/theme.dart';
import 'package:hisab_kitab/core/design/app_pading.dart';
import 'package:hisab_kitab/core/common_component/common_widget.dart';
import 'package:hisab_kitab/core/common_component/app_animated_button.dart';

class ReportsView extends StatefulWidget {
  const ReportsView({super.key});

  @override
  State<ReportsView> createState() => _ReportsViewState();
}

class _ReportsViewState extends State<ReportsView> {
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final metrics = [
      _ReportMetric(
        title: 'OVERALL PRODUCTIVITY',
        value: '94.2%',
        sub: '+4.3% increase since last week',
        icon: Icons.speed_rounded,
        color: const Color(0xFF10B981),
      ),
      _ReportMetric(
        title: 'TASK COMPLETION EFFICIENCY',
        value: '91.8%',
        sub: 'Average turnaround 4.2 hours',
        icon: Icons.hourglass_top_rounded,
        color: const Color(0xFF4F46E5),
      ),
      _ReportMetric(
        title: 'QUALITY RATING SCORE',
        value: '98.6%',
        sub: '4.8/5 Customer rating score',
        icon: Icons.star_rounded,
        color: const Color(0xFFF59E0B),
      ),
    ];

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SingleChildScrollView(
        padding: AppPadding.page(context),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- Custom Header Breadcrumbs ---
            Row(
              children: [
                const Text('Dashboard', style: TextStyle(color: Colors.grey, fontSize: 13)),
                Icon(Icons.chevron_right, size: 14, color: Colors.grey.withOpacity(0.5)),
                const Text(
                  'Reports',
                  style: TextStyle(color: Color(0xFF4F46E5), fontSize: 13, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 8),

            // --- Header Row ---
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Analytical Reports',
                      style: AppTextStyles.pageTitle.copyWith(
                        color: isDark ? Colors.white : AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    const Text(
                      'Analyze productivity logs, operational efficiency, and delivery success metrics.',
                      style: AppTextStyles.bodySmall,
                    ),
                  ],
                ),
                AppAnimatedButton(
                  onTap: () {},
                  backgroundColor: const Color(0xFF4F46E5),
                  foregroundColor: Colors.white,
                  icon: const Icon(Icons.download_rounded, size: 16),
                  child: const Text('Export PDF Report'),
                ),
              ],
            ),

            const SizedBox(height: AppSpacing.lg),

            // --- Metric row ---
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: metrics.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: MediaQuery.of(context).size.width < 600 ? 1 : 3,
                crossAxisSpacing: AppSpacing.md,
                mainAxisSpacing: AppSpacing.md,
                mainAxisExtent: 110,
              ),
              itemBuilder: (context, index) {
                final m = metrics[index];
                return Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: isDark ? const Color(0xFF253649) : Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: isDark ? Colors.white12 : AppColors.border),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: isDark ? m.color.withOpacity(0.15) : m.color.withOpacity(0.08),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(m.icon, color: m.color, size: 20),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(m.title, style: const TextStyle(color: Colors.grey, fontSize: 10, fontWeight: FontWeight.bold)),
                            const SizedBox(height: 2),
                            Text(
                              m.value,
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                                color: isDark ? Colors.white : AppColors.textPrimary,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(m.sub, style: const TextStyle(color: Colors.grey, fontSize: 11), overflow: TextOverflow.ellipsis),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),

            const SizedBox(height: AppSpacing.lg),

            // --- Trend Chart Card ---
            Container(
              padding: const EdgeInsets.all(20),
              height: 380,
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF253649) : Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: isDark ? Colors.white12 : AppColors.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text('Active Task & Delivery Trends', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  const Spacer(),
                  SizedBox(
                    height: 260,
                    child: CustomPaint(
                      painter: _ReportTrendPainter(isDark: isDark),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ReportTrendPainter extends CustomPainter {
  final bool isDark;
  _ReportTrendPainter({required this.isDark});

  @override
  void paint(Canvas canvas, Size size) {
    final paintGrid = Paint()
      ..color = isDark ? Colors.white10 : Colors.black.withOpacity(0.04)
      ..strokeWidth = 1;

    // Draw horizontal grid lines
    for (int i = 0; i < 6; i++) {
      final y = size.height * (i / 5);
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paintGrid);
    }

    final points = [
      Offset(size.width * 0.05, size.height * 0.8),
      Offset(size.width * 0.2, size.height * 0.7),
      Offset(size.width * 0.35, size.height * 0.45),
      Offset(size.width * 0.5, size.height * 0.6),
      Offset(size.width * 0.65, size.height * 0.35),
      Offset(size.width * 0.8, size.height * 0.25),
      Offset(size.width * 0.95, size.height * 0.15),
    ];

    // Area path with gradient
    final pathArea = Path();
    pathArea.moveTo(points.first.dx, size.height);
    for (var pt in points) {
      pathArea.lineTo(pt.dx, pt.dy);
    }
    pathArea.lineTo(points.last.dx, size.height);
    pathArea.close();

    final paintArea = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          const Color(0xFF10B981).withOpacity(0.3),
          const Color(0xFF10B981).withOpacity(0.0),
        ],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height))
      ..style = PaintingStyle.fill;

    canvas.drawPath(pathArea, paintArea);

    // Line path
    final pathLine = Path();
    pathLine.moveTo(points.first.dx, points.first.dy);
    for (int i = 1; i < points.length; i++) {
      pathLine.lineTo(points[i].dx, points[i].dy);
    }

    final paintLine = Paint()
      ..color = const Color(0xFF10B981)
      ..strokeWidth = 3.5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawPath(pathLine, paintLine);

    // Draw active point circle
    final activePt = points.last;
    canvas.drawCircle(activePt, 6, Paint()..color = Colors.white);
    canvas.drawCircle(activePt, 4, Paint()..color = const Color(0xFF10B981));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _ReportMetric {
  final String title;
  final String value;
  final String sub;
  final IconData icon;
  final Color color;

  _ReportMetric({
    required this.title,
    required this.value,
    required this.sub,
    required this.icon,
    required this.color,
  });
}
