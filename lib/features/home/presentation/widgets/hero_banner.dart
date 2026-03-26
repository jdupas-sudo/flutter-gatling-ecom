import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class HeroBanner extends StatelessWidget {
  final VoidCallback? onShopNow;

  const HeroBanner({super.key, this.onShopNow});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        gradient: AppColors.heroGradient,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Shop the\nLatest Trends',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w700,
              color: AppColors.white,
              height: 1.2,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Free shipping on orders over \$50',
            style: TextStyle(
              fontSize: 14,
              color: AppColors.white.withValues(alpha: 0.9),
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: onShopNow,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.white,
              foregroundColor: AppColors.indigo,
              padding:
                  const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
            ),
            child: const Text(
              'Shop Now',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}
