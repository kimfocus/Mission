# IMPLEMENTATION — 집중로그 구현 현황

- 최종 갱신: 2026-12-15 (13주차) · 작성: 김문영 (2023136045)
- 기준 문서: [`docs/PRD.md`](docs/PRD.md) (요구 R1~R10, AC1~AC8)
- 상태 값: `미구현` / `구현·미검증` / `확인 완료` / `실패` / `미실행`
- 검사 환경: Flutter 3.24.5 / Dart 3.5.4 · Linux x86_64 컨테이너 · **기기·에뮬레이터 없음**

## 1. 요구사항 상태

| ID | 요구 (PRD) | 상태 | 코드 위치 | 확인 근거 |
|---|---|---|---|---|
| R1 | 오늘 요약(총 시간·목표 대비 %·남은 시간·막대) | **확인 완료** | `widgets/summary_card.dart`, `models/study_stats.dart` | AC1·AC2·AC7, `evidence/ac1_today.png` |
| R2 | 과목별 기록 목록 | **확인 완료** | `screens/today_screen.dart`, `widgets/session_tile.dart` | AC1·AC2, `evidence/ac1_today.png` |
| R3 | 분 직접 추가 + 1~240 검증 | **확인 완료** | `screens/today_screen.dart`(`_AddSessionDialog`), `models/study_stats.dart`(`validateMinutes`) | AC2·AC3, `evidence/ac3_validation.png` |
| R4 | 과목 필터 | **확인 완료** | `screens/today_screen.dart`(칩 `Wrap`) | AC4, `evidence/ac4_filter.png` |
| R5 | 집중 타이머(시작·일시정지·기록, 1분 미만 미기록) | **확인 완료** | `screens/timer_screen.dart` | AC5·AC6, `evidence/ac5_timer.png` |
| R6 | 주간 요약(요일별 막대) | **확인 완료**(12주차 구현) | `widgets/weekly_bars.dart`, `models/study_stats.dart`(`minutesByWeekday`) | AC8, `evidence/ac1_today.png` |
| R7 | 기록 삭제·수정 | **미구현**(범위 제외) | — | — |
| R8 | 과목 추가·이름 변경 | **미구현**(범위 제외) | — | — |
| R9 | 앱 재시작 후 저장 | **미구현**(범위 제외) | — | — |
| R10 | 로그인·서버·알림 | **미구현**(범위 제외) | — | — |

## 2. 인수 조건 상태

| AC | 내용(요약) | 상태 | 확인 방법 | 근거 |
|---|---|---|---|---|
| AC1 | 첫 화면 1시간 15분·63%·남은 45분·3건 | **확인 완료** | 위젯 테스트 | `test/widget_test.dart` AC1 |
| AC2 | 45분 추가 → 2시간·100%·0분·4건 | **확인 완료** | 위젯 테스트 | AC2 |
| AC3 | 빈 값/0/241 → 저장 안 됨 + 안내 | **확인 완료** | 위젯 테스트 | AC3 |
| AC4 | 과목 필터 → 목록 1건, 요약 유지 | **확인 완료** | 위젯 테스트 | AC4 |
| AC5 | 타이머 150초 → 1시간 17분·64%·4건 | **확인 완료** | 위젯 테스트 | AC5 |
| AC6 | 타이머 30초 → 저장 안 됨 + 안내 | **확인 완료** | 위젯 테스트 | AC6 |
| AC7 | 기록 없는 날 → 0분·0%·남은 2시간·안내 | **확인 완료**(12주차) | 위젯 테스트 + 캡처 | AC7, `evidence/ac7_empty.png` |
| AC8 | 주간 막대 → 이번 주 3시간, 요일 7칸 | **확인 완료**(12주차) | 위젯 테스트 + 캡처 | AC8, `evidence/ac1_today.png` |

## 3. 검사 명령과 실제 결과 (2026-12-15)

| 명령 | 결과 | 종료 코드 | 로그 |
|---|---|---|---|
| `dart format lib test` | 14개 파일, 변경 0 | 0 | `evidence/format.txt` |
| `flutter analyze` | `No issues found!` | 0 | `evidence/analyze.txt` |
| `flutter test --concurrency=1` | **30건 통과**(단위 18 + 위젯 8 + 캡처 4) | 0 | `evidence/test_all.txt` |
| `flutter test --concurrency=1 test/unit/study_stats_test.dart` | **18건 통과** | 0 | `evidence/test_unit.txt` |
| `flutter test --update-goldens test/golden_test.dart` | 캡처 7장 생성 | 0 | `evidence/golden-update.txt` |
| `flutter run` (기기·에뮬레이터) | **미실행** — Android SDK·디스플레이·Chrome 없음 | — | — |

## 4. 이번(12주차)에 바꾼 것

| 파일 | 변경 | 이유 |
|---|---|---|
| `lib/models/study_stats.dart` | `sessionsOn()` 추가 | "오늘" 집계를 명확히 하기 위해(PRD R1) |
| `lib/screens/today_screen.dart` | `now` 주입, 오늘 세션만 목록·요약에 사용, 주간 카드 배치, 빈 상태 문구 분리 | R1·R6·AC7 |
| `lib/widgets/weekly_bars.dart` | 신규 — 요일별 막대 카드 | R6(보류 → 포함) |
| `lib/main.dart` | `initialSessions`·`now` 통로 추가 | 날짜·시작 상태를 고정해 테스트·캡처가 흔들리지 않게 |
| `test/` | AC7·AC8 테스트 추가, 키 기반 단언으로 전환, `now` 고정 | 같은 문자열이 두 곳에 나와 텍스트 세기가 깨졌기 때문 |
| `test/unit/study_stats_test.dart` | 신규 18건(13주차) — 순수 함수 규칙을 AAA 주석으로 고정 | 13주차 과제(테스트 범위·AAA 적용) |
| `AGENTS.md`, `.agents/skills/prd-check/SKILL.md` | 신규 — 정책·스킬 | 12주차 과제(정책과 스킬) |

## 5. 남은 문제 · 다음 작업

| 항목 | 상태 | 다음 작업 |
|---|---|---|
| 기기·에뮬레이터에서 손으로 확인 | **미실행** | 개인 PC에서 `flutter run`, AC1~AC8 순서 재현 |
| 백그라운드 타이머 | **미해결(한계)** | `WidgetsBindingObserver` + 시작/종료 시각 차이 방식 검토(15주차 전 결정) |
| 목표 시간 변경 | **미정** | PRD 5장 '미정' |
| 주간 막대의 주 경계 | **미검증** | `minutesByWeekday`는 요일만 보므로 '지난주' 세션이 섞일 수 있다. 13주차 단위 테스트에서 이 한계를 명시하고, 필요하면 `weekStart` 필터를 추가 |
