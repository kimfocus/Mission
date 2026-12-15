# 📝 Week 10 — PRD와 개인 앱 첫 화면 (집중로그)

- **제출자:** 김문영 (2023136045) · [@kimfocus](https://github.com/kimfocus)
- **저장소:** https://github.com/kimfocus/Mission (`week10/`)
- **앱:** **집중로그 (FocusLog)** — 과목별 공부 시간을 기록하고 오늘 목표 대비 진행률을 한 화면에서 보는 앱
- **확인 환경:** Flutter 3.24.5 / Dart 3.5.4 · Linux x86_64 컨테이너 · 2026-12-15 (KST)

> 이 폴더는 10주차에 만든 개인 앱의 **현재 상태**다. 12주차 과제(PRD 반영)로 **주간 요약(R6)과 빈 상태(AC7)** 를 이어서 구현했고, 그 기록은 [`../week12/`](../week12/)에 있다. 아래 수치(테스트 12건, 캡처 7장)는 그 반영 뒤의 값이다.

## 1. 이번 주에 만든 것

| 과제 요구 | 제출물 |
|---|---|
| PRD: 사용자·문제·핵심 가치·기능·첫 화면·완료 기준 | [`docs/PRD.md`](docs/PRD.md) |
| 문제의 근거: 사실 / 가정 / 미정 / 확인할 질문, 실제 확인 범위 | `docs/PRD.md` 5장 |
| 첫 화면 구상: 정보·조작·반응과 PRD 요구의 연결 | [`docs/first-screen.md`](docs/first-screen.md) |
| 구현: 실행 가능한 첫 화면과 핵심 행동 | [`lib/`](lib/) — `main.dart`, `models/`, `screens/`, `widgets/`, `theme/` |
| 확인 기록: 완료 기준별 기대·실제, 분석·검사·직접 실행 구분 | 이 문서 3·4장 + `docs/first-screen.md` 5장 |
| 저장소·커밋 링크, 미완료·미실행과 다음 작업 | 이 문서 5·6장 · 커밋 `ed7dfa4` |

## 2. 앱 구조

```text
lib/
  main.dart                    FocusLogApp (테마·첫 화면 연결, 테스트용 now/initialSessions 통로)
  theme/focus_style.dart       색·글자 규칙, ThemeData
  models/study_session.dart    세션 한 건(과목·분·메모·시작 시각)
  models/subjects.dart         고정 과목 4개(id·이름·아이콘·색)
  models/study_stats.dart      ★순수 계산 함수(Flutter import 없음) — 단위 테스트 대상
  screens/today_screen.dart    오늘 화면(세션 목록·필터 소유, 오늘/주간 집계)
  screens/timer_screen.dart    집중 타이머(경과 초·시작/일시정지)
  widgets/summary_card.dart    오늘 요약 카드(값을 받아 표시만)
  widgets/weekly_bars.dart     주간 요일별 막대(계산 함수 사용)
  widgets/session_tile.dart    기록 한 건 카드
```

- 순수 함수(`study_stats.dart`): `totalMinutes`, `totalMinutesOn`, `sessionsOn`, `sessionsOfSubject`, `minutesBySubject`, `minutesByWeekday`, `remainingMinutes`, `achievementRatio`, `achievementPercent`, `formatMinutes`, `validateMinutes`.
- 화면은 계산값을 저장하지 않는다. 세션이 늘면 `build`에서 다시 계산되어 요약·막대·목록이 함께 갱신된다.
- **날짜 고정 통로:** `FocusLogApp(now: ...)`, `FocusLogApp(initialSessions: ...)`는 테스트에서만 쓴다(앱은 인자 없이 실행).

## 3. 완료 기준(앱 AC) 확인

| AC | 기대 | 실제 | 판정 | 근거 |
|---|---|---|---|---|
| AC1 | 총 `1시간 15분` · `63%` · `남은 45분` · 오늘 기록 3건 | 같음 | **통과** | [`evidence/ac1_today.png`](evidence/ac1_today.png) |
| AC2 | 45분 추가 → `2시간` · `100%` · `남은 0분` · 기록 4건 | 같음 | **통과** | [`evidence/ac2_added.png`](evidence/ac2_added.png) |
| AC3 | 빈 값/0/241 → 저장 안 됨 + 안내, 합계 불변 | 같음 | **통과** | [`evidence/ac3_validation.png`](evidence/ac3_validation.png) |
| AC4 | `자료구조` 필터 → 1건, 요약 유지, `전체` 복귀 3건 | 같음 | **통과** | [`evidence/ac4_filter.png`](evidence/ac4_filter.png) |
| AC5 | 타이머 150초 기록 → `1시간 17분` · `64%` · 4건 | 같음 | **통과** | [`evidence/ac5_timer.png`](evidence/ac5_timer.png), [`evidence/ac6_after_save.png`](evidence/ac6_after_save.png) |
| AC6 | 타이머 30초 기록 → 저장 안 됨 + `1분 이상 측정해야...` | 같음 | **통과** | `evidence/test_all.txt`(AC6 테스트) |
| AC7 | 기록이 없는 날 → `0분`·`0%`·`남은 2시간`·빈 상태 안내 | 같음 | **통과** | [`evidence/ac7_empty.png`](evidence/ac7_empty.png) |
| AC8 | 주간 막대에 `이번 주 3시간`과 요일 7칸 | 같음 | **통과** | [`evidence/ac1_today.png`](evidence/ac1_today.png), `test_all.txt` |

> 위 "통과"는 **자동 테스트**(`flutter test` 전체 30건 = 단위 18 + 위젯 8 + 캡처 4)가 읽은 값이다. **에뮬레이터·실기기에서 손으로 눌러 본 결과는 미실행**이다(아래 6장).

## 4. 검증 결과 (분석·검사·직접 실행 구분)

| 종류 | 명령 | 결과 | 종료 코드 | 원문 |
|---|---|---|---|---|
| 정적 분석 | `flutter analyze` | `No issues found!` | 0 | [`evidence/analyze.txt`](evidence/analyze.txt) |
| 자동 검사(전체) | `flutter test --concurrency=1` | **30개 통과**(단위 18 + 위젯 8 + 캡처 4), 실패 0 | 0 | [`evidence/test_all.txt`](evidence/test_all.txt) |
| 자동 검사(단위) | `flutter test --concurrency=1 test/unit/study_stats_test.dart` | **18개 통과** | 0 | [`evidence/test_unit.txt`](evidence/test_unit.txt) |
| 형식 검사 | `dart format lib test` | 14개 파일, 변경 0 | 0 | [`evidence/format.txt`](evidence/format.txt) |
| 화면 캡처 | `flutter test --update-goldens test/golden_test.dart` | 7장 생성 | 0 | [`evidence/golden-update.txt`](evidence/golden-update.txt) |
| 직접 실행(기기/브라우저) | `flutter run` | **미실행** | — | — |

## 5. 커밋

- 10주차 구현: `ed7dfa4` — `feat: implement FocusLog today screen and focus timer (week10)`
- 10주차 문서: `8490d6d` — `docs: add week10 PRD, first-screen plan and verification record`
- 12주차 반영(주간 요약·빈 상태): `b11cf68` — `feat: add weekly summary and empty state check (week12)` — [`../week12/status.md`](../week12/status.md)
- 13주차 반영(단위 테스트): `test: add study_stats unit tests with AAA (week13)` — [`../week13/application.md`](../week13/application.md)
- 새 패키지 없음: dependencies는 `flutter` + `cupertino_icons`만. 저장·상태관리·타이머 패키지를 추가하지 않았다(`dart:async`의 `Timer`만 사용).

## 6. 미완료 · 미실행 · 다음 작업

| 항목 | 상태 | 다음 작업 |
|---|---|---|
| 에뮬레이터·실기기에서 AC1~AC8 육안 확인 | **미실행**(Android SDK·디스플레이 없음) | 개인 PC에서 `flutter run` 후 순서대로 재현, 기기 캡처 추가 |
| R7 기록 삭제·수정 | **미구현(제외)** | MVP 이후 검토 |
| R9 앱 재시작 후 저장 | **미구현(제외)** | SharedPreferences/SQLite 도입 시 PRD 변경 기록 |
| 백그라운드에서 타이머 계속 세기 | **미구현(한계)** | PRD 6장 위험. `WidgetsBindingObserver` + 시각 차이 계산 방식 검토 |
| 목표 시간 변경 | **미정** | PRD 5장 '미정' 항목 |

## 7. 실행 방법

```bash
cd week10
flutter pub get
flutter test --concurrency=1                              # 30건
flutter test --concurrency=1 test/unit/study_stats_test.dart   # 단위 18건
flutter test --update-goldens test/golden_test.dart       # evidence/*.png 재생성
flutter analyze
flutter run                                               # 기기·에뮬레이터가 있는 PC에서
```
