# evidence/ — 5주차 증거 파일

모든 화면 PNG는 **위젯 테스트 렌더링 캡처**다(에뮬레이터·실기기 캡처가 아니다).

| 파일 | 만든 방법 | 보여 주는 것 |
|---|---|---|
| `ac1-initial.png` | `flutter test --update-goldens test/golden_test.dart` | 실행 직후 — 두 항목, `남은 할 일: 2`, 버튼 `완료`, 빈 동그라미 |
| `ac2-done.png` | 같은 테스트(첫 항목 탭 뒤) | `남은 할 일: 1`, 버튼 `취소`, 체크 아이콘, 제목 취소선 |
| `ac2-undone.png` | 같은 테스트(같은 항목 재탭 뒤) | `남은 할 일: 2`로 원복, 버튼 `완료`, 빈 동그라미 |
| `analyze.txt` / `analyze-exit.txt` | `flutter analyze` | `No issues found!` / 종료 코드 `0` |
| `test.txt` / `test-exit.txt` | `flutter test --concurrency=1` | 4개 통과 / 종료 코드 `0` |
| `golden-update.txt` / `golden-update-exit.txt` | `flutter test --update-goldens test/golden_test.dart` | 캡처 생성 로그 / 종료 코드 `0` |
