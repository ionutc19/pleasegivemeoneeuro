import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../config/product_ids.dart';
import '../models/purchase_result.dart';

enum BillingState { idle, loading, purchasing, restoring, unavailable }

class BillingService extends ChangeNotifier {
  static final BillingService _instance = BillingService._();
  factory BillingService() => _instance;
  BillingService._();

  static const String _ownsWallOfFameKey = 'owns_wall_of_fame';

  final InAppPurchase _iap = InAppPurchase.instance;
  StreamSubscription<List<PurchaseDetails>>? _subscription;
  final StreamController<PurchaseResult> _purchaseController =
      StreamController<PurchaseResult>.broadcast();

  /// Emits a [PurchaseResult] every time a purchase finishes (success or not).
  Stream<PurchaseResult> get purchaseUpdates => _purchaseController.stream;

  BillingState _state = BillingState.idle;
  BillingState get state => _state;

  bool _available = false;
  bool get available => _available;

  bool _ownsWallOfFame = false;
  bool get ownsWallOfFame => _ownsWallOfFame;

  final Map<String, ProductDetails> _products = {};
  Map<String, ProductDetails> get products => Map.unmodifiable(_products);

  String? _error;
  String? get error => _error;

  Future<void> initialize() async {
    final prefs = await SharedPreferences.getInstance();
    _ownsWallOfFame = prefs.getBool(_ownsWallOfFameKey) ?? false;

    _available = await _iap.isAvailable();
    if (!_available) {
      _state = BillingState.unavailable;
      notifyListeners();
      return;
    }

    _subscription = _iap.purchaseStream.listen(
      _onPurchaseUpdate,
      onError: (error) {
        debugPrint('BillingService: purchase stream error: $error');
      },
    );

    await loadProducts();
  }

  Future<void> loadProducts() async {
    if (!_available) return;

    _state = BillingState.loading;
    _error = null;
    notifyListeners();

    final response = await _iap.queryProductDetails(ProductIds.all);
    _products.clear();
    for (final product in response.productDetails) {
      _products[product.id] = product;
    }

    _state = BillingState.idle;
    notifyListeners();
  }

  Future<void> purchase(String productId) async {
    final product = _products[productId];
    if (product == null) {
      _error = 'Product not found';
      notifyListeners();
      _purchaseController.add(PurchaseResult(
        productId: productId,
        success: false,
        error: _error,
      ));
      return;
    }

    _state = BillingState.purchasing;
    _error = null;
    notifyListeners();

    final param = PurchaseParam(productDetails: product);
    try {
      if (ProductIds.consumable.contains(productId)) {
        await _iap.buyConsumable(purchaseParam: param);
      } else {
        await _iap.buyNonConsumable(purchaseParam: param);
      }
    } catch (e) {
      _state = BillingState.idle;
      _error = e.toString();
      notifyListeners();
    }
  }

  Future<void> restorePurchases() async {
    if (!_available) return;

    _state = BillingState.restoring;
    _error = null;
    notifyListeners();

    try {
      await _iap.restorePurchases();
    } catch (e) {
      _state = BillingState.idle;
      _error = e.toString();
      notifyListeners();
    }
  }

  Future<void> _onPurchaseUpdate(List<PurchaseDetails> purchases) async {
    for (final purchase in purchases) {
      // Acknowledge first, before any other async work, so Play never
      // auto-refunds an unacknowledged purchase.
      if (purchase.pendingCompletePurchase) {
        await _iap.completePurchase(purchase);
      }

      switch (purchase.status) {
        case PurchaseStatus.purchased:
        case PurchaseStatus.restored:
          if (purchase.productID == ProductIds.wallOfFameLifetime) {
            _ownsWallOfFame = true;
            final prefs = await SharedPreferences.getInstance();
            await prefs.setBool(_ownsWallOfFameKey, true);
          }
          _state = BillingState.idle;
          _error = null;
          notifyListeners();
          _purchaseController.add(PurchaseResult(
            productId: purchase.productID,
            success: true,
            purchaseToken: purchase.verificationData.serverVerificationData,
          ));
          break;
        case PurchaseStatus.error:
          _state = BillingState.idle;
          _error = purchase.error?.message ?? 'Purchase failed';
          notifyListeners();
          _purchaseController.add(PurchaseResult(
            productId: purchase.productID,
            success: false,
            error: _error,
          ));
          break;
        case PurchaseStatus.canceled:
          _state = BillingState.idle;
          _error = null;
          notifyListeners();
          break;
        case PurchaseStatus.pending:
          break;
      }
    }
  }

  String? priceFor(String productId) => _products[productId]?.price;

  @override
  void dispose() {
    _subscription?.cancel();
    _purchaseController.close();
    super.dispose();
  }
}
