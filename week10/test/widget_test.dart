// 집중로그(week10)의 앱 수용조건 AC1~AC6을 확인하는 위젯 테스트.
//
//   AC1  첫 화면: 총 1시간 15분 · 63% · 남은 45분 · 과목 기록 3건
//   AC2  분을 직접 추가하면 합계·달성률·남은 시간이 함께 갱신된다
//   AC3  잘못된 분 입력은 저장되지 않고 안내 문구가 보인다
//   AC4  과목 필터로 목록이 좁혀지고 '전체'로 원복된다
//   AC5  타이머로 기록하면 그 과목 세션이 추가되고 합계가 갱신된다
//   AC6  타이머 1분 미만은 기록되지 않고 안내만 보인다
//
// 실행: flutter test --concurrency=1
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:focuslog/main.dart';
import 'package:focuslog/screens/timer_screen.dart';
import 'package:focuslog/widgets/session_tile.dart';

/// 오늘 화면의 합계·달성률·남은 시간을 읽는다.
void expectSummary(String total, String percent, String remaining) {
  expect(find.text(total), findsOneWidget, reason: '총 시간');
  expect(find.text(percent), findsOneWidget, reason: '달성률');
  expect(find.text(remaining), findsOneWidget, reason: '남은 시간');
}

void main() {
  testWidgets('AC1: 첫 화면에 오늘 합계·달성률·기록이 보인다', (tester) async {
    // Arrange + Act
    await tester.pumpWidget(const FocusLogApp());

    // Assert
    expectSummary('1시간 15분', '63%', '남은 45분');
    expect(find.text('목표 2시간'), findsOneWidget);
    expect(find.byType(SessionTile), findsNWidgets(3));
    expect(find.text('전체'), findsOneWidget);
    expect(find.byKey(const Key('chip-english')), findsOneWidget);
  });

  testWidgets('AC2: 분을 추가하면 합계·달성률·남은 시간이 함께 바뀐다', (tester) async {
    await tester.pumpWidget(const FocusLogApp());

    // Act: 기록 추가 → 45분 → 추가
    await tester.tap(find.byKey(const Key('open-add')));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('minutes-field')), '45');
    await tester.tap(find.byKey(const Key('add-confirm')));
    await tester.pumpAndSettle();

    // Assert: 75 → 120분, 63% → 100%, 남은 45 → 0분, 카드 3 → 4장
    expectSummary('2시간', '100%', '남은 0분');
    expect(find.byType(SessionTile), findsNWidgets(4));
  });

  testWidgets('AC3: 빈 값·범위 밖 입력은 저장되지 않고 안내가 보인다', (tester) async {
    await tester.pumpWidget(const FocusLogApp());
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
    expectSummary('1시간 15분', '63%', '남은 45분');
    expect(find.byType(SessionTile), findsNWidgets(3));
  });

  testWidgets('AC4: 과목 필터가 목록만 좁히고 합계는 그대로 둔다', (tester) async {
    await tester.pumpWidget(const FocusLogApp());

    // Act: '자료구조' 칩 선택
    await tester.tap(find.byKey(const Key('chip-data-structure')));
    await tester.pumpAndSettle();

    // Assert: 그 과목 1건만 보이고 오늘 합계는 유지
    expect(find.byType(SessionTile), findsOneWidget);
    expect(find.text('자료구조'), findsWidgets);
    expectSummary('1시간 15분', '63%', '남은 45분');

    // Act: '전체'로 복귀
    await tester.tap(find.byKey(const Key('chip-all')));
    await tester.pumpAndSettle();

    expect(find.byType(SessionTile), findsNWidgets(3));
  });

  testWidgets('AC5: 타이머 기록이 오늘 합계에 더해진다', (tester) async {
    await tester.pumpWidget(const FocusLogApp());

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
    expectSummary('1시간 17분', '64%', '남은 43분');
    expect(find.byType(SessionTile), findsNWidgets(4));
    expect(find.text('알고리즘'), findsWidgets);
  });

  testWidgets('AC6: 1분 미만은 기록되지 않고 안내만 보인다', (tester) async {
    await tester.pumpWidget(const FocusLogApp());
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
}
