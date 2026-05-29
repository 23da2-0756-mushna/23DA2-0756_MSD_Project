import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../core/models/saved_card_model.dart';
import '../../core/providers/session_provider.dart';
import '../../core/theme/app_colors.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final session = context.watch<SessionProvider>();
    final user = session.user;

    return Scaffold(
      backgroundColor: AppColors.surfaceLight,
      appBar: AppBar(
        title: const Text(
          'My Account',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: AppColors.navyDark,
          ),
        ),
        backgroundColor: Colors.white,
        foregroundColor: AppColors.navyDark,
        elevation: 0,
      ),
      body: user == null
          ? const Center(child: Text('Please log in to view your account.'))
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _AccountHeader(name: user.name, email: user.email),
                  const SizedBox(height: 20),
                  _SectionCard(
                    title: 'Personal Information',
                    icon: Icons.person_outline_rounded,
                    children: [
                      _InfoRow(label: 'Full Name', value: user.name),
                      _InfoRow(label: 'Email', value: user.email),
                      _InfoRow(label: 'Account ID', value: user.id),
                    ],
                  ),
                  const SizedBox(height: 16),
                  _SectionCard(
                    title: 'Saved Card',
                    icon: Icons.credit_card_rounded,
                    trailing: TextButton(
                      onPressed: () => _openCardEditor(context, session.savedCard),
                      child: Text(
                        session.savedCard == null ? 'Add Card' : 'Edit',
                        style: const TextStyle(
                          color: AppColors.goldAccent,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    children: [
                      if (session.savedCard == null)
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          child: Text(
                            'No card saved yet. Add one for faster checkout.',
                            style: TextStyle(
                              color: Colors.grey[600],
                              fontSize: 14,
                            ),
                          ),
                        )
                      else
                        _SavedCardTile(card: session.savedCard!),
                    ],
                  ),
                  const SizedBox(height: 28),
                  SizedBox(
                    height: 52,
                    child: OutlinedButton.icon(
                      onPressed: () => _logout(context),
                      icon: const Icon(Icons.logout_rounded, color: Colors.red),
                      label: const Text(
                        'Logout',
                        style: TextStyle(
                          color: Colors.red,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Colors.red),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  void _logout(BuildContext context) {
    context.read<SessionProvider>().clearSession();
    Navigator.pushNamedAndRemoveUntil(context, '/', (route) => false);
  }

  Future<void> _openCardEditor(BuildContext context, SavedCard? existing) async {
    final result = await showModalBottomSheet<SavedCard>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => _CardEditorSheet(initialCard: existing),
    );

    if (result != null && context.mounted) {
      context.read<SessionProvider>().updateSavedCard(result);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Card details updated'),
          backgroundColor: AppColors.goldAccent,
        ),
      );
    }
  }
}

class _AccountHeader extends StatelessWidget {
  const _AccountHeader({required this.name, required this.email});

  final String name;
  final String email;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: AppColors.navyHeroGradient,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white.withOpacity(0.4), width: 2),
            ),
            child: const CircleAvatar(
              radius: 32,
              backgroundColor: AppColors.goldAccent,
              child: Icon(Icons.person_rounded, size: 36, color: Colors.white),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  email,
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.8),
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

class _SectionCard extends StatelessWidget {
  const _SectionCard({
    required this.title,
    required this.icon,
    required this.children,
    this.trailing,
  });

  final String title;
  final IconData icon;
  final List<Widget> children;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey[200]!),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: AppColors.goldAccent, size: 22),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppColors.navyDark,
                  ),
                ),
              ),
              if (trailing != null) trailing!,
            ],
          ),
          const SizedBox(height: 12),
          ...children,
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              label,
              style: TextStyle(
                fontSize: 13,
                color: Colors.grey[600],
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppColors.purpleText,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SavedCardTile extends StatelessWidget {
  const _SavedCardTile({required this.card});

  final SavedCard card;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        gradient: const LinearGradient(
          colors: AppColors.goldCtaGradient,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                card.brand,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              const Icon(Icons.contactless_rounded, color: Colors.white70),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            card.maskedNumber,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              letterSpacing: 2,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'CARD HOLDER',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.7),
                      fontSize: 10,
                    ),
                  ),
                  Text(
                    card.cardholderName,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    'EXPIRES',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.7),
                      fontSize: 10,
                    ),
                  ),
                  Text(
                    card.expiry,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CardEditorSheet extends StatefulWidget {
  const _CardEditorSheet({this.initialCard});

  final SavedCard? initialCard;

  @override
  State<_CardEditorSheet> createState() => _CardEditorSheetState();
}

class _CardEditorSheetState extends State<_CardEditorSheet> {
  late final TextEditingController _nameController;
  late final TextEditingController _numberController;
  late final TextEditingController _expiryController;
  late String _brand;

  @override
  void initState() {
    super.initState();
    final card = widget.initialCard;
    _nameController = TextEditingController(text: card?.cardholderName ?? '');
    _numberController = TextEditingController(
      text: card == null ? '' : '************${card.lastFourDigits}',
    );
    _expiryController = TextEditingController(text: card?.expiry ?? '');
    _brand = card?.brand ?? 'Visa';
  }

  @override
  void dispose() {
    _nameController.dispose();
    _numberController.dispose();
    _expiryController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 20,
        bottom: MediaQuery.of(context).viewInsets.bottom + 20,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'Card Details',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.navyDark,
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _nameController,
            decoration: const InputDecoration(labelText: 'Cardholder Name'),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _numberController,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            maxLength: 16,
            decoration: const InputDecoration(
              labelText: 'Card Number',
              counterText: '',
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _expiryController,
            decoration: const InputDecoration(labelText: 'Expiry (MM/YY)'),
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            value: _brand,
            decoration: const InputDecoration(labelText: 'Card Brand'),
            items: const [
              DropdownMenuItem(value: 'Visa', child: Text('Visa')),
              DropdownMenuItem(value: 'Mastercard', child: Text('Mastercard')),
              DropdownMenuItem(value: 'Amex', child: Text('Amex')),
            ],
            onChanged: (value) {
              if (value != null) {
                setState(() => _brand = value);
              }
            },
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: _saveCard,
            child: const Text('Save Card'),
          ),
        ],
      ),
    );
  }

  void _saveCard() {
    final name = _nameController.text.trim();
    final digits = _numberController.text.replaceAll(RegExp(r'\D'), '');
    final expiry = _expiryController.text.trim();

    if (name.isEmpty || digits.length < 4 || expiry.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please fill in all card fields correctly.'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    final lastFour = digits.length >= 4 ? digits.substring(digits.length - 4) : digits;

    Navigator.pop(
      context,
      SavedCard(
        cardholderName: name,
        lastFourDigits: lastFour,
        expiry: expiry,
        brand: _brand,
      ),
    );
  }
}
