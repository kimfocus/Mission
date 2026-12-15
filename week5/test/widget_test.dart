// 5주차 완료·취소 기능의 인수 조건 AC1~AC3과 AC4(계산값 중복 저장 없음)를 확인한다.
//
// 실행: flutter test --concurrency=1
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:week05_state_lab/main.dart';

void main() {
  testWidgets('AC1: 첫 화면에 할 일 두 개와 남은 수 2가 보인다', (tester) async {
    // Arrange + Act
    await tester.pumpWidget(const Week05App());

    // Assert
    expect(find.text('남은 할 일: 2'), findsOneWidget);
    expect(find.text('5주차 강의 복습'), findsOneWidget);
    expect(find.text('상태 흐름도 작성'), findsOneWidget);
    expect(find.widgetWithText(TextButton, '완료'), findsNWidgets(2));
    expect(find.byIcon(Icons.radio_button_unchecked), findsNWidgets(2));
  });

  testWidgets('AC2·AC3: 완료하면 문구·아이콘·남은 수가 함께 바뀌고, 다시 누르면 원복된다',
      (tester) async {
    await tester.pumpWidget(const Week05App());

    // Act 1: 첫 항목의 '완료'를 누른다.
    await tester.tap(find.widgetWithText(TextButton, '완료').first);
    await tester.pump();

    // Assert 1: 버튼 문구, 아이콘, 남은 수가 함께 바뀐다.
    expect(find.text('남은 할 일: 1'), findsOneWidget);
    expect(find.widgetWithText(TextButton, '취소'), findsOneWidget);
    expect(find.byIcon(Icons.check_circle), findsOneWidget);

    // Act 2: 같은 버튼('취소')을 다시 누른다(역동작).
    await tester.tap(find.widgetWithText(TextButton, '취소'));
    await tester.pump();

    // Assert 2: 세 값이 함께 원복된다.
    expect(find.text('남은 할 일: 2'), findsOneWidget);
    expect(find.widgetWithText(TextButton, '완료'), findsNWidgets(2));
    expect(find.byIcon(Icons.check_circle), findsNothing);
  });

  testWidgets('AC4: 남은 수를 별도 상태로 두지 않고 완료 여부에서 계산한다', (tester) async {
    await tester.pumpWidget(const Week05App());

    // 두 항목을 모두 완료하면 계산값은 0이 된다(별도 저장 값이면 어긋날 수 있다).
    await tester.tap(find.widgetWithText(TextButton, '완료').first);
    await tester.pump();
    await tester.tap(find.widgetWithText(TextButton, '완료').last);
    await tester.pump();

    expect(find.text('남은 할 일: 0'), findsOneWidget);
    expect(find.widgetWithText(TextButton, '취소'), findsNWidgets(2));
  });
}
