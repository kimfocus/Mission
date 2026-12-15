import 'package:flutter/material.dart';

void main() => runApp(const Week04App());

/// 4주차 과제 — 보여 주기·배치·동작 위젯을 조합한 모바일 화면 1개.
///
/// 화면 구성
///   Scaffold / AppBar  : 화면의 큰 틀과 제목
///   Column             : 요약 카드 → 버튼 → 목록의 세로 배치
///   Row                : 요약 카드 안의 (아이콘 · 제목 · 시간)
///   Text / Icon        : 글자와 아이콘 표시
///   ListView.builder   : 오늘의 공부 항목 목록(스크롤)
///   FilledButton       : 집중 시작/일시정지 동작 → 화면 상태 변화
class Week04App extends StatelessWidget {
  const Week04App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: '4주차 위젯 화면',
      theme: ThemeData(
        colorSchemeSeed: const Color(0xFF2F6B5E),
        useMaterial3: true,
        fontFamily: 'NotoSansKR',
      ),
      home: const StudyBoardPage(),
    );
  }
}

/// 오늘의 공부 항목 한 건.
class StudyItem {
  const StudyItem({
    required this.subject,
    required this.task,
    required this.minutes,
    required this.icon,
  });

  final String subject;
  final String task;
  final int minutes;
  final IconData icon;
}

class StudyBoardPage extends StatefulWidget {
  const StudyBoardPage({super.key});

  @override
  State<StudyBoardPage> createState() => _StudyBoardPageState();
}

class _StudyBoardPageState extends State<StudyBoardPage> {
  static const List<StudyItem> _items = [
    StudyItem(
      subject: '자료구조',
      task: '해시 테이블 정리',
      minutes: 45,
      icon: Icons.account_tree_outlined,
    ),
    StudyItem(
      subject: '알고리즘',
      task: '정렬 문제 3개 풀기',
      minutes: 30,
      icon: Icons.insights_outlined,
    ),
    StudyItem(
      subject: '플러터',
      task: '위젯 조합 화면 만들기',
      minutes: 60,
      icon: Icons.widgets_outlined,
    ),
    StudyItem(
      subject: '영어',
      task: '기사 한 편 읽기',
      minutes: 20,
      icon: Icons.menu_book_outlined,
    ),
    StudyItem(
      subject: '데이터베이스',
      task: 'SQL 조인 복습',
      minutes: 40,
      icon: Icons.storage_outlined,
    ),
    StudyItem(
      subject: '네트워크',
      task: 'TCP 흐름 정리',
      minutes: 25,
      icon: Icons.router_outlined,
    ),
    StudyItem(
      subject: '운영체제',
      task: '프로세스 스케줄링 요약',
      minutes: 35,
      icon: Icons.memory_outlined,
    ),
  ];

  /// 버튼으로 바뀌는 화면 상태. 이 화면의 유일한 원본 상태다.
  bool _isFocusing = false;

  void _toggleFocus() {
    setState(() {
      _isFocusing = !_isFocusing;
    });
  }

  int get _totalMinutes => _items.fold(0, (sum, item) => sum + item.minutes);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('오늘의 스터디 보드'),
        actions: [
          IconButton(
            tooltip: '새로 고침',
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('오늘 계획은 그대로입니다.')),
              );
            },
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // 요약 카드: Row 안에 아이콘·글자·시간을 가로로 배치한다.
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Icon(
                      _isFocusing
                          ? Icons.local_fire_department
                          : Icons.timer_outlined,
                      color: _isFocusing
                          ? theme.colorScheme.error
                          : theme.colorScheme.primary,
                      size: 32,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _isFocusing ? '집중 중' : '집중 전',
                            key: const Key('focus-state'),
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            '항목 ${_items.length}개 · 계획 $_totalMinutes분',
                            style: theme.textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.chevron_right),
                  ],
                ),
              ),
            ),
          ),
          // 동작 버튼: 누르면 위 카드의 상태와 버튼 문구가 함께 바뀐다.
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: FilledButton.icon(
              key: const Key('focus-button'),
              onPressed: _toggleFocus,
              icon: Icon(_isFocusing ? Icons.pause : Icons.play_arrow),
              label: Text(_isFocusing ? '일시정지' : '집중 시작'),
            ),
          ),
          const SizedBox(height: 8),
          // 목록: 항목이 화면보다 많으면 ListView가 세로로 스크롤된다.
          Expanded(
            child: ListView.builder(
              key: const Key('study-list'),
              padding: const EdgeInsets.all(16),
              itemCount: _items.length,
              itemBuilder: (context, index) {
                final item = _items[index];
                return Card(
                  child: ListTile(
                    leading: Icon(item.icon),
                    title: Text(item.subject),
                    subtitle: Text(item.task),
                    trailing: Text('${item.minutes}분'),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
