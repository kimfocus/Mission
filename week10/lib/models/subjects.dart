/// 앱이 쓰는 과목 목록. 이번 범위에서는 사용자가 과목을 추가·삭제할 수 없다(고정 4과목).
library;

import 'package:flutter/material.dart';

class Subject {
  const Subject({
    required this.id,
    required this.name,
    required this.icon,
    required this.color,
  });

  /// 화면·데이터에서 쓰는 고정 식별자.
  final String id;

  /// 사용자에게 보이는 과목 이름.
  final String name;

  final IconData icon;
  final Color color;
}

const List<Subject> kSubjects = [
  Subject(
    id: 'data-structure',
    name: '자료구조',
    icon: Icons.account_tree_outlined,
    color: Color(0xFF2F6B5E),
  ),
  Subject(
    id: 'algorithm',
    name: '알고리즘',
    icon: Icons.insights_outlined,
    color: Color(0xFF3A6EA5),
  ),
  Subject(
    id: 'flutter',
    name: '플러터',
    icon: Icons.widgets_outlined,
    color: Color(0xFF7A5AA8),
  ),
  Subject(
    id: 'english',
    name: '영어',
    icon: Icons.menu_book_outlined,
    color: Color(0xFFA8623A),
  ),
];

/// id로 과목을 찾는다. 알 수 없는 id면 첫 과목을 돌려주어 화면이 비지 않게 한다.
Subject subjectById(String id) {
  for (final subject in kSubjects) {
    if (subject.id == id) return subject;
  }
  return kSubjects.first;
}
