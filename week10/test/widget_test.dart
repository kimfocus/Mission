// 집중로그(week10)의 앱 수용조건 AC1~AC6을 확인하는 위젯 테스트.
//
//   AC1  첫 화면: 총 1시간 15분 · 63% · 남은 45분 · 과목 기록 3건
//   AC2  분을 직접 추가하면 합계·달성률·남은 시간이 함께 갱신된다
//   AC3  잘못된 분 입력은 저장되지 않고 안내 문구가 보인다
//   AC4  과목 필터로 목록이 좁혀지고 '전체'로 원복된다
//   AC5  타이머로 기록하면 그 과목 세션이 추가되고 합계가 갱신된다
//   AC6  타이머 1분 미만은 기록되지 않고 안내만 보인다
//   AC7  기록이 없는 날은 빈 상태 안내와 0분·0%가 보인다
//   AC8  이번 주 요일별 합계(주간 막대)가 보인다
//
// 실행: flutter test --concurrency=1
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:focuslog/main.dart';
import 'package:focuslog/models/study_session.dart';
import 'package:focuslog/screens/timer_screen.dart';

/// 테스트에서 '오늘'을 고정한다(2026-12-15 화요일). 날짜가 바뀌어도 같은 기대값을 쓴다.
final DateTime fixedNow = DateTime(2026, 12, 15, 10, 0);

/// 오늘 화면의 합계·달성률·남은 시간을 **키로** 읽는다.
/// (같은 문자열이 주간 카드에도 나올 수 있어 텍스트만으로 세지 않는다.)
void expectSummary(
  WidgetTester tester,
  String total,
  String percent,
  String remaining,
) {
  String textOf(String key) =>
      tester.widget<Text>(find.byKey(Key(key))).data ?? '';
  expect(textOf('total'), total, reason: '총 시간');
  expect(textOf('percent'), percent, reason: '달성률');
  expect(textOf('remaining'), remaining, reason: '남은 시간');
}

/// 목록에 들어 있는 기록 건수. 화면에 보이는 개수가 아니라 **목록 데이터의 길이**를 센다
/// (작은 테스트 화면에서는 아래쪽 카드가 아직 만들어지지 않기 때문).
int sessionCount(WidgetTester tester) {
  final listView =
      tester.widget<ListView>(find.byKey(const Key('session-list')));
  final delegate = listView.childrenDelegate as SliverChildBuilderDelegate;
  return ((delegate.childCount ?? 0) + 1) ~/ 2;
}

