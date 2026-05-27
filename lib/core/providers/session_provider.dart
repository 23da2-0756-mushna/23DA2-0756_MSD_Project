import 'package:flutter/material.dart';

import '../models/saved_card_model.dart';

class SessionUser {
  final String id;
  final String name;
  final String email;

  const SessionUser({
    required this.id,
    required this.name,
    required this.email,
  });
}

class SessionProvider extends ChangeNotifier {
  SessionUser? _user;
  String? _token;
  SavedCard? _savedCard;

  SessionUser? get user => _user;
  String? get token => _token;
  SavedCard? get savedCard => _savedCard;
  bool get isAuthenticated => _user != null && _token != null;

  void setSession({
    required SessionUser user,
    required String token,
    SavedCard? savedCard,
  }) {
    _user = user;
    _token = token;
    _savedCard = savedCard ??
        SavedCard(
          cardholderName: user.name,
          lastFourDigits: '4242',
          expiry: '12/28',
          brand: 'Visa',
        );
    notifyListeners();
  }

  void updateSavedCard(SavedCard card) {
    _savedCard = card;
    notifyListeners();
  }

  void clearSavedCard() {
    _savedCard = null;
    notifyListeners();
  }

  void clearSession() {
    _user = null;
    _token = null;
    _savedCard = null;
    notifyListeners();
  }
}
