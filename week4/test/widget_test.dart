// 4주차 위젯 화면의 수용조건 AC1~AC3을 확인하는 위젯 테스트.
//
//   AC1  첫 화면에 큰 틀(AppBar)·요약 카드(Row)·목록(ListView)이 보인다
//   AC2  목록이 화면보다 길어 스크롤하면 마지막 항목까지 보인다
//   AC3  버튼을 누르면 화면 상태(문구·아이콘·버튼 라벨)가 함께 바뀐다
//
// 실행: flutter test --concurrency=1
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:week04_widget_lab/main.dart';

void main() {
  testWidgets('AC1: 첫 화면에 제목·요약·목록이 함께 보인다', (tester) async {
    // Arrange + Act: 앱을 띄운다.
    await tester.pumpWidget(const Week04App());

    // Assert: 화면의 큰 틀과 세 영역이 모두 있다.
    expect(find.widgetWithText(AppBar, '오늘의 스터디 보드'), findsOneWidget);
    expect(find.text('집중 전'), findsOneWidget);
    expect(find.text('항목 7개 · 계획 255분'), findsOneWidget);
    expect(find.byKey(const Key('study-list')), findsOneWidget);
    expect(find.text('자료구조'), findsOneWidget);
    expect(find.byIcon(Icons.timer_outlined), findsOneWidget);
  });

  testWidgets('AC2: 목록을 스크롤하면 마지막 항목까지 보인다', (tester) async {
    await tester.pumpWidget(const Week04App());

    // Arrange: 마지막 항목은 아직 화면에 없다(ListView가 만들어 두지 않는다).
    expect(find.text('운영체제'), findsNothing);

    // Act: 목록을 위로 끌어 올린다.
    await tester.drag(
        find.byKey(const Key('study-list')), const Offset(0, -400));
    await tester.pumpAndSettle();

    // Assert: 마지막 항목과 분 표시가 보인다.
    expect(find.text('운영체제'), findsOneWidget);
    expect(find.text('35분'), findsOneWidget);
  });

  testWidgets('AC3: 버튼을 누르면 상태 문구·아이콘·버튼 라벨이 함께 바뀐다', (tester) async {
    await tester.pumpWidget(const Week04App());

    // Arrange: 처음에는 '집중 전' + '집중 시작' 버튼.
    expect(find.text('집중 전'), findsOneWidget);
    expect(
      find.descendant(
        of: find.byKey(const Key('focus-button')),
        matching: find.text('집중 시작'),
      ),
      findsOneWidget,
    );

    // Act: 버튼을 누른다.
    await tester.tap(find.byKey(const Key('focus-button')));
    await tester.pumpAndSettle();

    // Assert: 세 곳이 동시에 바뀐다.
    expect(find.text('집중 중'), findsOneWidget);
    expect(
      find.descendant(
        of: find.byKey(const Key('focus-button')),
        matching: find.text('일시정지'),
      ),
      findsOneWidget,
    );
    expect(find.byIcon(Icons.local_fire_department), findsOneWidget);

    // Act(역동작): 다시 누르면 원래 상태로 돌아온다.
    await tester.tap(find.byKey(const Key('focus-button')));
    await tester.pumpAndSettle();

    expect(find.text('집중 전'), findsOneWidget);
    expect(
      find.descendant(
        of: find.byKey(const Key('focus-button')),
        matching: find.text('집중 시작'),
      ),
      findsOneWidget,
    );
  });
}
