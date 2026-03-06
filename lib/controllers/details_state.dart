class DetailsState {
  final int quantity;
  final String selectedSize;
  final Map<String, bool> extras;

  final double basePrice;
  final Map<String, double> sizePrices;
  final Map<String, double> extrasPrices;

  DetailsState({
    required this.quantity,
    required this.selectedSize,
    required this.extras,
    required this.basePrice,
    required this.sizePrices,
    required this.extrasPrices,
  });

  double get totalPrice {
    double sizeCost = sizePrices[selectedSize] ?? 0.0;

    double extrasCost = extras.entries
        .where((e) => e.value)
        .fold(0.0, (sum, e) => sum + (extrasPrices[e.key] ?? 0.0));

    return quantity * (basePrice + sizeCost + extrasCost);
  }

  DetailsState copyWith({
    int? quantity,
    String? selectedSize,
    Map<String, bool>? extras,
  }) {
    return DetailsState(
      quantity: quantity ?? this.quantity,
      selectedSize: selectedSize ?? this.selectedSize,
      extras: extras ?? this.extras,
      basePrice: basePrice,
      sizePrices: sizePrices,
      extrasPrices: extrasPrices,
    );
  }
}