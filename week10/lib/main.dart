import 'package:flutter/material.dart';

import 'models/study_session.dart';
import 'screens/today_screen.dart';
import 'theme/focus_style.dart';

void main() => runApp(const FocusLogApp());

/// 집중로그 — 과목별 공부 시간을 기록하고 오늘 목표 대비 달성률을 확인하는 앱.
class FocusLogApp extends StatelessWidget {
  const FocusLogApp({super.key, this.initialSessions, this.now});

  /// 테스트에서 시작 기록과 '오늘'을 고정하기 위한 통로. 앱에서는 둘 다 비운다.
  final List<StudySession>? initialSessions;
  final DateTime? now;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '집중로그',
      debugShowCheckedModeBanner: false,
      theme: buildFocusTheme(),
      home: TodayScreen(initialSessions: initialSessions, now: now),
    );
  }
}
