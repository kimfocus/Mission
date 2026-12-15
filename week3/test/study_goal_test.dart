// 3주차 StudyGoal 앱의 수용조건 AC1~AC3과 1~20자 제약을 확인하는 위젯 테스트.
//
// 실행: flutter test --concurrency=1
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:week03_goal_lab/study_goal_app.dart';

/// 목표를 입력하고 `추가`를 누르는 사용자 행동 한 묶음.
Future<void> _addGoal(WidgetTester tester, String text) async {
  await tester.enterText(find.byType(TextField), text);
  await tester.tap(find.widgetWithText(FilledButton, '추가'));
  await tester.pump();
}

void main() {
  testWidgets('AC1: 목표를 추가하면 미완료 상태로 목록에 보인다', (tester) async {
    // Arrange: 목록이 비어 있는 첫 화면에서 시작한다.
    await tester.pumpWidget(const StudyGoalApp());
    expect(find.text('등록된 학습 목표가 없습니다.'), findsOneWidget);

    // Act: 'Dart 객체지향'을 입력하고 추가를 누른다.
    await _addGoal(tester, 'Dart 객체지향');

    // Assert: 목록에 그 목표가 미완료 상태로 보인다.
    expect(find.text('Dart 객체지향'), findsOneWidget);
    expect(find.text('미완료'), findsOneWidget);
    expect(find.text('등록된 학습 목표가 없습니다.'), findsNothing);
  });

  testWidgets('AC2: 공백만 입력하고 누르면 목록은 그대로이고 오류가 보인다', (tester) async {
    // Arrange: 첫 화면, 목록 비어 있음.
    await tester.pumpWidget(const StudyGoalApp());

    // Act: 공백 3칸을 입력하고 추가를 누른다.
    await _addGoal(tester, '   ');

    // Assert: 오류 문구가 보이고 목록은 비어 있다.
    expect(find.text('목표를 입력하세요'), findsOneWidget);
    expect(find.text('등록된 학습 목표가 없습니다.'), findsOneWidget);
  });

  testWidgets('AC3: 체크하면 완료, 다시 누르면 미완료로 원복된다', (tester) async {
    // Arrange: 미완료 목표 하나가 목록에 있다.
    await tester.pumpWidget(const StudyGoalApp());
    await _addGoal(tester, 'Dart 객체지향');
    expect(find.text('미완료'), findsOneWidget);

    // Act(1): 체크박스를 누른다.
    await tester.tap(find.byType(CheckboxListTile));
    await tester.pump();

    // Assert(1): 체크 상태와 '완료' 문구가 함께 바뀐다.
    final checkbox =
        tester.widget<CheckboxListTile>(find.byType(CheckboxListTile));
    expect(checkbox.value, isTrue);
    expect(find.text('완료'), findsOneWidget);
    expect(find.text('미완료'), findsNothing);

    // Act(2): 같은 체크박스를 다시 누른다(역동작).
    await tester.tap(find.byType(CheckboxListTile));
    await tester.pump();

    // Assert(2): 값과 문구가 함께 원복된다.
    final again =
        tester.widget<CheckboxListTile>(find.byType(CheckboxListTile));
    expect(again.value, isFalse);
    expect(find.text('미완료'), findsOneWidget);
  });

  testWidgets('범위 확인: 목표는 앞뒤 공백이 지워지고 20자까지만 입력된다', (tester) async {
    await tester.pumpWidget(const StudyGoalApp());

    // Act: 21자 문자열을 입력한다. TextField의 maxLength(20)가 먼저 20자로 자른다.
    await _addGoal(tester, '플러터위젯트리상태관리실습과제확인용문자열');

    // Assert: 목록의 제목은 앞에서부터 20자다.
    final title = tester
        .widget<Text>(find.text('플러터위젯트리상태관리실습과제확인용문자'))
        .data;
    expect(title!.length, 20);
    expect(find.text('미완료'), findsOneWidget);
  });
}
