// 6주차 공지 앱의 AC1~AC5 화면 증거(evidence/*.png)를 만드는 위젯 테스트.
//
//   ac1_initial.png  앱 시작 — idle, 요청 0, 안내 문구, 활성 버튼
//   ac2_loading.png  요청 직후 — loading, 스피너, 버튼 잠김, 요청 1
//   ac3_success.png  1초 뒤 — success, 공지 본문, 스피너 없음
//   ac4_failure.png  실패 스위치 ON + 요청 — failure, 안내, '다시 시도'
//   ac5_retry.png    스위치 OFF로 되돌리고 재시도 — 새 loading 뒤 success, 이전 오류 없음
//   ac5_single.png   로딩 중 연타 — 버튼 잠김, 요청 횟수 1 유지
//
// 로딩 중에는 CircularProgressIndicator가 계속 애니메이션하므로 pumpAndSettle을 쓰지 않고
// pump(고정 시간)로 프레임을 진행한다.
// 이 파일은 "위젯 테스트 렌더링 캡처"이며 에뮬레이터·실기기 화면 캡처가 아니다.
//
// 실행:
//   flutter test --update-goldens test/golden_test.dart
//   flutter test test/golden_test.dart

import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:week6_notice/main.dart';

Future<void> _loadNotoSansKr() async {
  final loader = FontLoader('NotoSansKR')
    ..addFont(rootBundle.load('assets/fonts/NotoSansKR-Regular.ttf'));
  await loader.load();
}

Future<void> _loadMaterialIcons() async {
  final data = await rootBundle.load('assets/fonts/MaterialIcons-Regular.otf');
  await ui.loadFontFromList(
    data.buffer.asUint8List(),
    fontFamily: 'MaterialIcons',
  );
}

Future<void> _pumpApp(WidgetTester tester) async {
  await _loadNotoSansKr();
  await _loadMaterialIcons();
  tester.view.physicalSize = const Size(1080, 2001);
  tester.view.devicePixelRatio = 3.0;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  await tester.pumpWidget(const NoticeApp());
  await tester.pump();
}

Future<void> _capture(WidgetTester tester, String name) async {
  // 버튼·스위치의 활성/비활성 색 전환 애니메이션(약 200ms)이 끝난 뒤 캡처한다.
  // (로딩 상태에서는 1초 타이머보다 짧으므로 상태는 그대로 loading이다.)
  await tester.pump(const Duration(milliseconds: 300));
  await expectLater(
    find.byType(MaterialApp),
    matchesGoldenFile('../evidence/$name.png'),
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('초기·AC1·AC2: idle → loading → success', (tester) async {
    await _pumpApp(tester);
    expect(find.text('상태: idle'), findsOneWidget);
    await _capture(tester, 'ac1_initial');

    await tester.tap(find.byKey(const Key('load')));
    await tester.pump();
    expect(find.text('상태: loading'), findsOneWidget);
    expect(find.text('요청 횟수: 1'), findsOneWidget);
    // 스피너 회전 애니메이션을 조금 진행시켜 호 모양이 보이게 한 뒤 캡처한다(1초 타이머 전).
    await tester.pump(const Duration(milliseconds: 500));
    await _capture(tester, 'ac2_loading');

    await tester.pump(const Duration(seconds: 1));
    expect(find.text('상태: success'), findsOneWidget);
    await _capture(tester, 'ac3_success');
  });

  testWidgets('AC3·AC4: 실패 → 스위치 OFF → 재시도 성공', (tester) async {
    await _pumpApp(tester);

    await tester.tap(find.byType(Switch));
    await tester.pump();
    await tester.tap(find.byKey(const Key('load')));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('상태: failure'), findsOneWidget);
    await _capture(tester, 'ac4_failure');

    await tester.tap(find.byType(Switch));
    await tester.pump();
    await tester.tap(find.byKey(const Key('load')));
    await tester.pump();
    expect(find.text('공지를 불러오지 못했습니다.'), findsNothing);
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('상태: success'), findsOneWidget);
    expect(find.text('요청 횟수: 2'), findsOneWidget);
    await _capture(tester, 'ac5_retry');
  });

  testWidgets('AC5: 로딩 중 연타해도 요청은 한 번', (tester) async {
    await _pumpApp(tester);

    await tester.tap(find.byKey(const Key('load')));
    await tester.pump();
    await tester.tap(find.byKey(const Key('load')));
    await tester.pump();
    await tester.tap(find.byKey(const Key('load')));
    await tester.pump();

    expect(find.text('상태: loading'), findsOneWidget);
    expect(find.text('요청 횟수: 1'), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 500));
    await _capture(tester, 'ac5_single');

    await tester.pump(const Duration(seconds: 1));
    expect(find.text('요청 횟수: 1'), findsOneWidget);
  });
}
