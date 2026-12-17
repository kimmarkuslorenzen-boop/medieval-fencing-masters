import 'package:flutter/material.dart';
import 'package:hema_app/l10n/generated/app_localizations.dart';
import 'package:hema_app/tips/tip_store.dart';

/// Bottom sheet "Entwickler unterstützen": voluntary tip via the store
/// (Google Play Billing / StoreKit). Unlocks nothing.
Future<void> showTipSheet(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (_) => const TipSheet(),
  );
}

enum _Phase { loading, unavailable, options, buying, done }

class TipSheet extends StatefulWidget {
  const TipSheet({super.key});

  @override
  State<TipSheet> createState() => _TipSheetState();
}

class _TipSheetState extends State<TipSheet> {
  late final TipStore _store = createTipStore();
  _Phase _phase = _Phase.loading;
  List<TipProduct> _products = const [];
  TipResult? _result;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _store.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    final products = await _store.loadProducts();
    if (!mounted) return;
    setState(() {
      _products = products;
      _phase = products.isEmpty ? _Phase.unavailable : _Phase.options;
    });
  }

  Future<void> _buy(TipProduct product) async {
    setState(() => _phase = _Phase.buying);
    final result = await _store.buy(product);
    if (!mounted) return;
    setState(() {
      _result = result;
      // After a thank-you the sheet is done; after a failure or cancel the
      // options stay available.
      _phase = result == TipResult.thanks ? _Phase.done : _Phase.options;
    });
  }

  String _title(AppLocalizations l10n, TipProduct p) => switch (p.id) {
    'tip_small' => l10n.tipSmall,
    'tip_medium' => l10n.tipMedium,
    'tip_large' => l10n.tipLarge,
    _ => p.title,
  };

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return SafeArea(
      child: Padding(
        key: const Key('tip-sheet'),
        padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                const Icon(Icons.favorite_outline),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    l10n.tipSheetTitle,
                    style: theme.textTheme.titleLarge,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(l10n.tipSheetBody),
            const SizedBox(height: 16),
            ..._content(l10n, theme),
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                key: const Key('tip-close'),
                onPressed: () => Navigator.of(context).pop(),
                child: Text(l10n.closeAction),
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _content(AppLocalizations l10n, ThemeData theme) {
    switch (_phase) {
      case _Phase.loading:
        return [
          Row(
            key: const Key('tip-loading'),
            children: [
              const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
              const SizedBox(width: 12),
              Text(l10n.tipLoading),
            ],
          ),
        ];
      case _Phase.unavailable:
        return [Text(l10n.tipUnavailable, key: const Key('tip-unavailable'))];
      case _Phase.buying:
        return const [
          Center(
            key: Key('tip-buying'),
            child: CircularProgressIndicator(),
          ),
        ];
      case _Phase.done:
        return [
          Text(
            l10n.tipThanks,
            key: const Key('tip-thanks'),
            style: theme.textTheme.titleMedium,
          ),
        ];
      case _Phase.options:
        return [
          if (_result == TipResult.failed)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Text(
                l10n.tipFailed,
                key: const Key('tip-failed'),
                style: TextStyle(color: theme.colorScheme.error),
              ),
            ),
          if (_result == TipResult.canceled)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Text(l10n.tipCanceled, key: const Key('tip-canceled')),
            ),
          for (final p in _products)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: FilledButton.tonal(
                key: Key('tip-option-${p.id}'),
                onPressed: () => _buy(p),
                child: Row(
                  children: [
                    Expanded(child: Text(_title(l10n, p))),
                    Text(p.price),
                  ],
                ),
              ),
            ),
        ];
    }
  }
}
