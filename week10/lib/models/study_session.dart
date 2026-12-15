/// 학습 세션 한 건. 이 앱이 다루는 유일한 기록 단위다.
///
/// 화면에서 직접 만들지 않고, 세션을 추가하는 쪽(오늘 화면·타이머 화면)이 값을 채운다.
class StudySession {
  const StudySession({
    required this.subjectId,
    required this.minutes,
    required this.memo,
    required this.startedAt,
  });

  /// 과목 id(`lib/models/subjects.dart`의 `Subject.id`).
  final String subjectId;

  /// 이 세션의 학습 시간(분). 1 이상.
  final int minutes;

  /// 무슨 공부를 했는지 한 줄 메모. 비어 있을 수 있다.
  final String memo;

  /// 세션을 시작한 시각. 목록 정렬과 표시에 쓴다.
  final DateTime startedAt;

  @override
  String toString() =>
      'StudySession($subjectId, $minutes분, "$memo", ${startedAt.toIso8601String()})';
}
