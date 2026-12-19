// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../theme/meldora_theme.dart';

/// Connected-nodes logo representing collective intelligence becoming action.
class MeldoraLogo extends StatelessWidget {
  const MeldoraLogo({
    super.key,
    this.size = 36,
    this.showWordmark = true,
    this.light = false,
  });

  final double size;
  final bool showWordmark;
  final bool light;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            gradient: MeldoraColors.accentGradient,
            borderRadius: BorderRadius.circular(size * 0.28),
            boxShadow: [
              BoxShadow(
                color: MeldoraColors.electricBlue.withValues(alpha: 0.25),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: CustomPaint(painter: _NodesPainter()),
        ),
        if (showWordmark) ...[
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'MELDORA',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: size * 0.48,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.4,
                  height: 1.0,
                  color: light ? Colors.white : MeldoraColors.navy,
                ),
              ),
              Text(
                'COLLECTIVE ACTION',
                style: GoogleFonts.inter(
                  fontSize: (size * 0.22).clamp(8.5, 11.0),
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.2,
                  color: light
                      ? MeldoraColors.cyan.withValues(alpha: 0.9)
                      : MeldoraColors.textSecondary,
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }
}

class _NodesPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final linePaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.85)
      ..strokeWidth = w * 0.075
      ..strokeCap = StrokeCap.round;

    final pTopLeft = Offset(w * 0.27, h * 0.30);
    final pTopRight = Offset(w * 0.73, h * 0.30);
    final pCenter = Offset(w * 0.50, h * 0.54);
    final pBottom = Offset(w * 0.50, h * 0.76);

    canvas.drawLine(pTopLeft, pCenter, linePaint);
    canvas.drawLine(pTopRight, pCenter, linePaint);
    canvas.drawLine(pCenter, pBottom, linePaint);
    canvas.drawLine(pTopLeft, pTopRight, linePaint..color = Colors.white38);

    final dotPaint = Paint()..color = Colors.white;
    final accentDot = Paint()..color = MeldoraColors.cyan;

    canvas.drawCircle(pTopLeft, w * 0.095, dotPaint);
    canvas.drawCircle(pTopRight, w * 0.095, dotPaint);
    canvas.drawCircle(pBottom, w * 0.095, dotPaint);
    canvas.drawCircle(pCenter, w * 0.115, accentDot);
    canvas.drawCircle(pCenter, w * 0.055, dotPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