void main() {
  testWidgets('AC1: 첫 화면에 오늘 합계·달성률·기록이 보인다', (tester) async {
    // Arrange + Act
    await tester.pumpWidget(FocusLogApp(now: fixedNow));

    // Assert
    expectSummary(tester, '1시간 15분', '63%', '남은 45분');
    expect(find.text('목표 2시간'), findsOneWidget);
    expect(sessionCount(tester), 3);
    expect(find.text('전체'), findsOneWidget);
    expect(find.byKey(const Key('chip-english')), findsOneWidget);
  });

  testWidgets('AC2: 분을 추가하면 합계·달성률·남은 시간이 함께 바뀐다', (tester) async {
    await tester.pumpWidget(FocusLogApp(now: fixedNow));

    // Act: 기록 추가 → 45분 → 추가
    await tester.tap(find.byKey(const Key('open-add')));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('minutes-field')), '45');
    await tester.tap(find.byKey(const Key('add-confirm')));
    await tester.pumpAndSettle();

    // Assert: 75 → 120분, 63% → 100%, 남은 45 → 0분, 카드 3 → 4장
    expectSummary(tester, '2시간', '100%', '남은 0분');
    expect(sessionCount(tester), 4);
  });

  testWidgets('AC3: 빈 값·범위 밖 입력은 저장되지 않고 안내가 보인다', (tester) async {
    await tester.pumpWidget(FocusLogApp(now: fixedNow));
    await tester.tap(find.byKey(const Key('open-add')));
    await tester.pumpAndSettle();

    // Act 1: 빈 값
    await tester.tap(find.byKey(const Key('add-confirm')));
    await tester.pumpAndSettle();
    // Assert 1
    expect(find.text('분을 입력하세요.'), findsOneWidget);

    // Act 2: 0분
    await tester.enterText(find.byKey(const Key('minutes-field')), '0');
    await tester.tap(find.byKey(const Key('add-confirm')));
    await tester.pumpAndSettle();
    // Assert 2
    expect(find.text('1~240 사이의 분을 입력하세요.'), findsOneWidget);

    // Act 3: 241분
    await tester.enterText(find.byKey(const Key('minutes-field')), '241');
    await tester.tap(find.byKey(const Key('add-confirm')));
    await tester.pumpAndSettle();
    expect(find.text('1~240 사이의 분을 입력하세요.'), findsOneWidget);

    // 대화상자를 닫으면 합계는 그대로다.
    await tester.tap(find.byKey(const Key('add-cancel')));
    await tester.pumpAndSettle();
    expectSummary(tester, '1시간 15분', '63%', '남은 45분');
    expect(sessionCount(tester), 3);
  });

  testWidgets('AC4: 과목 필터가 목록만 좁히고 합계는 그대로 둔다', (tester) async {
    await tester.pumpWidget(FocusLogApp(now: fixedNow));

    // Act: '자료구조' 칩 선택
    await tester.tap(find.byKey(const Key('chip-data-structure')));
    await tester.pumpAndSettle();

    // Assert: 그 과목 1건만 보이고 오늘 합계는 유지
    expect(sessionCount(tester), 1);
    expect(find.text('자료구조'), findsWidgets);
    expectSummary(tester, '1시간 15분', '63%', '남은 45분');

    // Act: '전체'로 복귀
    await tester.tap(find.byKey(const Key('chip-all')));
    await tester.pumpAndSettle();

    expect(sessionCount(tester), 3);
  });

  testWidgets('AC5: 타이머 기록이 오늘 합계에 더해진다', (tester) async {
    await tester.pumpWidget(FocusLogApp(now: fixedNow));

    // Act: 집중 시작 → 과목 '알고리즘' → 시작 → 150초 → 기록
    await tester.tap(find.byKey(const Key('start-focus')));
    await tester.pumpAndSettle();
    expect(find.byType(TimerScreen), findsOneWidget);

    await tester.tap(find.byKey(const Key('timer-subject-algorithm')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('timer-toggle')));
    await tester.pump();
    await tester.pump(const Duration(seconds: 150));

    expect(find.text('02:30'), findsOneWidget);

    await tester.tap(find.byKey(const Key('timer-finish')));
    await tester.pumpAndSettle();

    // Assert: 75 + 2 = 77분, 알고리즘 카드 2장
    expectSummary(tester, '1시간 17분', '64%', '남은 43분');
    expect(sessionCount(tester), 4);
    expect(find.text('알고리즘'), findsWidgets);
  });

  testWidgets('AC6: 1분 미만은 기록되지 않고 안내만 보인다', (tester) async {
    await tester.pumpWidget(FocusLogApp(now: fixedNow));
    await tester.tap(find.byKey(const Key('start-focus')));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('timer-toggle')));
    await tester.pump();
    await tester.pump(const Duration(seconds: 30));
    await tester.tap(find.byKey(const Key('timer-finish')));
    await tester.pump();

    expect(find.text('1분 이상 측정해야 기록할 수 있습니다.'), findsOneWidget);
    expect(find.byType(TimerScreen), findsOneWidget);
  });

  testWidgets('AC7: 기록이 없는 날은 빈 상태를 보여 준다', (tester) async {
    // Arrange: 오늘 기록이 하나도 없는 상태로 시작한다.
    await tester.pumpWidget(
      FocusLogApp(initialSessions: const <StudySession>[], now: fixedNow),
    );

    // Assert: 0분·0%·남은 목표 시간과 안내 문구.
    expectSummary(tester, '0분', '0%', '남은 2시간');
    expect(
      find.text('오늘 기록이 없습니다. 타이머를 시작하거나 기록을 추가하세요.'),
      findsOneWidget,
    );
    expect(find.byKey(const Key('session-list')), findsNothing);
  });

  testWidgets('AC8: 주간 막대에 이번 주 합계와 요일별 값이 보인다', (tester) async {
    await tester.pumpWidget(FocusLogApp(now: fixedNow));

    // 이번 주 = 오늘 75 + 어제 75 + 그제 30 = 180분
    expect(find.text('이번 주'), findsOneWidget);
    expect(find.text('3시간'), findsOneWidget);
    for (var weekday = 1; weekday <= 7; weekday++) {
      expect(find.byKey(Key('week-bar-$weekday')), findsOneWidget);
    }
    // 오늘(화요일) 막대가 강조 표시된다.
    expect(find.text('화'), findsOneWidget);
  });
}
