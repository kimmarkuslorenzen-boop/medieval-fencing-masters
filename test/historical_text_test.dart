import 'package:flutter_test/flutter_test.dart';
import 'package:hema_app/data/search/historical_text.dart';

void main() {
  const text = HistoricalText();

  test('expandToken covers hau/hauw and umlauts', () {
    final variants = text.expandToken('zornhau');
    expect(variants, contains('zornhau'));
    expect(variants, contains('zornhauw'));
    final hut = text.expandToken('Oberhut');
    expect(hut, contains('oberhut'));
    expect(hut, contains('oberhvt'));
    final kreutz = text.expandToken('Kreutzhut');
    expect(kreutz, contains('kreutzhut'));
    expect(kreutz, contains('kreuzhut'));
    expect(kreutz, contains('creutzhut'));
  });

  test('ftsQuery is prefix and ORs variants', () {
    final q = text.ftsQuery('zornhau');
    expect(q, contains('zornhau*'));
    expect(q, contains('zornhauw*'));
    expect(q, contains('OR'));
  });

  test('snippet highlights a mid-text match', () {
    const hay =
        'Item merck den Zornhauw, der ist ein oberer Hauw vom Tag.';
    final snip = text.snippet(hay, 'zornhau');
    expect(snip.text.toLowerCase(), contains('zornhauw'));
    expect(snip.hasHighlight, isTrue);
  });

  test('canonicalize folds ä to ae', () {
    expect(text.canonicalize('Oberhäue'), 'oberhaeue');
  });
}
