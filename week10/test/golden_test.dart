// 집중로그(week10)의 화면 증거(evidence/*.png)를 만드는 위젯 테스트.
//
//   ac1_today.png        첫 화면 — 오늘 1시간 15분 · 63% · 남은 45분 · 기록 3건
//   ac2_added.png        45분을 추가한 뒤 — 2시간 · 100% · 남은 0분 · 기록 4건
//   ac3_validation.png   빈 값으로 추가를 눌렀을 때 — '분을 입력하세요.' (저장 안 됨)
//   ac4_filter.png       '자료구조' 필터를 고른 화면 — 목록 1건, 합계는 그대로
//   ac5_timer.png        타이머 화면 — 알고리즘 02:30 측정 중
//   ac6_after_save.png   기록하고 닫은 뒤 오늘 화면 — 1시간 17분 · 64% · 기록 4건
//   ac7_empty.png        기록이 없는 날의 빈 상태 — 0분 · 0% · 안내 문구
//
// '오늘'은 2026-12-15(화)로 고정해 날짜가 바뀌어도 캡처가 흔들리지 않게 한다.
//
// 타이머가 1초마다 화면을 다시 그리므로 pumpAndSettle 대신 pump를 쓴다(멈추지 않는다).
// 이 캡처는 "위젯 테스트 렌더링 캡처"다. 에뮬레이터·실기기 화면 캡처가 아니다.
//
// 실행:
//   flutter test --update-goldens test/golden_test.dart
//   flutter test test/golden_test.dart

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:focuslog/main.dart';
import 'package:focuslog/models/study_session.dart';

import 'support/test_fonts.dart';

final DateTime _today = DateTime(2026, 12, 15, 10, 0);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  /// 폰 크기(논리 360x667 @3x)로 앱을 띄운다.
  Future<void> pumpApp(WidgetTester tester) async {
    await loadNotoSansKr();
    await loadMaterialIcons();
    tester.view.physicalSize = const Size(1080, 2001);
    tester.view.devicePixelRatio = 3.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(FocusLogApp(now: _today));
    await tester.pumpAndSettle();
  }

  /// 화면 전환·애니메이션이 끝난 뒤 캡처한다.
  Future<void> capture(WidgetTester tester, String name) async {
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('../evidence/$name.png'),
    );
  }

  testWidgets('AC1·AC2·AC3: 오늘 화면 → 추가 → 입력 오류', (tester) async {
    await pumpApp(tester);

    // AC1
    expect(tester.widget<Text>(find.byKey(const Key('total'))).data, '1시간 15분');
    expect(tester.widget<Text>(find.byKey(const Key('percent'))).data, '63%');
    await capture(tester, 'ac1_today');

    // AC2: 45분 추가
    await tester.tap(find.byKey(const Key('open-add')));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('minutes-field')), '45');
    await tester.enterText(find.byKey(const Key('memo-field')), '기출 3장 풀기');
    await tester.tap(find.byKey(const Key('add-confirm')));
    await tester.pumpAndSettle();
    expect(tester.widget<Text>(find.byKey(const Key('total'))).data, '2시간');
    expect(tester.widget<Text>(find.byKey(const Key('percent'))).data, '100%');
    await capture(tester, 'ac2_added');

    // AC3: 빈 값 오류
    await tester.tap(find.byKey(const Key('open-add')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('add-confirm')));
    await tester.pumpAndSettle();
    expect(find.text('분을 입력하세요.'), findsOneWidget);
    await capture(tester, 'ac3_validation');
  });

  testWidgets('AC4: 과목 필터 화면', (tester) async {
    await pumpApp(tester);

    await tester.tap(find.byKey(const Key('chip-data-structure')));
    await tester.pumpAndSettle();

    // 합계는 오늘 전체 그대로
    expect(tester.widget<Text>(find.byKey(const Key('total'))).data, '1시간 15분');
    await capture(tester, 'ac4_filter');
  });

  testWidgets('AC5·AC6: 타이머 측정 → 기록', (tester) async {
    await pumpApp(tester);

    await tester.tap(find.byKey(const Key('start-focus')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('timer-subject-algorithm')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('timer-toggle')));
    await tester.pump();
    await tester.pump(const Duration(seconds: 150));

    expect(find.text('02:30'), findsOneWidget);
    await capture(tester, 'ac5_timer');

    await tester.tap(find.byKey(const Key('timer-finish')));
    await tester.pumpAndSettle();

    expect(tester.widget<Text>(find.byKey(const Key('total'))).data, '1시간 17분');
    expect(tester.widget<Text>(find.byKey(const Key('percent'))).data, '64%');
    await capture(tester, 'ac6_after_save');
  });

  testWidgets('AC7: 기록이 없는 날의 빈 상태를 캡처한다', (tester) async {
    await loadNotoSansKr();
    await loadMaterialIcons();
    tester.view.physicalSize = const Size(1080, 2001);
    tester.view.devicePixelRatio = 3.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(
      FocusLogApp(initialSessions: const <StudySession>[], now: _today),
    );
    await tester.pumpAndSettle();

    expect(tester.widget<Text>(find.byKey(const Key('total'))).data, '0분');
    await capture(tester, 'ac7_empty');
  });
}
