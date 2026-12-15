/// 화면과 무관한 **순수 계산 함수** 모음.
///
/// 이 파일은 Flutter를 import하지 않는다 — 그래서 위젯을 띄우지 않고도
/// `flutter test test/unit/study_stats_test.dart`로 계산 규칙만 곧바로 검사할 수 있다.
library;

import 'study_session.dart';

/// 하루 목표 시간(분). 이번 범위에서는 고정값이다.
const int kDailyGoalMinutes = 120;

/// 세션 하나에 기록할 수 있는 최소·최대 분.
const int kMinSessionMinutes = 1;
const int kMaxSessionMinutes = 240;

/// 모든 세션의 분 합계.
int totalMinutes(Iterable<StudySession> sessions) {
  var sum = 0;
  for (final session in sessions) {
    sum += session.minutes;
  }
  return sum;
}

/// 특정 과목의 세션만 고른다. `subjectId`가 null이면 전체를 그대로 돌려준다.
List<StudySession> sessionsOfSubject(
  List<StudySession> sessions,
  String? subjectId,
) {
  if (subjectId == null) return List<StudySession>.unmodifiable(sessions);
  return List<StudySession>.unmodifiable(
    sessions.where((session) => session.subjectId == subjectId),
  );
}

/// 과목별 분 합계. 세션이 없는 과목은 결과에 넣지 않는다.
Map<String, int> minutesBySubject(Iterable<StudySession> sessions) {
  final result = <String, int>{};
  for (final session in sessions) {
    result[session.subjectId] =
        (result[session.subjectId] ?? 0) + session.minutes;
  }
  return result;
}

/// 목표까지 남은 분. 이미 넘겼으면 0(음수를 표시하지 않는다).
int remainingMinutes(int goalMinutes, int doneMinutes) {
  final remaining = goalMinutes - doneMinutes;
  return remaining < 0 ? 0 : remaining;
}

/// 목표 대비 달성 비율(0.0~1.0). 목표가 0 이하이면 0으로 본다.
double achievementRatio(int goalMinutes, int doneMinutes) {
  if (goalMinutes <= 0) return 0;
  final ratio = doneMinutes / goalMinutes;
  if (ratio < 0) return 0;
  if (ratio > 1) return 1;
  return ratio;
}

/// 목표 대비 달성률(%). 화면의 `63%` 표시에 쓴다.
int achievementPercent(int goalMinutes, int doneMinutes) =>
    (achievementRatio(goalMinutes, doneMinutes) * 100).round();

/// 분을 `1시간 25분` / `45분` / `0분` 형태로 바꾼다.
String formatMinutes(int minutes) {
  if (minutes < 60) return '$minutes분';
  final hours = minutes ~/ 60;
  final rest = minutes % 60;
  if (rest == 0) return '$hours시간';
  return '$hours시간 $rest분';
}

/// 요일별 분 합계(월=1 … 일=7). `weekday` 값이 1~7 범위 밖이면 무시한다.
Map<int, int> minutesByWeekday(Iterable<StudySession> sessions) {
  final result = <int, int>{1: 0, 2: 0, 3: 0, 4: 0, 5: 0, 6: 0, 7: 0};
  for (final session in sessions) {
    final weekday = session.startedAt.weekday;
    if (weekday < 1 || weekday > 7) continue;
    result[weekday] = result[weekday]! + session.minutes;
  }
  return result;
}

/// `day`와 같은 연·월·일의 세션만 고른다.
List<StudySession> sessionsOn(List<StudySession> sessions, DateTime day) {
  return List<StudySession>.unmodifiable(
    sessions.where(
      (session) =>
          session.startedAt.year == day.year &&
          session.startedAt.month == day.month &&
          session.startedAt.day == day.day,
    ),
  );
}

/// 오늘 하루의 분 합계. `today`와 같은 연·월·일의 세션만 센다.
int totalMinutesOn(List<StudySession> sessions, DateTime today) {
  var sum = 0;
  for (final session in sessions) {
    final at = session.startedAt;
    if (at.year == today.year &&
        at.month == today.month &&
        at.day == today.day) {
      sum += session.minutes;
    }
  }
  return sum;
}

/// 사용자가 입력한 분 문자열을 검사한다. 문제가 없으면 null, 있으면 화면에 보여 줄 문구.
///
/// 규칙: 비어 있으면 안내, 숫자가 아니면 안내, 1~240 밖이면 안내.
String? validateMinutes(String raw) {
  final text = raw.trim();
  if (text.isEmpty) return '분을 입력하세요.';
  final value = int.tryParse(text);
  if (value == null) return '숫자만 입력할 수 있습니다.';
  if (value < kMinSessionMinutes || value > kMaxSessionMinutes) {
    return '$kMinSessionMinutes~$kMaxSessionMinutes 사이의 분을 입력하세요.';
  }
  return null;
}
