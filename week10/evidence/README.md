# evidence/ — 10주차 집중로그 증거

모든 화면 PNG는 `flutter test --update-goldens test/golden_test.dart`가 실제 앱 위젯을 360×667 @3x로 렌더해 만든 **위젯 테스트 렌더링 캡처**다. '오늘'은 2026-12-15(화)로 고정해 캡처가 날짜에 흔들리지 않게 했다. **에뮬레이터·실기기 화면 캡처가 아니다**(이 환경에는 디스플레이·Android SDK가 없다).

| 파일 | 보여 주는 것 | AC |
|---|---|---|
| `ac1_today.png` | 첫 화면 — 오늘 `1시간 15분` · `63%` · `남은 45분` · 주간 막대(`3시간`) · 기록 3건 · 필터 칩 5개 | AC1·AC8 |
| `ac2_added.png` | 45분 추가 뒤 — `2시간` · `100%` · `남은 0분` · 기록 4건 | AC2 |
| `ac3_validation.png` | 빈 값으로 추가를 누른 화면 — `분을 입력하세요.`(저장 안 됨) | AC3 |
| `ac4_filter.png` | `자료구조` 필터 — 목록 1건, 요약은 오늘 전체 그대로 | AC4 |
| `ac5_timer.png` | 타이머 화면 — `알고리즘` · `02:30` 측정 중 · `일시정지` | AC5 |
| `ac6_after_save.png` | 기록하고 닫은 뒤 — `1시간 17분` · `64%` · 기록 4건 | AC5 |
| `ac7_empty.png` | 기록이 없는 날 — `0분` · `0%` · `남은 2시간` · 빈 상태 안내 | AC7 |
| `analyze.txt` (+`-exit.txt`) | `flutter analyze` 원문 / 종료 코드 0 | 정적 분석 |
| `test_all.txt` (+`-exit.txt`) | `flutter test` 전체 원문(**30건 통과**) / 종료 코드 0 | AC 근거 |
| `test_unit.txt` (+`-exit.txt`) | 단위 테스트만 실행(**18건 통과**) / 종료 코드 0 | 순수 함수 규칙 |
| `test_ac2_add.txt` (+`-exit.txt`) | 사례 지정 실행(AC2 1건) / 종료 코드 0 | 13주차 적용 사례 |
| `golden-update.txt` (+`-exit.txt`) | 캡처 생성 로그 / 종료 코드 0 | 캡처 절차 |
| `format.txt` (+`-exit.txt`) | `dart format lib test` / 종료 코드 0 | 형식 검사 |
| `pub-get.txt` (+`-exit.txt`) | `flutter pub get` / 종료 코드 0 | 재현 절차 |

- 로그의 경로는 작업 컨테이너 기준(`/workspace/gwaje/week10/...`)이며, 개인 PC의 사용자 이름·토큰·비밀번호는 들어 있지 않다.
