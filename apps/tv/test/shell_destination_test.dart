import 'package:flutter_test/flutter_test.dart';
import 'package:pili_tv/src/shell_destination.dart';
import 'package:pili_tv_data/pili_tv_data.dart';

void main() {
  List<CategorySection> sections(List<int> rids) => <CategorySection>[
    for (final int rid in rids) CategorySection(rid: rid, name: 'rid-$rid'),
  ];

  group('destinationAt', () {
    test('index zero is home and out-of-range indexes fall back to home', () {
      final List<CategorySection> list = sections(<int>[13, 1]);

      expect(destinationAt(0, list).kind, 'home');
      // The account centre is a pushed page now, so nothing maps to 'mine'.
      expect(destinationAt(3, list).kind, 'home');
    });

    test('category identity follows the region at that index', () {
      final List<CategorySection> list = sections(<int>[13, 1]);

      expect(destinationAt(1, list), (kind: 'category', rid: 13));
      expect(destinationAt(2, list), (kind: 'category', rid: 1));
    });
  });

  group('indexFor', () {
    test('home stays pinned before the regions', () {
      final List<CategorySection> list = sections(<int>[13, 1, 23]);

      expect(indexFor((kind: 'home', rid: null), list), 0);
      // 'mine' is no longer a tab; it resolves to home so a stale destination
      // can never point the tab router at a non-existent index.
      expect(indexFor((kind: 'mine', rid: null), list), 0);
    });

    test('a surviving region is found after reordering', () {
      final List<CategorySection> list = sections(<int>[1, 13, 23]);

      expect(indexFor((kind: 'category', rid: 13), list), 2);
    });

    test('a removed region falls back to home', () {
      final List<CategorySection> list = sections(<int>[1, 23]);

      expect(indexFor((kind: 'category', rid: 13), list), 0);
      expect(indexFor((kind: 'category', rid: null), list), 0);
    });
  });

  test('sectionKeyOf reflects region order', () {
    expect(sectionKeyOf(sections(<int>[13, 1])), '13,1');
    expect(sectionKeyOf(sections(<int>[1, 13])), '1,13');
  });
}
