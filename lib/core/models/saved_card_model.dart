class SavedCard {
  final String cardholderName;
  final String lastFourDigits;
  final String expiry;
  final String brand;

  const SavedCard({
    required this.cardholderName,
    required this.lastFourDigits,
    required this.expiry,
    required this.brand,
  });

  String get maskedNumber => '**** **** **** $lastFourDigits';

  SavedCard copyWith({
    String? cardholderName,
    String? lastFourDigits,
    String? expiry,
    String? brand,
  }) {
    return SavedCard(
      cardholderName: cardholderName ?? this.cardholderName,
      lastFourDigits: lastFourDigits ?? this.lastFourDigits,
      expiry: expiry ?? this.expiry,
      brand: brand ?? this.brand,
    );
  }
}
