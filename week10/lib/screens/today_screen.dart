import 'package:flutter/material.dart';

import '../models/study_session.dart';
import '../models/study_stats.dart';
import '../models/subjects.dart';
import '../theme/focus_style.dart';
import '../widgets/session_tile.dart';
import '../widgets/summary_card.dart';
import '../widgets/weekly_bars.dart';
import 'timer_screen.dart';

/// 오늘 화면. 이 앱의 첫 화면이자 유일한 상태 소유자다.
///
/// 소유하는 원본 상태: 오늘의 세션 목록, 현재 과목 필터.
/// 계산값(총 시간·달성률·남은 시간)은 `study_stats.dart`의 순수 함수로 매번 다시 구한다.
class TodayScreen extends StatefulWidget {
  const TodayScreen({super.key, this.initialSessions, this.now});

  /// 테스트에서 시작 상태를 고정할 때만 넘긴다. 앱에서는 비워 두고 예시 기록을 쓴다.
  final List<StudySession>? initialSessions;

  /// 테스트에서 '오늘'을 고정할 때만 넘긴다. 앱에서는 비워 두고 실제 현재 시각을 쓴다.
  final DateTime? now;

  @override
  State<TodayScreen> createState() => _TodayScreenState();
}

class _TodayScreenState extends State<TodayScreen> {
  late final DateTime _now = widget.now ?? DateTime.now();

  late final List<StudySession> _sessions =
      List<StudySession>.of(widget.initialSessions ?? _exampleSessions(_now));

  /// null이면 '전체'.
  String? _filterSubjectId;

  /// 예시 기록: 오늘 3건(75분) + 지난 이틀 3건. 주간 막대가 비어 보이지 않게 한다.
  static List<StudySession> _exampleSessions(DateTime now) {
    DateTime at(int daysAgo, int hour, int minute) => DateTime(
          now.year,
          now.month,
          now.day - daysAgo,
          hour,
          minute,
        );
    return [
      StudySession(
        subjectId: 'data-structure',
        minutes: 45,
        memo: '해시 테이블 정리',
        startedAt: at(0, 9, 20),
      ),
      StudySession(
        subjectId: 'algorithm',
        minutes: 20,
        memo: '정렬 문제 2개',
        startedAt: at(0, 11, 5),
      ),
      StudySession(
        subjectId: 'english',
        minutes: 10,
        memo: '기사 한 편 읽기',
        startedAt: at(0, 13, 30),
      ),
      StudySession(
        subjectId: 'data-structure',
        minutes: 60,
        memo: '연결 리스트 복습',
        startedAt: at(1, 20, 10),
      ),
      StudySession(
        subjectId: 'english',
        minutes: 15,
        memo: '단어 50개',
        startedAt: at(1, 21, 0),
      ),
      StudySession(
        subjectId: 'flutter',
        minutes: 30,
        memo: '위젯 조합 연습',
        startedAt: at(2, 15, 0),
      ),
    ];
  }

  /// 오늘 화면의 목록·요약은 **오늘 세션만** 다룬다(PRD R1·R2).
  List<StudySession> get _todaySessions => sessionsOn(_sessions, _now);

  List<StudySession> get _visibleSessions =>
      sessionsOfSubject(_todaySessions, _filterSubjectId);

  void _addSession(StudySession session) {
    setState(() {
      _sessions.add(session);
    });
  }

  /// 분을 직접 입력해 기록을 추가한다. 1~240분 규칙은 순수 함수 `validateMinutes`가 검사한다.
  Future<void> _openAddDialog() async {
    final created = await showDialog<StudySession>(
      context: context,
      builder: (_) => _AddSessionDialog(
        initialSubjectId: _filterSubjectId ?? kSubjects.first.id,
      ),
    );
    if (created != null) _addSession(created);
  }

  Future<void> _openTimer() async {
    final saved = await Navigator.of(context).push<StudySession>(
      MaterialPageRoute<StudySession>(
        builder: (_) => TimerScreen(
          initialSubjectId: _filterSubjectId ?? kSubjects.first.id,
        ),
      ),
    );
    if (saved != null) _addSession(saved);
  }

