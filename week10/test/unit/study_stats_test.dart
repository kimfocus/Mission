// 집중로그의 순수 계산 함수 단위 테스트 (13주차).
//
// 대상: lib/models/study_stats.dart — Flutter 위젯을 띄우지 않고 규칙만 검사한다.
// 각 테스트는 Arrange / Act / Assert 세 구간을 주석으로 나누고, 한 테스트에 한 규칙만 둔다.
//
// 실행:
//   flutter test --concurrency=1 test/unit/study_stats_test.dart
import 'package:flutter_test/flutter_test.dart';
import 'package:focuslog/models/study_session.dart';
import 'package:focuslog/models/study_stats.dart';

/// 테스트용 세션을 짧게 만든다. 날짜를 지정하지 않으면 2026-12-15 09:00(화)이다.
StudySession makeSession({
  String subjectId = 'data-structure',
  int minutes = 30,
  String memo = '',
  DateTime? startedAt,
}) {
  return StudySession(
    subjectId: subjectId,
    minutes: minutes,
    memo: memo,
    startedAt: startedAt ?? DateTime(2026, 12, 15, 9, 0),
  );
}

void main() {
  group('totalMinutes — 합계', () {
    test('세션이 없으면 0분이다', () {
      // Arrange
      final sessions = <StudySession>[];

      // Act
      final result = totalMinutes(sessions);

      // Assert
      expect(result, 0);
    });

    test('세 개의 분을 모두 더한다', () {
      // Arrange
      final sessions = [
        makeSession(minutes: 45),
        makeSession(minutes: 20),
        makeSession(minutes: 10),
      ];

      // Act
      final result = totalMinutes(sessions);

      // Assert
      expect(result, 75);
    });
  });

  group('sessionsOn · totalMinutesOn — 오늘만 세기', () {
    test('같은 날짜의 세션만 고른다', () {
      // Arrange
      final today = DateTime(2026, 12, 15);
      final sessions = [
        makeSession(minutes: 45, startedAt: DateTime(2026, 12, 15, 9, 20)),
        makeSession(minutes: 60, startedAt: DateTime(2026, 12, 14, 20, 10)),
        makeSession(minutes: 30, startedAt: DateTime(2026, 12, 15, 23, 59)),
      ];

      // Act
      final result = sessionsOn(sessions, today);

      // Assert
      expect(result.length, 2);
      expect(totalMinutes(result), 75);
    });

    test('다른 날 세션은 오늘 합계에 들어가지 않는다', () {
      // Arrange
      final today = DateTime(2026, 12, 15, 10, 0);
      final sessions = [
        makeSession(minutes: 45, startedAt: DateTime(2026, 12, 15, 9, 20)),
        makeSession(minutes: 60, startedAt: DateTime(2026, 12, 14, 20, 10)),
      ];

      // Act
      final result = totalMinutesOn(sessions, today);

      // Assert
      expect(result, 45);
    });
  });

  group('sessionsOfSubject · minutesBySubject — 과목 구분', () {
    test('null이면 전체, 과목 id면 그 과목만 고른다', () {
      // Arrange
      final sessions = [
        makeSession(subjectId: 'data-structure', minutes: 45),
        makeSession(subjectId: 'algorithm', minutes: 20),
        makeSession(subjectId: 'algorithm', minutes: 15),
      ];

      // Act
      final all = sessionsOfSubject(sessions, null);
      final algorithm = sessionsOfSubject(sessions, 'algorithm');

      // Assert
      expect(all.length, 3);
      expect(algorithm.length, 2);
      expect(totalMinutes(algorithm), 35);
    });

    test('과목별 합계를 세션에 있는 과목만 담아 돌려준다', () {
      // Arrange
      final sessions = [
        makeSession(subjectId: 'data-structure', minutes: 45),
        makeSession(subjectId: 'english', minutes: 10),
        makeSession(subjectId: 'data-structure', minutes: 5),
      ];

      // Act
      final result = minutesBySubject(sessions);

      // Assert
      expect(result, {'data-structure': 50, 'english': 10});
      expect(result.containsKey('flutter'), isFalse);
    });
  });

  group('remainingMinutes — 남은 시간', () {
    test('목표에서 한 만큼을 뺀다', () {
      // Arrange
      const goal = 120;
      const done = 75;

      // Act
      final result = remainingMinutes(goal, done);

      // Assert
      expect(result, 45);
    });

    test('목표를 채우면 0분이고, 넘겨도 음수를 돌려주지 않는다', () {
      // Arrange
      const goal = 120;

      // Act
      final exact = remainingMinutes(goal, 120);
      final over = remainingMinutes(goal, 150);

      // Assert
      expect(exact, 0);
      expect(over, 0); // 화면에 '-30분'이 나오지 않게 한다
    });
  });

  group('achievementRatio · achievementPercent — 달성률', () {
    test('75/120은 0.625, 화면 표시는 63%다', () {
      // Arrange
      const goal = 120;
      const done = 75;

      // Act
      final ratio = achievementRatio(goal, done);
      final percent = achievementPercent(goal, done);

      // Assert
      expect(ratio, closeTo(0.625, 0.0001));
      expect(percent, 63);
    });

    test('초과 달성은 1.0(100%)로 자른다', () {
      // Arrange
      const goal = 120;

      // Act
      final ratio = achievementRatio(goal, 240);
      final percent = achievementPercent(goal, 240);

      // Assert
      expect(ratio, 1.0);
      expect(percent, 100);
    });

    test('목표가 0 이하이거나 기록이 없으면 0이다', () {
      // Arrange + Act
      final zeroGoal = achievementRatio(0, 30);
      final noRecord = achievementPercent(120, 0);

      // Assert
      expect(zeroGoal, 0);
      expect(noRecord, 0);
    });
  });

  group('formatMinutes — 표시 문구', () {
    test('60분 미만은 분, 60분 이상은 시간으로 나눈다', () {
      // Arrange + Act + Assert
      expect(formatMinutes(0), '0분');
      expect(formatMinutes(45), '45분');
      expect(formatMinutes(60), '1시간');
      expect(formatMinutes(77), '1시간 17분');
      expect(formatMinutes(120), '2시간');
    });
  });

  group('validateMinutes — 입력 규칙(1~240)', () {
    test('빈 값과 공백은 안내 문구를 돌려준다', () {
      // Arrange + Act + Assert
      expect(validateMinutes(''), '분을 입력하세요.');
      expect(validateMinutes('   '), '분을 입력하세요.');
    });

    test('숫자가 아니면 숫자 안내를 돌려준다', () {
      // Arrange
      const input = '사십오';

      // Act
      final message = validateMinutes(input);

      // Assert
      expect(message, '숫자만 입력할 수 있습니다.');
    });

    test('경계값 1과 240은 통과하고 0과 241은 막는다', () {
      // Arrange + Act + Assert
      expect(validateMinutes('1'), isNull);
      expect(validateMinutes('240'), isNull);
      expect(validateMinutes('0'), '1~240 사이의 분을 입력하세요.');
      expect(validateMinutes('241'), '1~240 사이의 분을 입력하세요.');
    });

    test('앞뒤 공백이 있는 숫자는 통과한다', () {
      // Arrange
      const input = '  45 ';

      // Act
      final message = validateMinutes(input);

      // Assert
      expect(message, isNull);
    });
  });

  group('minutesByWeekday — 주간 막대', () {
    test('요일 7칸을 모두 만들고 요일별로 더한다', () {
      // Arrange: 2026-12-14는 월요일, 12-15는 화요일
      final sessions = [
        makeSession(minutes: 60, startedAt: DateTime(2026, 12, 14, 20, 0)),
        makeSession(minutes: 45, startedAt: DateTime(2026, 12, 15, 9, 20)),
        makeSession(minutes: 15, startedAt: DateTime(2026, 12, 15, 13, 0)),
      ];

      // Act
      final result = minutesByWeekday(sessions);

      // Assert
      expect(result.keys.toList()..sort(), [1, 2, 3, 4, 5, 6, 7]);
      expect(result[1], 60); // 월
      expect(result[2], 60); // 화(45+15)
      expect(result[3], 0);
      expect(result[7], 0); // 일
    });

    test('현재 한계: 요일만 보므로 지난주 같은 요일 기록도 함께 더해진다', () {
      // Arrange: 12/8(화)과 12/15(화)는 서로 다른 주지만 같은 요일이다.
      final sessions = [
        makeSession(minutes: 100, startedAt: DateTime(2026, 12, 8, 10, 0)),
        makeSession(minutes: 75, startedAt: DateTime(2026, 12, 15, 10, 0)),
      ];

      // Act
      final result = minutesByWeekday(sessions);

      // Assert
      // 기대(이번 주만)라면 75여야 하지만, 현재 구현은 175를 돌려준다.
      // 이 테스트는 "지금 구현이 이렇게 동작한다"를 고정해 두고, 고칠 때 함께 바꾸기 위한 것이다.
      expect(result[2], 175);
    });
  });
}
