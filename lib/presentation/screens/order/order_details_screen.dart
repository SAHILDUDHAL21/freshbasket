import 'package:flutter/material.dart';
import '../../../core/constants/colors.dart';
import '../../../data/models/order_model.dart';

class OrderDetailsScreen extends StatelessWidget {
  const OrderDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final order = ModalRoute.of(context)?.settings.arguments as OrderModel?;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Order Details'),
        backgroundColor: AppColors.background,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.border),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Order ID', style: TextStyle(color: AppColors.textSecondary)),
                      const SizedBox(height: 4),
                      Text(order != null ? '#${order.id.substring(order.id.length - 8)}' : '#1000', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      const Text('Status', style: TextStyle(color: AppColors.textSecondary)),
                      const SizedBox(height: 4),
                      Text(order?.status ?? 'Delivered', style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold, fontSize: 16)),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Text('Items', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Card(
              child: Column(
                children: order != null
                    ? order.products.map((p) => Column(
                          children: [
                            _buildItemRow(p.product.name, 'x${p.quantity}', '₹${((p.product.price * (1 - p.product.discount / 100)) * p.quantity).toStringAsFixed(2)}'),
                            const Divider(height: 1),
                          ],
                        )).toList()
                    : [
                        _buildItemRow('Fresh Apples', 'x2', '₹9.98'),
                        const Divider(),
                        _buildItemRow('Whole Milk', 'x1', '₹3.49'),
                      ],
              ),
            ),
            const SizedBox(height: 24),
            const Text('Delivery Details', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    Row(
                      children: const [
                        Icon(Icons.person, color: AppColors.primary),
                        SizedBox(width: 16),
                        Text('Rahul Sharma', style: TextStyle(fontWeight: FontWeight.bold)),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: const [
                        Icon(Icons.location_on, color: AppColors.primary),
                        SizedBox(width: 16),
                        Expanded(child: Text('45, MG Road, Colaba, Mumbai, 400001')),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            const Text('Payment Summary', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    _buildSummaryRow('Subtotal', '₹${order != null ? (order.amount - 2.0).toStringAsFixed(2) : "13.47"}'),
                    const SizedBox(height: 8),
                    _buildSummaryRow('Delivery Fee', '₹2.00'),
                    const Divider(height: 24),
                    _buildSummaryRow('Total', '₹${order != null ? order.amount.toStringAsFixed(2) : "15.47"}', isBold: true),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildItemRow(String name, String qty, String price) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Row(
              children: [
                Text(qty, style: const TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(width: 16),
                Text(name),
              ],
            ),
          ),
          Text(price, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(String title, String amount, {bool isBold = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: isBold ? 18 : 14,
            fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
          ),
        ),
        Text(
          amount,
          style: TextStyle(
            fontSize: isBold ? 18 : 14,
            fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            color: isBold ? AppColors.primary : AppColors.textPrimary,
          ),
        ),
      ],
    );
  }
}
