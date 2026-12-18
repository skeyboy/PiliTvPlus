import 'package:flutter_test/flutter_test.dart';
import 'package:pili_tv_data/pili_tv_data.dart';
import 'package:pili_tv_data/src/api/pili_api.dart';

class _DanmakuApi implements PiliApi {
  _DanmakuApi(this.xml);

  final String xml;
  int calls = 0;

  @override
  Future<String> danmaku(int cid) async {
    calls++;
    return xml;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  const String sample = '''
<i>
  <d p="12.5,1,25,16777215,1700000000,0,abc,1">hello &amp; welcome</d>
  <d p="1.25,5,25,16711680,1700000000,0,def,2">&lt;top&gt;</d>
  <d p="bad,1,25,16777215,0,0,ghi,3">skipped</d>
  <d p="3,1,25,16777215,0,0,jkl,4"></d>
</i>''';

  test('parses XML entries into time-sorted, unescaped messages', () {
    final List<DanmakuItem> items = parseDanmakuXml(sample);

    expect(items, hasLength(2));
    expect(items.first.time, const Duration(milliseconds: 1250));
    expect(items.first.text, '<top>');
    expect(items.first.color, 0xFFFF0000);
    expect(items.first.mode, 5);
    expect(items.last.time, const Duration(milliseconds: 12500));
    expect(items.last.text, 'hello & welcome');
    expect(items.last.color, 0xFFFFFFFF);
  });

  test('repository caches one parsed file per cid', () async {
    final _DanmakuApi api = _DanmakuApi(sample);
    final PiliRepository repo = PiliRepositoryImpl(api);

    final List<DanmakuItem> first = await repo.loadDanmaku(cid: 42);
    final List<DanmakuItem> second = await repo.loadDanmaku(cid: 42);

    expect(api.calls, 1);
    expect(second, same(first));
    expect(await repo.loadDanmaku(cid: 0), isEmpty);
    expect(api.calls, 1);
  });

  test('a failed danmaku request degrades to an empty list', () async {
    final _DanmakuApi api = _DanmakuApi('not xml');
    final PiliRepository repo = PiliRepositoryImpl(api);

    expect(await repo.loadDanmaku(cid: 7), isEmpty);
  });
}
