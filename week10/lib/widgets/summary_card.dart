import 'package:flutter/material.dart';

import '../models/study_stats.dart';
import '../models/study_session.dart';
import '../theme/focus_style.dart';

/// 오늘 총 공부 시간과 목표 달성률을 보여 주는 요약 카드.
///
/// 이 위젯은 값을 **계산해서 받기만** 한다(원본 상태를 갖지 않는다).
/// 숫자는 모두 `study_stats.dart`의 순수 함수에서 온다.
class SummaryCard extends StatelessWidget {
  const SummaryCard({
    super.key,
    required this.sessions,
    required this.goalMinutes,
  });

  final List<StudySession> sessions;
  final int goalMinutes;

  @override
  Widget build(BuildContext context) {
    final done = totalMinutes(sessions);
    final percent = achievementPercent(goalMinutes, done);
    final remaining = remainingMinutes(goalMinutes, done);
    final ratio = achievementRatio(goalMinutes, done);

    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.timer_outlined, size: 18, color: kAccent),
                const SizedBox(width: 6),
                const Text(
                  '오늘 총 공부',
                  style: TextStyle(fontSize: 13, color: kMuted),
                ),
                const Spacer(),
                Text(
                  '$percent%',
                  key: const Key('percent'),
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: kAccent,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              formatMinutes(done),
              key: const Key('total'),
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w700,
                color: kInk,
                height: 1.2,
              ),
            ),
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: LinearProgressIndicator(
                value: ratio,
                minHeight: 8,
                backgroundColor: const Color(0xFFE7ECE8),
                valueColor: const AlwaysStoppedAnimation<Color>(kAccent),
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Text(
                  '목표 ${formatMinutes(goalMinutes)}',
                  key: const Key('goal'),
                  style: const TextStyle(fontSize: 12, color: kMuted),
                ),
                const Spacer(),
                Text(
                  '남은 ${formatMinutes(remaining)}',
                  key: const Key('remaining'),
                  style: const TextStyle(fontSize: 12, color: kMuted),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
