import 'package:flutter/material.dart';
import '../../../core/constants/colors.dart';

class OffersScreen extends StatelessWidget {
  const OffersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Offers & Discounts'),
        backgroundColor: AppColors.background,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildOfferCard(
            'Flash Sale!',
            'Up to 50% off on fresh fruits',
            Icons.flash_on,
            [const Color(0xFFFF5252), const Color(0xFFFF1744)],
          ),
          const SizedBox(height: 16),
          _buildOfferCard(
            'Weekend Special',
            'Flat ₹10 cashback on orders above ₹50',
            Icons.card_giftcard,
            [const Color(0xFF448AFF), const Color(0xFF2979FF)],
          ),
          const SizedBox(height: 16),
          _buildOfferCard(
            'Free Delivery',
            'Use code FREEDEL on your first order',
            Icons.local_shipping,
            [AppColors.primary, const Color(0xFF43A047)],
          ),
        ],
      ),
    );
  }

  Widget _buildOfferCard(String title, String subtitle, IconData icon, List<Color> gradientColors) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: LinearGradient(colors: gradientColors),
        boxShadow: [
          BoxShadow(
            color: gradientColors[0].withValues(alpha: 0.4),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(icon, size: 48, color: AppColors.white),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: AppColors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
