import 'package:flutter/material.dart';

import 'screens/today_screen.dart';
import 'theme/focus_style.dart';

void main() => runApp(const FocusLogApp());

/// 집중로그 — 과목별 공부 시간을 기록하고 오늘 목표 대비 달성률을 확인하는 앱.
class FocusLogApp extends StatelessWidget {
  const FocusLogApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '집중로그',
      debugShowCheckedModeBanner: false,
      theme: buildFocusTheme(),
      home: const TodayScreen(),
    );
  }
}
