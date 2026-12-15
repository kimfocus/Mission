import 'package:flutter/material.dart';

import '../models/study_session.dart';
import '../models/subjects.dart';
import '../theme/focus_style.dart';

/// 기록 한 건을 보여 주는 카드. 과목 색 점 · 과목 이름 · 메모 · 분.
class SessionTile extends StatelessWidget {
  const SessionTile({super.key, required this.session});

  final StudySession session;

  @override
  Widget build(BuildContext context) {
    final subject = subjectById(session.subjectId);
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        child: Row(
          children: [
            Container(
              width: 10,
              height: 10,
              decoration:
                  BoxDecoration(color: subject.color, shape: BoxShape.circle),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    subject.name,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: kInk,
                    ),
                  ),
                  if (session.memo.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 2),
                      child: Text(
                        session.memo,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 12, color: kMuted),
                      ),
                    ),
                ],
              ),
            ),
            Text(
              '${session.minutes}분',
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: kInk,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
