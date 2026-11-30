import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:in_app_purchase/in_app_purchase.dart';

import '../config/app_config.dart';

class PremiumProvider extends ChangeNotifier {
  static const String premiumLifetimeProductId = 'premium_lifetime';
  static const int freeContactLimit = 10;
  static const String launchPriceFallback = '39,99 zł';

  InAppPurchase get _inAppPurchase => InAppPurchase.instance;

  StreamSubscription<List<PurchaseDetails>>? _purchaseSubscription;
  ProductDetails? _premiumProduct;
  bool _storeAvailable = false;
  bool _isPremium = false;
  bool _isLoading = false;
  bool _isPurchasePending = false;
  String? _error;

  bool get isDevUnlocked => AppConfig.isDev;
  bool get isPremium => AppConfig.isCommunity || isDevUnlocked || _isPremium;
  bool get storeAvailable => _storeAvailable;
  bool get isLoading => _isLoading;
  bool get isPurchasePending => _isPurchasePending;
  String? get error => _error;
  ProductDetails? get premiumProduct => _premiumProduct;
  String get premiumPrice => _premiumProduct?.price ?? launchPriceFallback;
  bool canAddContact(int currentContactCount) {
    return isPremium || currentContactCount < freeContactLimit;
  }

  PremiumProvider() {
    if (AppConfig.isCommunity) return;
    _purchaseSubscription = _inAppPurchase.purchaseStream.listen(
      _handlePurchaseUpdates,
      onError: (Object error) {
        _setError(error.toString());
      },
    );
    initialize();
  }

  Future<void> initialize() async {
    if (AppConfig.isCommunity) return;
    if (AppConfig.isDev) {
      _isPremium = true;
      notifyListeners();
      return;
    }

    _setLoading(true);
    try {
      _storeAvailable = await _inAppPurchase.isAvailable();
      if (!_storeAvailable) {
        _setError('Store is not available on this device.');
        return;
      }

      final response = await _inAppPurchase.queryProductDetails(
        {premiumLifetimeProductId},
      );
      if (response.error != null) {
        _setError(response.error!.message);
      }
      if (response.productDetails.isNotEmpty) {
        _premiumProduct = response.productDetails.first;
      } else {
        _setError('Premium product is not configured in Google Play.');
      }

      await restorePurchases(silent: true);
    } catch (error) {
      _setError(error.toString());
    } finally {
      _setLoading(false);
    }
  }

  Future<void> buyPremium() async {
    if (AppConfig.isCommunity) return;
    if (AppConfig.isDev) {
      _isPremium = true;
      notifyListeners();
      return;
    }
    final product = _premiumProduct;
    if (product == null) {
      _setError('Premium product is not available yet.');
      return;
    }

    _error = null;
    _isPurchasePending = true;
    notifyListeners();

    final purchaseParam = PurchaseParam(productDetails: product);
    await _inAppPurchase.buyNonConsumable(purchaseParam: purchaseParam);
  }

  Future<void> restorePurchases({bool silent = false}) async {
    if (AppConfig.isCommunity) return;
    if (AppConfig.isDev) {
      _isPremium = true;
      if (!silent) notifyListeners();
      return;
    }
    if (!silent) {
      _setLoading(true);
    }
    try {
      await _inAppPurchase.restorePurchases();
    } catch (error) {
      _setError(error.toString());
    } finally {
      if (!silent) {
        _setLoading(false);
      }
    }
  }

  Future<void> _handlePurchaseUpdates(
    List<PurchaseDetails> purchases,
  ) async {
    for (final purchase in purchases) {
      if (purchase.productID != premiumLifetimeProductId) continue;

      if (purchase.status == PurchaseStatus.pending) {
        _isPurchasePending = true;
      } else if (purchase.status == PurchaseStatus.purchased ||
          purchase.status == PurchaseStatus.restored) {
        _isPremium = true;
        _isPurchasePending = false;
        _error = null;
      } else if (purchase.status == PurchaseStatus.error) {
        _isPurchasePending = false;
        _setError(purchase.error?.message ?? 'Purchase failed.');
      } else if (purchase.status == PurchaseStatus.canceled) {
        _isPurchasePending = false;
      }

      if (purchase.pendingCompletePurchase) {
        await _inAppPurchase.completePurchase(purchase);
      }
    }
    notifyListeners();
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void _setError(String? value) {
    _error = value;
    notifyListeners();
  }

  @override
  void dispose() {
    _purchaseSubscription?.cancel();
    super.dispose();
  }
}
