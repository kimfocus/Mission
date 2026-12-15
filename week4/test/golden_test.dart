// 4주차 AC1~AC3 실행 화면 증거(evidence/*.png)를 만드는 위젯 테스트.
//
//   AC1_layout_display.png : 첫 화면 — AppBar · 요약 카드(Row) · 목록(ListView) 앞부분
//   AC2_layout_scroll.png  : 목록을 스크롤한 뒤 — 마지막 항목('운영체제')까지 보이는 화면
//   AC3_action_state.png   : '집중 시작'을 눌러 '집중 중'·'일시정지'로 바뀐 화면
//
// 이 파일은 "위젯 테스트 렌더링 캡처"이며 에뮬레이터·실기기 화면 캡처가 아니다.
//
// 실행:
//   flutter test --update-goldens test/golden_test.dart
//   flutter test test/golden_test.dart

import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:week04_widget_lab/main.dart';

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
  await tester.pumpWidget(const Week04App());
  await tester.pumpAndSettle();
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('AC1: 첫 화면 배치를 캡처한다', (tester) async {
    await _pumpApp(tester);

    expect(find.text('집중 전'), findsOneWidget);
    expect(find.text('자료구조'), findsOneWidget);

    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('../evidence/AC1_layout_display.png'),
    );
  });

  testWidgets('AC2: 스크롤 뒤 화면을 캡처한다', (tester) async {
    await _pumpApp(tester);

    await tester.drag(
        find.byKey(const Key('study-list')), const Offset(0, -400));
    await tester.pumpAndSettle();

    expect(find.text('운영체제'), findsOneWidget);

    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('../evidence/AC2_layout_scroll.png'),
    );
  });

  testWidgets('AC3: 버튼 동작 뒤 화면을 캡처한다', (tester) async {
    await _pumpApp(tester);

    await tester.tap(find.byKey(const Key('focus-button')));
    await tester.pumpAndSettle();

    expect(find.text('집중 중'), findsOneWidget);
    expect(
      find.descendant(
        of: find.byKey(const Key('focus-button')),
        matching: find.text('일시정지'),
      ),
      findsOneWidget,
    );

    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('../evidence/AC3_action_state.png'),
    );
  });
}
