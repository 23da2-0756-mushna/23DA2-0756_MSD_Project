import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fashion_store_app/core/providers/cart_provider.dart';
import 'package:fashion_store_app/core/providers/order_provider.dart';
import 'package:fashion_store_app/core/models/order_model.dart';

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: Color(0xFF134E4A),
        elevation: 0,
        title: Text(
          "Checkout",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Color(0xFF134E4A),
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
                  padding: EdgeInsets.all(16),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Shipping Information
                        Text(
                          "Shipping Information",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF134E4A),
                          ),
                        ),
                        SizedBox(height: 16),
                        // Full Name
                        TextFormField(
                          decoration: InputDecoration(
                            labelText: "Full Name",
                            prefixIcon: Icon(
                              Icons.person_rounded,
                              color: Color(0xFF0D9488),
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(
                                color: Colors.grey[300]!,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(
                                color: Color(0xFF0D9488),
                                width: 2,
                              ),
                            ),
                          ),
                          validator: (value) {
                            if (value?.isEmpty ?? true) {
                              return "Please enter your full name";
                            }
                            return null;
                          },
                          onSaved: (value) => fullName = value,
                        ),
                        SizedBox(height: 12),
                        // Email
                        TextFormField(
                          decoration: InputDecoration(
                            labelText: "Email",
                            prefixIcon: Icon(
                              Icons.email_rounded,
                              color: Color(0xFF0D9488),
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(
                                color: Colors.grey[300]!,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(
                                color: Color(0xFF0D9488),
                                width: 2,
                              ),
                            ),
                          ),
                          validator: (value) {
                            if (value?.isEmpty ?? true) {
                              return "Please enter your email";
                            }
                            return null;
                          },
                          onSaved: (value) => email = value,
                        ),
                        SizedBox(height: 12),
                        // Phone
                        TextFormField(
                          decoration: InputDecoration(
                            labelText: "Phone Number",
                            prefixIcon: Icon(
                              Icons.phone_rounded,
                              color: Color(0xFF0D9488),
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(
                                color: Colors.grey[300]!,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(
                                color: Color(0xFF0D9488),
                                width: 2,
                              ),
                            ),
                          ),
                          validator: (value) {
                            if (value?.isEmpty ?? true) {
                              return "Please enter your phone number";
                            }
                            return null;
                          },
                          onSaved: (value) => phone = value,
                        ),
                        SizedBox(height: 12),
                        // Address
                        TextFormField(
                          decoration: InputDecoration(
                            labelText: "Street Address",
                            prefixIcon: Icon(
                              Icons.location_on_rounded,
                              color: Color(0xFF0D9488),
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(
                                color: Colors.grey[300]!,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(
                                color: Color(0xFF0D9488),
                                width: 2,
                              ),
                            ),
                          ),
                          validator: (value) {
                            if (value?.isEmpty ?? true) {
                              return "Please enter your address";
                            }
                            return null;
                          },
                          onSaved: (value) => address = value,
                        ),
                        SizedBox(height: 12),
                        // City and Zip Code
                        Row(
                          children: [
                            Expanded(
                              child: TextFormField(
                                decoration: InputDecoration(
                                  labelText: "City",
                                  prefixIcon: Icon(
                                    Icons.apartment_rounded,
                                    color: Color(0xFF0D9488),
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide(
                                      color: Colors.grey[300]!,
                                    ),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide(
                                      color: Color(0xFF0D9488),
                                      width: 2,
                                    ),
                                  ),
                                ),
                                validator: (value) {
                                  if (value?.isEmpty ?? true) {
                                    return "Required";
                                  }
                                  return null;
                                },
                                onSaved: (value) => city = value,
                              ),
                            ),
                            SizedBox(width: 12),
                            Expanded(
                              child: TextFormField(
                                decoration: InputDecoration(
                                  labelText: "Zip Code",
                                  prefixIcon: Icon(
                                    Icons.pin_rounded,
                                    color: Color(0xFF0D9488),
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide(
                                      color: Colors.grey[300]!,
                                    ),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide(
                                      color: Color(0xFF0D9488),
                                      width: 2,
                                    ),
                                  ),
                                ),
                                validator: (value) {
                                  if (value?.isEmpty ?? true) {
                                    return "Required";
                                  }
                                  return null;
                                },
                                onSaved: (value) => zipCode = value,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 28),
                        // Payment Method
                        Text(
                          "Payment Method",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF134E4A),
                          ),
                        ),
                        SizedBox(height: 12),
                        // Payment Options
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
                              RadioListTile<String>(
                                title: Row(
                                  children: [
                                    Icon(
                                      Icons.credit_card_rounded,
                                      color: Color(0xFF0D9488),
                                      size: 20,
                                    ),
                                    SizedBox(width: 12),
                                    Text(
                                      "Credit Card",
                                      style: TextStyle(
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                                value: 'card',
                                groupValue: selectedPayment,
                                onChanged: (value) {
                                  setState(() => selectedPayment = value!);
                                },
                                activeColor: Color(0xFF0D9488),
                              ),
                              Divider(
                                height: 1,
                                color: Colors.grey[200],
                              ),
                              RadioListTile<String>(
                                title: Row(
                                  children: [
                                    Icon(
                                      Icons.paypal_rounded,
                                      color: Color(0xFF0D9488),
                                      size: 20,
                                    ),
                                    SizedBox(width: 12),
                                    Text(
                                      "PayPal",
                                      style: TextStyle(
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                                value: 'paypal',
                                groupValue: selectedPayment,
                                onChanged: (value) {
                                  setState(() => selectedPayment = value!);
                                },
                                activeColor: Color(0xFF0D9488),
                              ),
                              Divider(
                                height: 1,
                                color: Colors.grey[200],
                              ),
                              RadioListTile<String>(
                                title: Row(
                                  children: [
                                    Icon(
                                      Icons.account_balance_wallet_rounded,
                                      color: Color(0xFF0D9488),
                                      size: 20,
                                    ),
                                    SizedBox(width: 12),
                                    Text(
                                      "Cash on Delivery",
                                      style: TextStyle(
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                                value: 'cod',
                                groupValue: selectedPayment,
                                onChanged: (value) {
                                  setState(() => selectedPayment = value!);
                                },
                                activeColor: Color(0xFF0D9488),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 28),
                        // Promo Code
                        Text(
                          "Promo Code",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF134E4A),
                          ),
                        ),
                        SizedBox(height: 8),
                        TextField(
                          decoration: InputDecoration(
                            hintText: "Enter promo code",
                            prefixIcon: Icon(
                              Icons.local_offer_rounded,
                              color: Color(0xFF0D9488),
                            ),
                            suffixIcon: TextButton(
                              onPressed: () {},
                              child: Text(
                                "Apply",
                                style: TextStyle(
                                  color: Color(0xFF0D9488),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(
                                color: Colors.grey[300]!,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(
                                color: Color(0xFF0D9488),
                                width: 2,
                              ),
                            ),
                          ),
                          onChanged: (value) => promoCode = value,
                        ),
                        SizedBox(height: 28),
                        // Terms & Conditions
                        CheckboxListTile(
                          title: Text(
                            "I agree to the Terms & Conditions",
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.grey[700],
                            ),
                          ),
                          value: agreeToTerms,
                          onChanged: (value) {
                            setState(() => agreeToTerms = value ?? false);
                          },
                          activeColor: Color(0xFF0D9488),
                          controlAffinity: ListTileControlAffinity.leading,
                        ),
                        SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),
                // Order Summary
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
                  padding: EdgeInsets.all(16),
                  child: Column(
                    children: [
                      // Order Summary Header
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Order Summary",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF134E4A),
                            ),
                          ),
                          Text(
                            "${cartProvider.items.length} items",
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 16),
                      // Subtotal
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Subtotal",
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey[600],
                            ),
                          ),
                          Text(
                            "\$${cartProvider.totalPrice.toStringAsFixed(2)}",
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: Color(0xFF134E4A),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 8),
                      // Shipping
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Shipping",
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey[600],
                            ),
                          ),
                          Text(
                            "Free",
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: Colors.green,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 8),
                      // Tax
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Tax (10%)",
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey[600],
                            ),
                          ),
                          Text(
                            "\$${(cartProvider.totalPrice * 0.1).toStringAsFixed(2)}",
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: Color(0xFF134E4A),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 12),
                      Divider(color: Colors.grey[300]),
                      SizedBox(height: 12),
                      // Grand Total
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Total Amount",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF134E4A),
                            ),
                          ),
                          Text(
                            "\$${(cartProvider.totalPrice * 1.1).toStringAsFixed(2)}",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF0D9488),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 16),
                      // Place Order Button
                      Container(
                        width: double.infinity,
                        height: 56,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          gradient: LinearGradient(
                            colors: [
                              Color(0xFF0D9488),
                              Color(0xFF06B6D4),
                            ],
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Color(0xFF0D9488).withOpacity(0.4),
                              blurRadius: 15,
                              offset: Offset(0, 5),
                            ),
                          ],
                        ),
                        child: Material(
                          color: Colors.transparent,
                          child: InkWell(
                            onTap: agreeToTerms && cartProvider.items.isNotEmpty
                                ? () {
                                    if (_formKey.currentState!.validate()) {
                                      _formKey.currentState!.save();
                                      
                                      // Generate Order ID
                                      String orderId = 'ORD-${DateTime.now().millisecondsSinceEpoch}';
                                      
                                      // Convert CartItems to OrderItems
                                      List<OrderItem> orderItems = cartProvider.items.map((cartItem) {
                                        return OrderItem(
                                          productId: cartItem.product.id.toString(),
                                          productName: cartItem.product.name,
                                          productImage: cartItem.product.imageUrl,
                                          price: cartItem.product.price,
                                          quantity: cartItem.quantity,
                                        );
                                      }).toList();
                                      
                                      // Calculate totals
                                      double subtotal = cartProvider.totalPrice;
                                      double shippingCost = 0; // Free shipping
                                      double tax = subtotal * 0.1; // 10% tax
                                      double total = subtotal + shippingCost + tax;
                                      
                                      // Create Order
                                      Order order = Order(
                                        orderId: orderId,
                                        orderDate: DateTime.now(),
                                        items: orderItems,
                                        subtotal: subtotal,
                                        tax: tax,
                                        shippingCost: shippingCost,
                                        total: total,
                                        status: OrderStatus.pending,
                                        shippingAddress: '$address, $city, $zipCode',
                                        customerName: fullName ?? '',
                                        customerEmail: email ?? '',
                                        paymentMethod: _getPaymentMethodName(selectedPayment),
                                        estimatedDelivery: DateTime.now().add(Duration(days: 5)),
                                      );
                                      
                                      // Add order to OrderProvider
                                      context.read<OrderProvider>().addOrder(order);
                                      
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            "Order placed successfully! 🎉",
                                          ),
                                          backgroundColor: Colors.green,
                                          duration: Duration(seconds: 2),
                                        ),
                                      );
                                      Future.delayed(Duration(seconds: 2), () {
                                        cartProvider.clearCart();
                                        Navigator.pushNamedAndRemoveUntil(
                                          context,
                                          '/home',
                                          (route) => false,
                                        );
                                      });
                                    }
                                  }
                                : null,
                            borderRadius: BorderRadius.circular(12),
                            child: Center(
                              child: Text(
                                "PLACE ORDER",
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

  String _getPaymentMethodName(String selectedPayment) {
    switch (selectedPayment) {
      case 'card':
        return 'Credit Card';
      case 'paypal':
        return 'PayPal';
      case 'cash':
        return 'Cash on Delivery';
      default:
        return 'Credit Card';
    }
  }
}
