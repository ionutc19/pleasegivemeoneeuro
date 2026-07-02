class PurchaseResult {
  final String productId;
  final bool success;
  final String? error;
  final String? purchaseToken;

  const PurchaseResult({
    required this.productId,
    required this.success,
    this.error,
    this.purchaseToken,
  });
}
