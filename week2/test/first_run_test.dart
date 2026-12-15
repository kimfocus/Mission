// 2주차 첫 실행 화면의 증거(evidence/first_run.png)를 만드는 위젯 테스트.
//
// 앱 위젯(`FirstRunApp`)을 폰 크기(논리 360x667 @3x)로 띄워 PNG로 저장한다.
// 이 파일은 "위젯 테스트 렌더링 캡처"이며, 에뮬레이터·실기기 화면 캡처가 아니다.
// (이 작업 환경에는 Android 에뮬레이터와 디스플레이가 없다. README의 한계 항목 참고.)
//
// 실행:
//   flutter test --update-goldens test/first_run_test.dart   (PNG 생성/갱신)
//   flutter test test/first_run_test.dart                    (생성된 PNG와 비교 검증)

import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:week2_first_app/main.dart';

/// 한글이 네모(두부)로 보이지 않도록 NotoSansKR을 테스트 렌더러에 등록한다.
Future<void> _loadNotoSansKr() async {
  final loader = FontLoader('NotoSansKR')
    ..addFont(rootBundle.load('assets/fonts/NotoSansKR-Regular.ttf'));
  await loader.load();
}

/// 아이콘 글리프가 네모로 그려지지 않도록 Material 아이콘 폰트를 등록한다.
Future<void> _loadMaterialIcons() async {
  final data = await rootBundle.load('assets/fonts/MaterialIcons-Regular.otf');
  await ui.loadFontFromList(
    data.buffer.asUint8List(),
    fontFamily: 'MaterialIcons',
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('첫 실행 화면을 캡처한다', (tester) async {
    await _loadNotoSansKr();
    await _loadMaterialIcons();

    tester.view.physicalSize = const Size(1080, 2001);
    tester.view.devicePixelRatio = 3.0; // 논리 360 x 667
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const FirstRunApp());
    await tester.pumpAndSettle();

    // 화면에 내가 바꾼 문구가 실제로 보이는지 먼저 확인한다.
    expect(find.text('안녕하세요, Flutter!'), findsOneWidget);
    expect(find.text('2023136045 김문영'), findsOneWidget);

    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('../evidence/first_run.png'),
    );
  });
}
