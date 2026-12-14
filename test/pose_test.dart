import 'dart:convert';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hema_app/data/local/database.dart' hide Image;
import 'package:hema_app/data/local/local_notes_repository.dart';
import 'package:hema_app/data/training/training_repository.dart';
import 'package:hema_app/l10n/generated/app_localizations.dart';
import 'package:hema_app/providers/providers.dart';
import 'package:hema_app/ui/pose/pose_editor_screen.dart';
import 'package:hema_app/ui/pose/pose_host.dart';
import 'package:hema_app/ui/pose/pose_png.dart';

Future<Uint8List> _realPng() async {
  final rec = ui.PictureRecorder();
  ui.Canvas(rec).drawRect(
    const Rect.fromLTWH(0, 0, 4, 4),
    Paint()..color = const Color(0xFF336699),
  );
  final img = await rec.endRecording().toImage(4, 4);
  final data = await img.toByteData(format: ui.ImageByteFormat.png);
  return data!.buffer.asUint8List();
}

class _FakeHost implements PoseHostController {
  _FakeHost(this.reply);
  final void Function() reply;
  final loaded = <String>[];
  int saves = 0;

  @override
  Future<void> requestSave() async {
    saves++;
    reply();
  }

  @override
  Future<void> loadPose(String json) async => loaded.add(json);
}

void main() {
  testWidgets('pose JSON rides inside a valid PNG', (tester) async {
    await tester.runAsync(() async {
      final png = await _realPng();
      expect(readPoseJson(png), isNull);
      final withPose = embedPoseJson(png, '{"v":1,"headYaw":0.5}');
      expect(readPoseJson(withPose), '{"v":1,"headYaw":0.5}');
      // Saving again replaces the chunk instead of stacking a second one.
      final again = embedPoseJson(withPose, '{"v":1,"headYaw":0.1}');
      expect(readPoseJson(again), '{"v":1,"headYaw":0.1}');
      expect(again.length, withPose.length);
      // Still a decodable picture (CRC and chunk layout correct).
      final codec = await ui.instantiateImageCodec(again);
      final frame = await codec.getNextFrame();
      expect(frame.image.width, 4);
      // Data URL from canvas.toDataURL.
      final url = 'data:image/png;base64,${base64Encode(png)}';
      expect(decodePngDataUrl(url), png);
      expect(decodePngDataUrl('data:image/jpeg;base64,AAAA'), isNull);
      // Not a PNG: untouched.
      final jpg = Uint8List.fromList([0xFF, 0xD8, 1, 2]);
      expect(embedPoseJson(jpg, '{}'), jpg);
    });
  });

  testWidgets('editor: save is enabled once the page is ready and returns '
      'the PNG with the pose', (tester) async {
    late Uint8List png;
    await tester.runAsync(() async => png = await _realPng());
    late void Function(PoseMessage) send;
    _FakeHost? hostOrNull;
    PoseResult? result;
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('de'),
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              onPressed: () async {
                result = await Navigator.of(context).push<PoseResult>(
                  MaterialPageRoute(
                    builder: (_) => PoseEditorScreen(
                      initialPose: '{"v":1}',
                      viewBuilder: ({required onCreated, required onMessage}) {
                        send = onMessage;
                        final host = hostOrNull ??= _FakeHost(
                          () => onMessage({
                            'type': 'saved',
                            'png': 'data:image/png;base64,${base64Encode(png)}',
                            'pose': {'v': 1, 'swordHand': 'left'},
                          }),
                        );
                        onCreated(host);
                        return const ColoredBox(color: Colors.white);
                      },
                    ),
                  ),
                );
              },
              child: const Text('open'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    FilledButton save() =>
        tester.widget<FilledButton>(find.byKey(const Key('pose-save')));
    expect(find.text('Speichern'), findsOneWidget);
    expect(save().onPressed, isNull, reason: 'page not loaded yet');
    send({'type': 'ready'});
    await tester.pump();
    final host = hostOrNull!;
    expect(host.loaded, ['{"v":1}'], reason: 'last pose is loaded again');
    expect(save().onPressed, isNotNull);
    await tester.tap(find.byKey(const Key('pose-save')));
    await tester.pumpAndSettle();
    expect(host.saves, 1);
    expect(find.byKey(const Key('pose-editor')), findsNothing);
    expect(result, isNotNull);
    expect(jsonDecode(readPoseJson(result!.png)!), {
      'v': 1,
      'swordHand': 'left',
    });
  });

  test('saved poses are private pictures under the technique or block, '
      'never catalog images', () async {
    final db = HemaDatabase.forExecutor(NativeDatabase.memory());
    addTearDown(db.close);
    final container = ProviderContainer(
      overrides: [
        hemaDatabaseProvider.overrideWith((ref) => db),
        contentSyncServiceProvider.overrideWith((ref) => null),
        currentUserProvider.overrideWith((ref) => null),
        trainingSyncServiceProvider.overrideWith((ref) => null),
      ],
    );
    addTearDown(container.dispose);
    final png = embedPoseJson(
      Uint8List.fromList([137, 80, 78, 71, 13, 10, 26, 10, ..._ihdr()]),
      '{"v":1,"headYaw":0.3}',
    );
    await savePoseImage(container, const TechniquePoseTarget('zorn'), png);
    final note = await LocalNotesRepository(db)
        .get(NoteTargets.technique, 'zorn');
    expect(note.images.single.mimeType, 'image/png');
    expect(await db.select(db.sourceImages).get(), isEmpty);
    expect(readPoseJson(note.images.single.bytes), '{"v":1,"headYaw":0.3}');

    final repo = TrainingRepository(db);
    final f = await repo.createFolder('Montag');
    final b = await repo.addFreeBlock(f.id, note: 'Hut');
    await savePoseImage(container, BlockPoseTarget(b), png);
    // A second NEW pose is a second picture; the first stays.
    await savePoseImage(container, BlockPoseTarget(b), png);
    final block = (await repo.getBlock(b))!;
    expect(block.images, hasLength(2));
    expect(block.images.first.mimeType, 'image/png');
    expect(readPoseJson(block.images.first.bytes), '{"v":1,"headYaw":0.3}');
    // Editing the first one replaces only that picture.
    final edited = embedPoseJson(png, '{"v":1,"headYaw":0.9}');
    await replacePoseImage(
      container,
      BlockPoseTarget(b),
      block.images.first.id,
      edited,
    );
    final after = (await repo.getBlock(b))!;
    expect(after.images, hasLength(2));
    expect(readPoseJson(after.images.first.bytes), '{"v":1,"headYaw":0.9}');
    expect(after.images.last.bytes, block.images.last.bytes);
  });
}

/// Minimal IHDR chunk (1x1, 8-bit RGBA) - enough for the chunk walker.
List<int> _ihdr() => [
  0, 0, 0, 13, ...ascii.encode('IHDR'), //
  0, 0, 0, 1, 0, 0, 0, 1, 8, 6, 0, 0, 0, //
  0x1F, 0x15, 0xC4, 0x89,
];
