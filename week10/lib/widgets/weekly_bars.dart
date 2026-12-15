import 'package:flutter/material.dart';

import '../models/study_session.dart';
import '../models/study_stats.dart';
import '../theme/focus_style.dart';

/// 이번 주(월~일) 요일별 공부 시간을 막대로 보여 주는 카드.
///
/// 값은 `minutesByWeekday`(순수 함수)에서 온다. 이 위젯은 원본 상태를 갖지 않는다.
/// `today`는 오늘 요일 막대를 강조하는 데만 쓴다(테스트에서는 고정 날짜를 넘긴다).
class WeeklyBars extends StatelessWidget {
  const WeeklyBars({super.key, required this.sessions, required this.today});

  final List<StudySession> sessions;
  final DateTime today;

  static const List<String> _labels = ['월', '화', '수', '목', '금', '토', '일'];

  @override
  Widget build(BuildContext context) {
    final totals = minutesByWeekday(sessions);
    final weekTotal = totals.values.fold<int>(0, (sum, value) => sum + value);
    var maxMinutes = 0;
    for (final value in totals.values) {
      if (value > maxMinutes) maxMinutes = value;
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 10, 14, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Text(
                  '이번 주',
                  style: TextStyle(fontSize: 12, color: kMuted),
                ),
                const Spacer(),
                Text(
                  formatMinutes(weekTotal),
                  key: const Key('weekly-total'),
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: kInk,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            SizedBox(
              height: 44,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  for (var weekday = 1; weekday <= 7; weekday++)
                    Expanded(
                      child: _bar(
                        weekday: weekday,
                        minutes: totals[weekday] ?? 0,
                        maxMinutes: maxMinutes,
                        isToday: today.weekday == weekday,
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _bar({
    required int weekday,
    required int minutes,
    required int maxMinutes,
    required bool isToday,
  }) {
    // 가장 긴 요일을 20px로 두고 나머지는 비율로 줄인다. 0분은 2px 실선으로 남긴다.
    final height = maxMinutes <= 0
        ? 2.0
        : (2 + (minutes / maxMinutes) * 18).clamp(2.0, 20.0);
    return Column(
      key: Key('week-bar-$weekday'),
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Container(
          height: height,
          margin: const EdgeInsets.symmetric(horizontal: 4),
          decoration: BoxDecoration(
            color: isToday ? kAccent : const Color(0xFFC9D6CF),
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          _labels[weekday - 1],
          style: TextStyle(
            fontSize: 10,
            color: isToday ? kAccent : kMuted,
            fontWeight: isToday ? FontWeight.w700 : FontWeight.w400,
          ),
        ),
      ],
    );
  }
}
