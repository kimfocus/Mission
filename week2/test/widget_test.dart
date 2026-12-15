// 2주차 첫 실행 앱의 기본 동작 확인(위젯 테스트).
import 'package:flutter_test/flutter_test.dart';
import 'package:week2_first_app/main.dart';

void main() {
  testWidgets('앱 제목과 첫 화면 문구가 보인다', (tester) async {
    await tester.pumpWidget(const FirstRunApp());

    expect(find.text('2주차 · 첫 Flutter 실행'), findsOneWidget);
    expect(find.text('안녕하세요, Flutter!'), findsOneWidget);
    expect(find.text('2023136045 김문영'), findsOneWidget);
  });
}
