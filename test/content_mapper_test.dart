import 'package:flutter_test/flutter_test.dart';
import 'package:hema_app/data/sync/content_mapper.dart';

void main() {
  const mapper = ContentMapper();

  test('maps an attribution row including timestamps', () {
    final companion = mapper.attribution({
      'id': 'a1',
      'source_name': 'Wiktenauer',
      'source_url': 'https://wiktenauer.com',
      'author': 'Michael Chidester',
      'license_code': 'CC BY 4.0',
      'license_url': 'https://creativecommons.org/licenses/by/4.0/',
      'retrieved_at': '2026-11-18T13:30:25.141753+00:00',
      'attribution_text': 'Required citation.',
      'modifications': null,
      'approval_status': 'approved',
      'created_at': '2026-11-18T13:30:25Z',
      'updated_at': '2026-11-18T13:30:25Z',
      'content_version': 1775,
    });
    expect(companion.id.value, 'a1');
    expect(companion.author.value, 'Michael Chidester');
    expect(companion.licenseCode.value, 'CC BY 4.0');
    expect(companion.approvalStatus.value, 'approved');
    expect(companion.contentVersion.value, 1775);
    expect(companion.retrievedAt.value, isNotNull);
    expect(companion.retrievedAt.value!.isUtc, isTrue);
  });

  test('maps a technique translation and detects AI flags', () {
    final companion = mapper.techniqueTranslation({
      'id': 'tt1',
      'technique_id': 't1',
      'lang': 'de',
      'name': 'Zornhau',
      'description': 'Ein im Zorn geführter Hau.',
      'attribution_id': 'attr-editorial',
      'created_at': '2026-11-18T00:00:00Z',
      'updated_at': '2026-11-18T00:00:00Z',
      'content_version': 42,
      'is_ai_generated': true,
      'review_status': 'unreviewed',
      'generator': 'editorial-extract-meyer-1570-2026-11-18',
      'label': 'KI-generiert',
    });
    expect(companion.isAiGenerated.value, isTrue);
    expect(companion.reviewStatus.value, 'unreviewed');
    expect(companion.label.value, 'KI-generiert');
    expect(companion.name.value, 'Zornhau');
  });

  test('encodes name_variants arrays as JSON and parses numeric booleans', () {
    final companion = mapper.technique({
      'id': 't1',
      'weapon_id': 'w1',
      'category': 'hau',
      'slug': 'zornhauw',
      'attribution_id': 'attr-1',
      'created_at': null,
      'updated_at': null,
      'content_version': '99',
      'original_name': 'Zornhauw',
      'name_variants': ['Zornhau', 'Zorn-Hau'],
      'review_status': 'unreviewed',
    });
    expect(companion.contentVersion.value, 99);
    expect(companion.nameVariants.value, '["Zornhau","Zorn-Hau"]');
    expect(ContentMapper.parseBool(1), isTrue);
    expect(ContentMapper.parseBool('false'), isFalse);
    expect(ContentMapper.parseInt('12'), 12);
  });

  test('maps a digital exemplar as an external link only', () {
    final companion = mapper.digitalExemplar({
      'id': 'e1',
      'manuscript_id': 'm1',
      'archive_id': 'a1',
      'shelfmark': 'Milit.111',
      'archive_original_url':
          'https://digital.ub.uni-leipzig.de/object/viewid/0000009663',
      'iiif_manifest_url':
          'https://iiif.ub.uni-leipzig.de/0000009663/manifest.json',
      'license_code': 'Public Domain Mark 1.0',
      'license_url': null,
      'is_primary': true,
      'notes': null,
      'attribution_id': 'attr-leipzig',
      'created_at': '2026-11-17T20:00:00Z',
      'updated_at': '2026-11-17T20:00:00Z',
      'content_version': 670,
    });
    expect(companion.archiveOriginalUrl.value, contains('uni-leipzig.de'));
    expect(companion.isPrimary.value, isTrue);
    expect(companion.shelfmark.value, 'Milit.111');
  });

  test('maps a chapter and a passage translation with AI flags', () {
    final chapter = mapper.chapter({
      'id': 'c1',
      'manuscript_id': 'm1',
      'parent_id': null,
      'sort_order': 3,
      'slug': 'oberhau',
      'title_source': 'Oberhau',
      'origin': 'source',
      'attribution_id': 'attr-1',
      'created_at': '2026-11-19T00:00:00Z',
      'updated_at': '2026-11-19T00:00:00Z',
      'content_version': 12,
    });
    expect(chapter.slug.value, 'oberhau');
    expect(chapter.origin.value, 'source');
    expect(chapter.sortOrder.value, 3);

    final tr = mapper.passageTranslation({
      'id': 'pt1',
      'passage_id': 'p1',
      'lang': 'de',
      'text': 'Ein moderner Satz.',
      'translator': 'editorial',
      'attribution_id': 'attr-ai',
      'created_at': '2026-11-19T00:00:00Z',
      'updated_at': '2026-11-19T00:00:00Z',
      'content_version': 5,
      'is_ai_generated': true,
      'review_status': 'unreviewed',
      'generator': 'editorial-extract-passages-2026-11-19',
    });
    expect(tr.translatedText.value, 'Ein moderner Satz.');
    expect(tr.isAiGenerated.value, isTrue);
    expect(tr.reviewStatus.value, 'unreviewed');
    expect(tr.generator.value, 'editorial-extract-passages-2026-11-19');
  });

  test('maps an archive image and a passage_image link', () {
    final image = mapper.image({
      'id': 'img1',
      'archive_id': 'arch1',
      'manuscript_id': 'm1',
      'shelfmark': 'Res/4 Gymn. 26 t',
      'folio': '1.6r',
      'label': 'B',
      'iiif_source_url': 'https://api.digitale-sammlungen.de/iiif/image/v2/bsb00024580_00031/full/1200,/0/default.jpg',
      'viewer_url':
          'https://www.digitale-sammlungen.de/view/bsb00024580?page=31',
      'license_code': 'Public Domain Mark 1.0',
      'license_url': 'https://creativecommons.org/publicdomain/mark/1.0/',
      'attribution_id': 'attr-bsb',
      'storage_path': 'meyer1570-bsb/bsb00024580_00031.jpg',
      'public_url': 'https://example.supabase.co/storage/v1/object/public/archive-scans/meyer1570-bsb/bsb00024580_00031.jpg',
      'mime_type': 'image/jpeg',
      'width': '1200',
      'height': 1600,
      'bytes': 235427,
      'notes': null,
      'created_at': '2026-11-23T00:00:00Z',
      'updated_at': '2026-11-23T00:00:00Z',
      'content_version': 8,
    });
    expect(image.shelfmark.value, 'Res/4 Gymn. 26 t');
    expect(image.width.value, 1200);
    expect(image.height.value, 1600);
    expect(image.bytes.value, 235427);
    expect(image.storagePath.value, contains('bsb00024580_00031.jpg'));
    expect(image.publicUrl.value, contains('archive-scans'));

    final link = mapper.passageImage({
      'id': 'pi1',
      'passage_id': 'p1',
      'image_id': 'img1',
      'figure_label': 'B',
      'sort_order': 1,
      'assignment_confidence': 'certain',
      'notes': null,
      'review_status': 'unreviewed',
      'created_at': '2026-11-23T00:00:00Z',
      'updated_at': '2026-11-23T00:00:00Z',
      'content_version': 8,
    });
    expect(link.reviewStatus.value, 'unreviewed');
    expect(link.figureLabel.value, 'B');
    expect(link.sortOrder.value, 1);
    expect(link.assignmentConfidence.value, 'certain');
  });
}