  @override
  Widget build(BuildContext context) {
    final visible = _visibleSessions;
    return Scaffold(
      appBar: AppBar(
        title: const Text('집중로그'),
        actions: [
          IconButton(
            key: const Key('open-add'),
            tooltip: '기록 추가',
            onPressed: _openAddDialog,
            icon: const Icon(Icons.edit_note),
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 10),
            child: SummaryCard(
              sessions: _todaySessions,
              goalMinutes: kDailyGoalMinutes,
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
            child: WeeklyBars(sessions: _sessions, today: _now),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _filterChip(
                  key: const Key('chip-all'),
                  label: '전체',
                  selected: _filterSubjectId == null,
                  onSelected: () => setState(() => _filterSubjectId = null),
                ),
                for (final subject in kSubjects)
                  _filterChip(
                    key: Key('chip-${subject.id}'),
                    label: subject.name,
                    selected: _filterSubjectId == subject.id,
                    onSelected: () =>
                        setState(() => _filterSubjectId = subject.id),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 6),
          Expanded(
            child: visible.isEmpty
                ? Center(
                    child: Text(
                      _todaySessions.isEmpty
                          ? '오늘 기록이 없습니다. 타이머를 시작하거나 기록을 추가하세요.'
                          : '이 과목의 기록이 없습니다.',
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 13, color: kMuted),
                    ),
                  )
                : ListView.separated(
                    key: const Key('session-list'),
                    padding: const EdgeInsets.fromLTRB(16, 6, 16, 16),
                    itemCount: visible.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 8),
                    itemBuilder: (context, index) =>
                        SessionTile(session: visible[index]),
                  ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
              child: FilledButton.icon(
                key: const Key('start-focus'),
                onPressed: _openTimer,
                icon: const Icon(Icons.play_arrow),
                label: const Text('집중 시작'),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _filterChip({
    required Key key,
    required String label,
    required bool selected,
    required VoidCallback onSelected,
  }) {
    return ChoiceChip(
      key: key,
      label: Text(label),
      selected: selected,
      visualDensity: VisualDensity.compact,
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      onSelected: (_) => onSelected(),
    );
  }
}

/// 기록 추가 대화상자. 입력 컨트롤러를 스스로 소유하고 `dispose`에서 정리한다.
///
/// (부모 화면이 컨트롤러를 만들고 대화상자가 닫히는 애니메이션 중에 정리하면
///  아직 화면에 남은 `InputDecorator`가 정리된 컨트롤러를 참조해 테스트에서 예외가 났다.
///  그래서 컨트롤러의 수명을 대화상자 위젯에 맡긴다.)
class _AddSessionDialog extends StatefulWidget {
  const _AddSessionDialog({required this.initialSubjectId});

  final String initialSubjectId;

  @override
  State<_AddSessionDialog> createState() => _AddSessionDialogState();
}

class _AddSessionDialogState extends State<_AddSessionDialog> {
  final _minutesController = TextEditingController();
  final _memoController = TextEditingController();
  late String _subjectId = widget.initialSubjectId;
  String? _errorText;

  @override
  void dispose() {
    _minutesController.dispose();
    _memoController.dispose();
    super.dispose();
  }

  void _submit() {
    final message = validateMinutes(_minutesController.text);
    if (message != null) {
      setState(() => _errorText = message);
      return;
    }
    Navigator.of(context).pop(
      StudySession(
        subjectId: _subjectId,
        minutes: int.parse(_minutesController.text.trim()),
        memo: _memoController.text.trim(),
        startedAt: DateTime.now(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      scrollable: true,
      title: const Text('기록 추가'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          DropdownButtonFormField<String>(
            key: const Key('subject-field'),
            value: _subjectId,
            decoration: const InputDecoration(
              labelText: '과목',
              border: OutlineInputBorder(),
            ),
            items: [
              for (final subject in kSubjects)
                DropdownMenuItem<String>(
                  value: subject.id,
                  child: Text(subject.name),
                ),
            ],
            onChanged: (value) {
              if (value == null) return;
              setState(() => _subjectId = value);
            },
          ),
          const SizedBox(height: 12),
          TextField(
            key: const Key('minutes-field'),
            controller: _minutesController,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              labelText: '분 (1~240)',
              errorText: _errorText,
              border: const OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            key: const Key('memo-field'),
            controller: _memoController,
            decoration: const InputDecoration(
              labelText: '무엇을 공부했나요? (선택)',
              border: OutlineInputBorder(),
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          key: const Key('add-cancel'),
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('취소'),
        ),
        FilledButton(
          key: const Key('add-confirm'),
          onPressed: _submit,
          child: const Text('추가'),
        ),
      ],
    );
  }
}
