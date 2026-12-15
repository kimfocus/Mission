import 'package:flutter/material.dart';

/// 학습 목표 한 건. 제목과 완료 여부만 가진 가장 작은 모델이다.
class StudyGoal {
  StudyGoal(this.title);

  final String title;
  bool isDone = false;

  /// 완료 ↔ 미완료 전환. 화면 갱신은 소유자(`_StudyGoalPageState`)가 setState로 한다.
  void toggle() {
    isDone = !isDone;
  }
}

/// 3주차 실습 앱. 강의에서 제공한 `starter_main.dart`의 구조를 그대로 유지하고
/// `_toggleGoal`의 TODO만 완성했다(추가로 TextField에 1~20자 제한만 걸었다).
class StudyGoalApp extends StatelessWidget {
  const StudyGoalApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.teal,
        useMaterial3: true,
        fontFamily: 'NotoSansKR',
      ),
      home: const StudyGoalPage(),
    );
  }
}

class StudyGoalPage extends StatefulWidget {
  const StudyGoalPage({super.key});

  @override
  State<StudyGoalPage> createState() => _StudyGoalPageState();
}

class _StudyGoalPageState extends State<StudyGoalPage> {
  final _controller = TextEditingController();
  final List<StudyGoal> _goals = [];
  String? _errorText;

  /// AC1·AC2: 앞뒤 공백을 지운 값이 비면 오류를 표시하고 목록을 바꾸지 않는다.
  /// 값이 있으면 목표를 추가하고 오류와 입력란을 비운다. (제공 코드 그대로)
  void _addGoal() {
    final title = _controller.text.trim();

    if (title.isEmpty) {
      setState(() {
        _errorText = '목표를 입력하세요';
      });
      return;
    }

    setState(() {
      _goals.add(StudyGoal(title));
      _errorText = null;
      _controller.clear();
    });
  }

  /// AC3: 선택한 객체에 완료 전환을 요청하고 화면을 갱신한다.
  /// (상태를 화면에서 직접 만들지 않고 `StudyGoal`이 스스로 바꾼다.)
  void _toggleGoal(int index) {
    setState(() {
      _goals[index].toggle();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Week 03 · Study Goal')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              // 범위표의 "1~20자" 제약. `_addGoal`의 판정 로직은 바꾸지 않는다.
              maxLength: 20,
              decoration: InputDecoration(
                labelText: '오늘의 학습 목표',
                errorText: _errorText,
                border: const OutlineInputBorder(),
              ),
              onSubmitted: (_) => _addGoal(),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: _addGoal,
                child: const Text('추가'),
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: _goals.isEmpty
                  ? const Center(child: Text('등록된 학습 목표가 없습니다.'))
                  : ListView.builder(
                      itemCount: _goals.length,
                      itemBuilder: (context, index) {
                        final goal = _goals[index];
                        return CheckboxListTile(
                          value: goal.isDone,
                          onChanged: (_) => _toggleGoal(index),
                          title: Text(goal.title),
                          subtitle: Text(goal.isDone ? '완료' : '미완료'),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
