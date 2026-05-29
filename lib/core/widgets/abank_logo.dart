import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// A Bank logotype inspired by abank.kg (green tile + “Bank” wordmark).
class AbankLogo extends StatelessWidget {
  const AbankLogo({
    super.key,
    this.size = 36,
    this.showWordmark = true,
    this.compact = false,
  });

  final double size;
  final bool showWordmark;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final iconSize = compact ? size * 0.85 : size;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: iconSize,
          height: iconSize,
          decoration: BoxDecoration(
            color: AppColors.primaryGreen,
            borderRadius: BorderRadius.circular(iconSize * 0.22),
            boxShadow: [
              BoxShadow(
                color: AppColors.primaryGreen.withValues(alpha: 0.25),
                blurRadius: 6,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          alignment: Alignment.center,
          child: Text(
            'A',
            style: TextStyle(
              color: Colors.white,
              fontSize: iconSize * 0.55,
              fontWeight: FontWeight.w700,
              height: 1,
            ),
          ),
        ),
        if (showWordmark) ...[
          SizedBox(width: compact ? 6 : 8),
          Text(
            'Bank',
            style: TextStyle(
              color: AppColors.primaryGreen,
              fontSize: compact ? iconSize * 0.45 : iconSize * 0.5,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.5,
              height: 1,
            ),
          ),
        ],
      ],
    );
  }
}
