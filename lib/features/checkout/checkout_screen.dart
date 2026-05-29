import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fashion_store_app/core/providers/cart_provider.dart';
import 'package:fashion_store_app/core/providers/order_provider.dart';
import 'package:fashion_store_app/core/providers/session_provider.dart';

import 'package:fashion_store_app/core/theme/app_colors.dart';

import '../orders/order_detail_screen.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final _formKey = GlobalKey<FormState>();
  String? fullName;
  String? email;
  String? address;
  String? city;
  String? zipCode;
  String? phone;
  String selectedPayment = 'card';
  String? promoCode;
  bool agreeToTerms = false;
  bool isSubmitting = false;

  @override
  Widget build(BuildContext context) {
    final sessionUser = context.watch<SessionProvider>().user;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: AppColors.navyDark,
        elevation: 0,
        title: const Text(
          'Checkout',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: AppColors.navyDark,
          ),
        ),
        centerTitle: false,
      ),
      body: Consumer<CartProvider>(
        builder: (context, cartProvider, child) {
          return SingleChildScrollView(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Shipping Information',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: AppColors.navyDark,
                          ),
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          initialValue: sessionUser?.name,
                          decoration: _inputDecoration(
                            labelText: 'Full Name',
                            icon: Icons.person_rounded,
                          ),
                          validator: (value) =>
                              value?.isEmpty ?? true ? 'Please enter your full name' : null,
                          onSaved: (value) => fullName = value,
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          initialValue: sessionUser?.email,
                          decoration: _inputDecoration(
                            labelText: 'Email',
                            icon: Icons.email_rounded,
                          ),
                          validator: (value) =>
                              value?.isEmpty ?? true ? 'Please enter your email' : null,
                          onSaved: (value) => email = value,
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          decoration: _inputDecoration(
                            labelText: 'Phone Number',
                            icon: Icons.phone_rounded,
                          ),
                          validator: (value) => value?.isEmpty ?? true
                              ? 'Please enter your phone number'
                              : null,
                          onSaved: (value) => phone = value,
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          decoration: _inputDecoration(
                            labelText: 'Street Address',
                            icon: Icons.location_on_rounded,
                          ),
                          validator: (value) =>
                              value?.isEmpty ?? true ? 'Please enter your address' : null,
                          onSaved: (value) => address = value,
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(
                              child: TextFormField(
                                decoration: _inputDecoration(
                                  labelText: 'City',
                                  icon: Icons.apartment_rounded,
                                ),
                                validator: (value) =>
                                    value?.isEmpty ?? true ? 'Required' : null,
                                onSaved: (value) => city = value,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: TextFormField(
                                decoration: _inputDecoration(
                                  labelText: 'Zip Code',
                                  icon: Icons.pin_rounded,
                                ),
                                validator: (value) =>
                                    value?.isEmpty ?? true ? 'Required' : null,
                                onSaved: (value) => zipCode = value,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 28),
                        const Text(
                          'Payment Method',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: AppColors.navyDark,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: Colors.grey[200]!,
                              width: 1,
                            ),
                          ),
                          child: Column(
                            children: [
                              _paymentOption('card', 'Credit Card', Icons.credit_card_rounded),
                              Divider(height: 1, color: Colors.grey[200]),
                              _paymentOption('paypal', 'PayPal', Icons.paypal_rounded),
                              Divider(height: 1, color: Colors.grey[200]),
                              _paymentOption(
                                'cod',
                                'Cash on Delivery',
                                Icons.account_balance_wallet_rounded,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 28),
                        const Text(
                          'Promo Code',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: AppColors.navyDark,
                          ),
                        ),
                        const SizedBox(height: 8),
                        TextField(
                          decoration: _inputDecoration(
                            labelText: 'Enter promo code',
                            icon: Icons.local_offer_rounded,
                          ).copyWith(
                            suffixIcon: TextButton(
                              onPressed: () {},
                              child: const Text(
                                'Apply',
                                style: TextStyle(
                                  color: AppColors.goldAccent,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                          onChanged: (value) => promoCode = value,
                        ),
                        const SizedBox(height: 28),
                        CheckboxListTile(
                          title: Text(
                            'I agree to the Terms & Conditions',
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.grey[700],
                            ),
                          ),
                          value: agreeToTerms,
                          onChanged: (value) {
                            setState(() => agreeToTerms = value ?? false);
                          },
                          activeColor: AppColors.goldAccent,
                          controlAffinity: ListTileControlAffinity.leading,
                        ),
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.grey[50],
                    border: Border(
                      top: BorderSide(
                        color: Colors.grey[200]!,
                        width: 1,
                      ),
                    ),
                  ),
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Order Summary',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: AppColors.navyDark,
                            ),
                          ),
                          Text(
                            '${cartProvider.items.length} items',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      _summaryRow('Subtotal', cartProvider.totalPrice),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Shipping',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey[600],
                            ),
                          ),
                          const Text(
                            'Free',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: Colors.green,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      _summaryRow('Tax (10%)', cartProvider.totalPrice * 0.1),
                      const SizedBox(height: 12),
                      Divider(color: Colors.grey[300]),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Total Amount',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: AppColors.navyDark,
                            ),
                          ),
                          Text(
                            '\$${(cartProvider.totalPrice * 1.1).toStringAsFixed(2)}',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: AppColors.goldAccent,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Container(
                        width: double.infinity,
                        height: 56,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          gradient: const LinearGradient(
                            colors: [
                              AppColors.goldAccent,
                              AppColors.goldDark,
                            ],
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.goldAccent.withOpacity(0.4),
                              blurRadius: 15,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),
                        child: Material(
                          color: Colors.transparent,
                          child: InkWell(
                            onTap: agreeToTerms &&
                                    cartProvider.items.isNotEmpty &&
                                    !isSubmitting
                                ? () => _placeOrder(context, cartProvider)
                                : null,
                            borderRadius: BorderRadius.circular(12),
                            child: Center(
                              child: isSubmitting
                                  ? const SizedBox(
                                      width: 22,
                                      height: 22,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2.5,
                                        color: Colors.white,
                                      ),
                                    )
                                  : const Text(
                                      'PLACE ORDER',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                        letterSpacing: 1.2,
                                      ),
                                    ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Future<void> _placeOrder(BuildContext context, CartProvider cartProvider) async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    _formKey.currentState!.save();
    setState(() => isSubmitting = true);
    final orderProvider = context.read<OrderProvider>();
    final navigator = Navigator.of(context);
    final messenger = ScaffoldMessenger.of(context);

    try {
      final order = await orderProvider.placeOrder(
        customerName: fullName ?? '',
        customerEmail: email ?? '',
        customerPhone: phone ?? '',
        shippingAddress: '$address, $city, $zipCode',
        paymentMethod: _getPaymentMethodName(selectedPayment),
        promoCode: promoCode,
        cartItems: cartProvider.items,
      );

      String? cartWarning;
      try {
        await cartProvider.clearCart();
      } catch (error) {
        cartWarning =
            'Order placed, but the cart could not be cleared locally: $error';
      }

      if (!mounted) {
        return;
      }

      messenger.showSnackBar(
        SnackBar(
          content: Text(
            cartWarning ?? 'Order placed successfully: ${order.orderId}',
          ),
          backgroundColor: cartWarning == null ? Colors.green : Colors.orange,
        ),
      );

      await navigator.pushReplacement(
        MaterialPageRoute(
          builder: (_) => OrderDetailScreen(order: order),
        ),
      );
    } catch (error) {
      if (!mounted) {
        return;
      }

      messenger.showSnackBar(
        SnackBar(
          content: Text(error.toString()),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) {
        setState(() => isSubmitting = false);
      }
    }
  }

  Widget _paymentOption(String value, String label, IconData icon) {
    return RadioListTile<String>(
      title: Row(
        children: [
          Icon(
            icon,
            color: AppColors.goldAccent,
            size: 20,
          ),
          const SizedBox(width: 12),
          Text(
            label,
            style: const TextStyle(
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
      value: value,
      groupValue: selectedPayment,
      onChanged: (newValue) {
        setState(() => selectedPayment = newValue!);
      },
      activeColor: AppColors.goldAccent,
    );
  }

  InputDecoration _inputDecoration({
    required String labelText,
    required IconData icon,
  }) {
    return InputDecoration(
      labelText: labelText,
      prefixIcon: Icon(
        icon,
        color: AppColors.goldAccent,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(
          color: Colors.grey[300]!,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(
          color: AppColors.goldAccent,
          width: 2,
        ),
      ),
    );
  }

  Widget _summaryRow(String label, double amount) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 14,
            color: Colors.grey[600],
          ),
        ),
        Text(
          '\$${amount.toStringAsFixed(2)}',
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: AppColors.navyDark,
          ),
        ),
      ],
    );
  }

  String _getPaymentMethodName(String selectedPayment) {
    switch (selectedPayment) {
      case 'card':
        return 'Credit Card';
      case 'paypal':
        return 'PayPal';
      case 'cod':
        return 'Cash on Delivery';
      default:
        return 'Credit Card';
    }
  }
}
