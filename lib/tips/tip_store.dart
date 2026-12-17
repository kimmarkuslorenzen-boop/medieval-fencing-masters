import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:in_app_purchase/in_app_purchase.dart';

/// Product ids of the voluntary tips. They must exist with exactly these ids
/// as consumable in-app products in Google Play Console and App Store
/// Connect (docs/TRINKGELD_EINRICHTUNG.md). The prices are set in the stores;
/// the app only shows what the store returns.
const kTipProductIds = <String>['tip_small', 'tip_medium', 'tip_large'];

/// Tips use the Google Play Billing (Android) and StoreKit (iOS) purchase
/// flow. Other platforms (web, desktop) have no store, so the menu entry is
/// hidden there.
bool get tipsSupportedOnThisPlatform =>
    !kIsWeb &&
    (defaultTargetPlatform == TargetPlatform.android ||
        defaultTargetPlatform == TargetPlatform.iOS);

/// One tip option as offered by the store.
class TipProduct {
  const TipProduct({required this.id, required this.title, required this.price});

  final String id;

  /// Title from the store (used only if the app has no own text for [id]).
  final String title;

  /// Price already formatted by the store, including currency.
  final String price;
}

enum TipResult { thanks, canceled, failed }

/// Store access for tips. The app code and the tests only talk to this
/// interface; [IapTipStore] is the real implementation.
abstract class TipStore {
  /// Returns the tip options. An empty list means: store not available or
  /// products not set up (yet).
  Future<List<TipProduct>> loadProducts();

  /// Starts the purchase and completes when the store reports a result.
  Future<TipResult> buy(TipProduct product);

  void dispose();
}

/// Replaced in tests.
@visibleForTesting
TipStore Function()? debugTipStoreFactory;

TipStore createTipStore() => debugTipStoreFactory?.call() ?? IapTipStore();

/// Real store access via the `in_app_purchase` package.
class IapTipStore implements TipStore {
  IapTipStore([InAppPurchase? iap]) : _iap = iap ?? InAppPurchase.instance;

  final InAppPurchase _iap;
  final Map<String, ProductDetails> _details = {};
  StreamSubscription<List<PurchaseDetails>>? _subscription;
  Completer<TipResult>? _pending;

  @override
  Future<List<TipProduct>> loadProducts() async {
    try {
      if (!await _iap.isAvailable()) return const [];
      final response = await _iap.queryProductDetails(kTipProductIds.toSet());
      if (response.error != null) return const [];
      _details
        ..clear()
        ..addEntries(response.productDetails.map((d) => MapEntry(d.id, d)));
      final products = <TipProduct>[];
      for (final id in kTipProductIds) {
        final d = _details[id];
        if (d != null) {
          products.add(TipProduct(id: d.id, title: d.title, price: d.price));
        }
      }
      return products;
    } catch (_) {
      return const [];
    }
  }

  @override
  Future<TipResult> buy(TipProduct product) async {
    final details = _details[product.id];
    if (details == null) return TipResult.failed;
    _subscription ??= _iap.purchaseStream.listen(
      _onPurchases,
      onError: (Object _) => _finish(TipResult.failed),
    );
    final pending = Completer<TipResult>();
    _pending = pending;
    try {
      // Consumable: the tip can be given again and again. On Android the
      // purchase is consumed automatically after it is confirmed.
      final started = await _iap.buyConsumable(
        purchaseParam: PurchaseParam(productDetails: details),
      );
      if (!started) _finish(TipResult.failed);
    } catch (_) {
      _finish(TipResult.failed);
    }
    return pending.future;
  }

  Future<void> _onPurchases(List<PurchaseDetails> purchases) async {
    for (final purchase in purchases) {
      switch (purchase.status) {
        case PurchaseStatus.pending:
          break;
        case PurchaseStatus.purchased:
        case PurchaseStatus.restored:
          await _complete(purchase);
          _finish(TipResult.thanks);
        case PurchaseStatus.error:
          await _complete(purchase);
          _finish(TipResult.failed);
        case PurchaseStatus.canceled:
          await _complete(purchase);
          _finish(TipResult.canceled);
      }
    }
  }

  /// A purchase must be completed, otherwise the store refunds or repeats it.
  Future<void> _complete(PurchaseDetails purchase) async {
    if (!purchase.pendingCompletePurchase) return;
    try {
      await _iap.completePurchase(purchase);
    } catch (_) {
      // Nothing more to do here; the store offers it again on the next start.
    }
  }

  void _finish(TipResult result) {
    final pending = _pending;
    if (pending != null && !pending.isCompleted) pending.complete(result);
  }

  @override
  void dispose() {
    _finish(TipResult.canceled);
    _subscription?.cancel();
    _subscription = null;
  }
}
