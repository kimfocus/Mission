// 3주차 AC1~AC3 실행 화면 증거(evidence/*.png)를 만드는 위젯 테스트.
//
// 앱 위젯(`StudyGoalApp`)을 폰 크기(논리 360x667 @3x)로 띄워 PNG로 저장한다.
// 이 파일은 "위젯 테스트 렌더링 캡처"이며 에뮬레이터·실기기 화면 캡처가 아니다.
//
//   AC1_add_goal.png      목표 'Dart 객체지향'을 추가한 직후(미완료 1건)
//   AC2_empty_input.png   공백 입력 뒤 오류 문구가 보이는 화면
//   AC3_toggle_status.png 체크박스를 눌러 '완료'로 바뀐 화면
//
// 실행:
//   flutter test --update-goldens test/golden_test.dart
//   flutter test test/golden_test.dart

import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:week03_goal_lab/study_goal_app.dart';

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
  await tester.pumpWidget(const StudyGoalApp());
  await tester.pump();
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('AC1: 목표 추가 화면을 캡처한다', (tester) async {
    await _pumpApp(tester);

    await tester.enterText(find.byType(TextField), 'Dart 객체지향');
    await tester.tap(find.widgetWithText(FilledButton, '추가'));
    await tester.pump();
    // 오류·카운터 문구의 페이드 인 애니메이션이 끝난 뒤 캡처한다.
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('Dart 객체지향'), findsOneWidget);
    expect(find.text('미완료'), findsOneWidget);

    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('../evidence/AC1_add_goal.png'),
    );
  });

  testWidgets('AC2: 공백 입력 오류 화면을 캡처한다', (tester) async {
    await _pumpApp(tester);

    await tester.enterText(find.byType(TextField), '   ');
    await tester.tap(find.widgetWithText(FilledButton, '추가'));
    await tester.pump();
    // 오류 문구가 실제로 그려진 뒤 캡처한다(페이드 인 300ms).
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('목표를 입력하세요'), findsOneWidget);
    expect(find.text('등록된 학습 목표가 없습니다.'), findsOneWidget);

    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('../evidence/AC2_empty_input.png'),
    );
  });

  testWidgets('AC3: 완료 전환 화면을 캡처한다', (tester) async {
    await _pumpApp(tester);

    await tester.enterText(find.byType(TextField), 'Dart 객체지향');
    await tester.tap(find.widgetWithText(FilledButton, '추가'));
    await tester.pump();
    await tester.tap(find.byType(CheckboxListTile));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('완료'), findsOneWidget);

    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('../evidence/AC3_toggle_status.png'),
    );
  });
}
