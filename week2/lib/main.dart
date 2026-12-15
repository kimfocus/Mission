import 'package:flutter/material.dart';

void main() => runApp(const FirstRunApp());

/// 2주차 첫 실행 앱.
/// 기본 카운터 대신, 화면에 내가 바꾼 문구(학번·이름)와 실행 정보를 보여 준다.
class FirstRunApp extends StatelessWidget {
  const FirstRunApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: '2주차 첫 실행',
      theme: ThemeData(
        colorSchemeSeed: const Color(0xFF2F6B5E),
        useMaterial3: true,
        fontFamily: 'NotoSansKR',
      ),
      home: const FirstRunPage(),
    );
  }
}

class FirstRunPage extends StatelessWidget {
  const FirstRunPage({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: const Text('2주차 · 첫 Flutter 실행')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.flutter_dash,
                size: 72,
                color: Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(height: 20),
              Text('안녕하세요, Flutter!', style: textTheme.headlineSmall),
              const SizedBox(height: 8),
              const Text('2023136045 김문영'),
              const SizedBox(height: 24),
              Text(
                'project: week2_first_app',
                style: textTheme.bodySmall,
              ),
              Text(
                'run: 2026-12-15 · Linux x64 컨테이너',
                style: textTheme.bodySmall,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
