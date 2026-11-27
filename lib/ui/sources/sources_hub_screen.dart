import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hema_app/ui/sources/techniques_list_screen.dart';

/// Sources tab root. The works list lives on the master detail pages;
/// this hub shows only the searchable techniques list ("Technics").
class SourcesHubScreen extends ConsumerWidget {
  const SourcesHubScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return const TechniquesListScreen(isRootTab: true);
  }
}
