import 'dart:async';

import 'package:flutter/material.dart';

import '../models/study_session.dart';
import '../models/subjects.dart';
import '../theme/focus_style.dart';

/// 집중 타이머 화면. 과목을 고르고 시작/일시정지한 뒤, 1분 이상이면 기록으로 남긴다.
///
/// 이 화면은 자기 상태(선택 과목, 경과 초, 실행 여부)만 소유하고,
/// 기록은 `Navigator.pop`의 결과로 오늘 화면에 넘긴다.
class TimerScreen extends StatefulWidget {
  const TimerScreen({super.key, required this.initialSubjectId});

  final String initialSubjectId;

  @override
  State<TimerScreen> createState() => _TimerScreenState();
}

class _TimerScreenState extends State<TimerScreen> {
  late String _subjectId = widget.initialSubjectId;
  int _elapsedSeconds = 0;
  bool _running = false;
  Timer? _ticker;

  void _toggle() {
    setState(() {
      _running = !_running;
    });
    if (_running) {
      _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
        setState(() => _elapsedSeconds += 1);
      });
    } else {
      _ticker?.cancel();
      _ticker = null;
    }
  }

  void _finish() {
    _ticker?.cancel();
    _ticker = null;
    final minutes = _elapsedSeconds ~/ 60;
    if (minutes < 1) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('1분 이상 측정해야 기록할 수 있습니다.')),
      );
      return;
    }
    Navigator.of(context).pop(
      StudySession(
        subjectId: _subjectId,
        minutes: minutes,
        memo: '집중 타이머',
        startedAt: DateTime.now(),
      ),
    );
  }

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }

  String get _clockText {
    final minutes = (_elapsedSeconds ~/ 60).toString().padLeft(2, '0');
    final seconds = (_elapsedSeconds % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  @override
  Widget build(BuildContext context) {
    final subject = subjectById(_subjectId);
    return Scaffold(
      appBar: AppBar(title: const Text('집중 타이머')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final item in kSubjects)
                  ChoiceChip(
                    key: Key('timer-subject-${item.id}'),
                    label: Text(item.name),
                    selected: _subjectId == item.id,
                    onSelected: (_) {
                      if (_running) return; // 측정 중에는 과목을 바꾸지 않는다
                      setState(() => _subjectId = item.id);
                    },
                  ),
              ],
            ),
            const Spacer(),
            Icon(subject.icon, size: 40, color: subject.color),
            const SizedBox(height: 12),
            Text(
              _clockText,
              key: const Key('timer-text'),
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 56,
                fontWeight: FontWeight.w700,
                color: kInk,
                height: 1.1,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              _running ? '${subject.name} 집중 중' : '${subject.name} · 준비됨',
              key: const Key('timer-state'),
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 13, color: kMuted),
            ),
            const Spacer(),
            FilledButton.icon(
              key: const Key('timer-toggle'),
              onPressed: _toggle,
              icon: Icon(_running ? Icons.pause : Icons.play_arrow),
              label: Text(_running ? '일시정지' : '시작'),
            ),
            const SizedBox(height: 8),
            OutlinedButton(
              key: const Key('timer-finish'),
              onPressed: _finish,
              child: const Text('기록하고 닫기'),
            ),
          ],
        ),
      ),
    );
  }
}
