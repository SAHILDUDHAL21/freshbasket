import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/colors.dart';
import '../../../core/routes/app_routes.dart';
import '../../../providers/cart_provider.dart';
import '../../../providers/order_provider.dart';
import '../../widgets/custom_button.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({Key? key}) : super(key: key);

  @override
  _PaymentScreenState createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  String _selectedMethod = 'UPI';

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Checkout'),
        backgroundColor: AppColors.background,
        elevation: 0,
      ),
      body: cart.itemCount == 0
          ? const Center(child: Text('Your cart is empty!'))
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Delivery Address', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Card(
                    child: ListTile(
                      leading: const Icon(Icons.location_on, color: AppColors.primary),
                      title: const Text('Home'),
                      subtitle: const Text('45, MG Road, Colaba, Mumbai, 400001'),
                      trailing: IconButton(icon: const Icon(Icons.edit), onPressed: () {}),
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Text('Payment Method', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  _buildPaymentOption('UPI', Icons.qr_code),
                  _buildPaymentOption('Credit/Debit Card', Icons.credit_card),
                  _buildPaymentOption('Cash on Delivery', Icons.money),
                  const SizedBox(height: 24),
                  const Text('Order Summary', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        children: [
                          _buildSummaryRow('Subtotal', '₹${cart.totalAmount.toStringAsFixed(2)}'),
                          const SizedBox(height: 8),
                          _buildSummaryRow('Delivery Fee', '₹2.00'),
                          const Divider(height: 24),
                          _buildSummaryRow(
                            'Total',
                            '₹${(cart.totalAmount + 2.00).toStringAsFixed(2)}',
                            isBold: true,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),
                  CustomButton(
                    text: 'Pay Now',
                    onPressed: () {
                      if (cart.itemCount > 0) {
                        final cartItems = cart.items.values.toList();
                        Provider.of<OrderProvider>(context, listen: false).addOrder(cartItems, cart.totalAmount + 2.0);
                        cart.clear();
                        Navigator.pushReplacementNamed(context, AppRoutes.showOrder);
                      }
                    },
                  ),
                ],
              ),
            ),
    );
  }

  Widget _buildPaymentOption(String title, IconData icon) {
    return RadioListTile<String>(
      title: Row(
        children: [
          Icon(icon, color: AppColors.primary),
          const SizedBox(width: 16),
          Text(title),
        ],
      ),
      value: title,
      groupValue: _selectedMethod,
      activeColor: AppColors.primary,
      onChanged: (value) {
        setState(() {
          _selectedMethod = value!;
        });
      },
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
