class WallOfFameEntry {
  final String username;
  final DateTime claimedAt;
  final String productId;
  final String? purchaseToken;
  final String platform;

  const WallOfFameEntry({
    required this.username,
    required this.claimedAt,
    required this.productId,
    this.purchaseToken,
    this.platform = 'android',
  });

  Map<String, dynamic> toJson() => {
        'username': username,
        'claimedAt': claimedAt.toIso8601String(),
        'productId': productId,
        'purchaseToken': purchaseToken,
        'platform': platform,
      };

  factory WallOfFameEntry.fromJson(Map<String, dynamic> json) {
    return WallOfFameEntry(
      username: json['username'] as String,
      claimedAt: DateTime.parse(json['claimedAt'] as String),
      productId: json['productId'] as String? ?? '',
      purchaseToken: json['purchaseToken'] as String?,
      platform: json['platform'] as String? ?? 'android',
    );
  }
}
