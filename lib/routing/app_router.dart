import 'package:hema_app/ui/bookmarks/bookmarks_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hema_app/ui/masters/master_detail_screen.dart';
import 'package:hema_app/ui/masters/masters_list_screen.dart';
import 'package:hema_app/ui/shell/app_scaffold.dart';
import 'package:hema_app/ui/sources/sources_hub_screen.dart';
import 'package:hema_app/ui/sources/technique_detail_screen.dart';
import 'package:hema_app/ui/sources/techniques_list_screen.dart';
import 'package:hema_app/ui/sources/chapter_detail_screen.dart';
import 'package:hema_app/ui/sources/work_detail_screen.dart';
import 'package:hema_app/config/features.dart';
import 'package:hema_app/ui/about/about_screen.dart';
import 'package:hema_app/ui/account/account_screen.dart';
import 'package:hema_app/ui/sources/work_passages_screen.dart';
import 'package:hema_app/ui/search/search_screen.dart';
import 'package:hema_app/ui/training/block_detail_screen.dart';
import 'package:hema_app/ui/training/folder_detail_screen.dart';
import 'package:hema_app/ui/training/session_screen.dart';
import 'package:hema_app/ui/training/training_list_screen.dart';
import 'package:hema_app/ui/own/own_chapter_editor_screen.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/masters',
    routes: [
      // Account UI is hidden in 1.0 (kShowAccount); the code stays.
      if (kShowAccount)
        GoRoute(
          path: '/account',
          name: 'account',
          builder: (context, state) => const AccountScreen(),
        ),
      GoRoute(
        path: '/about',
        name: 'about',
        builder: (context, state) => const AboutScreen(),
      ),
      GoRoute(
        path: '/own/chapters/new',
        name: 'own-chapter-new',
        builder: (context, state) => OwnChapterEditorScreen(
          initialMasterId: state.uri.queryParameters['masterId'],
          initialParentId: state.uri.queryParameters['parentId'],
        ),
      ),
      GoRoute(
        path: '/own/chapters/:id/edit',
        name: 'own-chapter-edit',
        builder: (context, state) =>
            OwnChapterEditorScreen(chapterId: state.pathParameters['id']),
      ),
      GoRoute(
        path: '/bookmarks',
        name: 'bookmarks',
        builder: (context, state) => const BookmarksScreen(),
      ),
      GoRoute(
        path: '/search',
        name: 'search',
        builder: (context, state) =>
            SearchScreen(initialQuery: state.uri.queryParameters['q']),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return AppScaffold(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/masters',
                name: 'masters',
                pageBuilder: (context, state) =>
                    const NoTransitionPage(child: MastersListScreen()),
                routes: [
                  GoRoute(
                    path: ':id',
                    name: 'master-detail',
                    builder: (context, state) => MasterDetailScreen(
                      masterId: state.pathParameters['id']!,
                      focusChapterId: state.uri.queryParameters['chapter'],
                    ),
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/sources',
                name: 'sources',
                pageBuilder: (context, state) =>
                    const NoTransitionPage(child: SourcesHubScreen()),
                routes: [
                  GoRoute(
                    path: 'works/:id',
                    name: 'work-detail',
                    builder: (context, state) => WorkDetailScreen(
                      workId: state.pathParameters['id']!,
                      focusChapterId: state.uri.queryParameters['chapter'],
                    ),
                    routes: [
                      GoRoute(
                        path: 'passages',
                        name: 'work-passages',
                        builder: (context, state) => WorkPassagesScreen(
                          workId: state.pathParameters['id']!,
                          focusPassageId: state.uri.queryParameters['passage'],
                        ),
                      ),
                      GoRoute(
                        path: 'chapters/:chapterId',
                        name: 'chapter-detail',
                        builder: (context, state) => ChapterDetailScreen(
                          workId: state.pathParameters['id']!,
                          chapterId: state.pathParameters['chapterId']!,
                          focusPassageId: state.uri.queryParameters['passage'],
                        ),
                      ),
                    ],
                  ),
                  GoRoute(
                    path: 'techniques',
                    name: 'techniques',
                    builder: (context, state) => const TechniquesListScreen(),
                    routes: [
                      GoRoute(
                        path: ':id',
                        name: 'technique-detail',
                        builder: (context, state) => TechniqueDetailScreen(
                          techniqueId: state.pathParameters['id']!,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/training',
                name: 'training',
                pageBuilder: (context, state) =>
                    const NoTransitionPage(child: TrainingListScreen()),
                routes: [
                  GoRoute(
                    path: 'folders/:id',
                    name: 'training-folder',
                    builder: (context, state) => FolderDetailScreen(
                      folderId: state.pathParameters['id']!,
                    ),
                    routes: [
                      GoRoute(
                        path: 'blocks/:blockId',
                        name: 'training-block',
                        builder: (context, state) => BlockDetailScreen(
                          folderId: state.pathParameters['id']!,
                          blockId: state.pathParameters['blockId']!,
                        ),
                        routes: blockSourceRoutes,
                      ),
                    ],
                  ),
                  GoRoute(
                    path: 'sessions/:id',
                    name: 'training-session',
                    builder: (context, state) =>
                        SessionScreen(sessionId: state.pathParameters['id']!),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    ],
  );
});

/// Catalog pages opened from a training block (see source_links.dart):
/// flat children of the block route, so "back" leads to the block.
final List<RouteBase> blockSourceRoutes = [
  GoRoute(
    path: 'technique/:techniqueId',
    builder: (context, state) => TechniqueDetailScreen(
      techniqueId: state.pathParameters['techniqueId']!,
    ),
  ),
  GoRoute(
    path: 'work/:workId',
    builder: (context, state) => WorkDetailScreen(
      workId: state.pathParameters['workId']!,
      focusChapterId: state.uri.queryParameters['chapter'],
    ),
  ),
  GoRoute(
    path: 'passages/:workId',
    builder: (context, state) => WorkPassagesScreen(
      workId: state.pathParameters['workId']!,
      focusPassageId: state.uri.queryParameters['passage'],
    ),
  ),
  GoRoute(
    path: 'chapter/:workId/:chapterId',
    builder: (context, state) => ChapterDetailScreen(
      workId: state.pathParameters['workId']!,
      chapterId: state.pathParameters['chapterId']!,
      focusPassageId: state.uri.queryParameters['passage'],
    ),
  ),
];
