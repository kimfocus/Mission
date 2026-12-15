// 5주차 AC1~AC3 실행 화면 증거(evidence/*.png)를 만드는 위젯 테스트.
//
//   ac1-initial.png  앱 실행 직후 — 남은 할 일 2, 두 항목 '완료' + 빈 동그라미
//   ac2-done.png     첫 항목 '완료'를 누른 뒤 — 남은 할 일 1, '취소' + 체크 아이콘
//   ac2-undone.png   같은 항목을 다시 눌러 원복 — 남은 할 일 2, '완료' + 빈 동그라미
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
import 'package:week05_state_lab/main.dart';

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
  await tester.pumpWidget(const Week05App());
  await tester.pumpAndSettle();
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('AC1·AC2·AC3: 초기 → 완료 → 취소 화면을 캡처한다', (tester) async {
    await _pumpApp(tester);

    // AC1: 초기 화면.
    expect(find.text('남은 할 일: 2'), findsOneWidget);
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('../evidence/ac1-initial.png'),
    );

    // AC2: 첫 항목 완료.
    await tester.tap(find.widgetWithText(TextButton, '완료').first);
    await tester.pumpAndSettle();
    expect(find.text('남은 할 일: 1'), findsOneWidget);
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('../evidence/ac2-done.png'),
    );

    // AC3: 같은 항목 취소(원복).
    await tester.tap(find.widgetWithText(TextButton, '취소'));
    await tester.pumpAndSettle();
    expect(find.text('남은 할 일: 2'), findsOneWidget);
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('../evidence/ac2-undone.png'),
    );
  });
}
