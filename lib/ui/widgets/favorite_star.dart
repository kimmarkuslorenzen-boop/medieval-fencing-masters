import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hema_app/l10n/generated/app_localizations.dart';
import 'package:hema_app/providers/providers.dart';
import 'package:hema_app/theme/app_theme.dart';

/// Star toggle for a master or technique (stored locally).
class FavoriteStar extends ConsumerWidget {
  const FavoriteStar({
    super.key,
    required this.targetType,
    required this.targetId,
  });

  final String targetType;
  final String targetId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final ids =
        ref.watch(favoriteIdsProvider(targetType)).asData?.value ??
        const <String>{};
    final on = ids.contains(targetId);
    return IconButton(
      key: Key('favorite-$targetType-$targetId'),
      tooltip: on ? l10n.favoriteRemove : l10n.favoriteAdd,
      isSelected: on,
      icon: Icon(
        Icons.star_border,
        color: Theme.of(context).colorScheme.onSurfaceVariant,
      ),
      selectedIcon: const Icon(Icons.star, color: AppTheme.rust),
      onPressed: () => ref
          .read(favoritesRepositoryProvider)
          .setFavorite(targetType, targetId, !on),
    );
  }
}
