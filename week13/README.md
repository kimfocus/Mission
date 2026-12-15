# 🧪 Week 13 — 테스트 이론과 내 앱 적용 (집중로그)

- **제출자:** 김문영 (2023136045) · [@kimfocus](https://github.com/kimfocus)
- **저장소:** https://github.com/kimfocus/Mission (`week13/`, 앱 코드 `week10/`)
- **과제:** 《플러터 엔지니어링》 16.2~16.3절을 읽고 **테스트 범위(16.2)** 와 **AAA(16.3.1)** 를 내 앱의 사례 한 건에 적용. 기한은 14주차 수업 전.
- **확인 환경:** Flutter 3.24.5 / Dart 3.5.4 · Linux x86_64 컨테이너 · 2026-12-15 (KST)

## 1. 산출물

| 파일 | 내용 |
|---|---|
| [`reading.md`](reading.md) | ① 단위·위젯·통합의 **대상·환경·속도·실패 시 알려 주는 것·내 앱의 예** 비교표 ② AAA 설명과 이 앱 사례 문장화 ③ **교재 원문 미인용 각주**(원문 접근 불가를 명시) |
| [`application.md`](application.md) | 사례 한 건(**분 45 추가 → 합계·달성률 갱신**, PRD R3·AC2)의 PRD 문장 인용 → Arrange/Act/Assert → 실제 실행 결과 → 단위/위젯 선택 이유 → 수동 검사 미실행 → 확인 기준·스킬 경로·커밋 |
| `evidence/*.txt` | 이번에 실제 실행한 로그와 종료 코드: `test_unit.txt`(18건), `test_all.txt`(30건), `test_ac2_add.txt`(사례 지정 1건), `analyze.txt`, `format.txt` |
| [`../week10/test/unit/study_stats_test.dart`](../week10/test/unit/study_stats_test.dart) | **신규** 순수 함수 단위 테스트 18건 — Arrange/Act/Assert 주석 |
| [`../week10/evidence/ac2_added.png`](../week10/evidence/ac2_added.png) | 사례의 화면 근거(총 `2시간`·`100%`·`남은 0분`) — **위젯 테스트 렌더링 캡처** |

## 2. 과제 명세 대응

| 명세 항목 | 어디에 |
|---|---|
| **책에서 확인** — 테스트 범위(16.2), AAA 순서(16.3.1) | `reading.md` 1장(범위 비교표)·2장(AAA) · 각주 1(원문 미인용 명시) |
| **내 앱의 사례** — PRD 문장, 시작 상태, 실행 방법 | `application.md` 1장(AC2 인용)·2장(Arrange)·3장(Act) |
| **실행 근거** — 기대·실제 결과와 판정, 화면이나 출력 | `application.md` 4·5장 표 · `evidence/test_ac2_add.txt` · `week10/evidence/ac2_added.png` |
| **확인 기준** — 검사 방식의 선택 이유 | `application.md` 6장(위젯을 고른 이유, 단위가 맡는 부분, 반대를 택하면 놓치는 것) |
| **확인 기준** — 스킬 경로 | `application.md` 8장 · [`../week10/.agents/skills/prd-check/SKILL.md`](../week10/.agents/skills/prd-check/SKILL.md) |
| **확인 기준** — 변경 커밋 | `application.md` 8장 · `4e2e16f` — `test: add study_stats unit tests with AAA (week13)` |
| 수동 검사와 자동 테스트의 구분 | `application.md` 7장(수동 **미실행**) |
| 실행 못 한 것은 채우지 않고 시도·오류 지점·재개 조건 기록 | `reading.md` 0장·각주 1, `application.md` 7·8장 |

## 3. 검증 상태

| 항목 | 결과 | 근거 |
|---|---|---|
| 단위 테스트 `test/unit/study_stats_test.dart` | **18건 통과**, 실패 0, 종료 코드 0 | [`evidence/test_unit.txt`](evidence/test_unit.txt) |
| 사례 지정 실행(AC2 1건) | **1건 통과**, 종료 코드 0 | [`evidence/test_ac2_add.txt`](evidence/test_ac2_add.txt) |
| 전체 `flutter test --concurrency=1` | **30건 통과**(단위 18 + 위젯 8 + 캡처 4), 실패 0 | [`evidence/test_all.txt`](evidence/test_all.txt) |
| `flutter analyze` | **오류 0 · 경고 0**, 종료 코드 **0** | [`evidence/analyze.txt`](evidence/analyze.txt) |
| `dart format lib test` | 14개 파일, 변경 0, 종료 코드 0 | [`evidence/format.txt`](evidence/format.txt) |
| 화면 | 위젯 테스트 렌더링 캡처 7장(캡처 비교 4건도 통과) | `week10/evidence/*.png` |
| **수동 검사**(에뮬레이터·실기기·브라우저) | **미실행** — 기기·디스플레이·Chrome 없음 | `application.md` 7장 |
| **통합 테스트** | **0건(없음)** — 기기에서 앱 전체를 띄우는 검사는 하지 않았다 | `reading.md` 1장 |
| **교재 원문** | **미확인** — 전자책 접근 불가. 일반 정의 + Flutter 공식 문서로 정리하고 **원문 인용 없음** | `reading.md` 0장·각주 1 |

> 위 '통과'는 모두 **자동 테스트** 결과다. 실제 기기에서 손가락으로 눌러 본 결과와 섞지 않았다.

## 4. 실행 방법

```bash
cd week10
flutter pub get
flutter test --concurrency=1                                   # 전체 30건
flutter test --concurrency=1 test/unit/study_stats_test.dart    # 단위 18건
flutter test --concurrency=1 test/widget_test.dart --plain-name 'AC2'   # 사례 1건
flutter analyze
```

## 5. 이번에 새로 만든 것 / 바꾼 것

| 파일 | 변경 | 이유 |
|---|---|---|
| `week10/test/unit/study_stats_test.dart` | **신규** 18건 | 순수 함수 규칙(합계·오늘 집계·과목 합계·남은 시간·달성률·표시 문구·입력 검증·요일 합계)을 화면 없이 고정 |
| `week10/README.md` · `IMPLEMENTATION.md` · `evidence/README.md` | 테스트 개수·파일 목록 갱신(30건) | 문서와 실제 값이 어긋나지 않게 |
| `week13/reading.md` · `application.md` · 이 문서 | 신규 | 과제 산출물 |
| 건드리지 않은 것 | `lib/` 화면·계산 코드 | 13주차 과제는 **테스트와 이론 적용**이므로 앱 동작을 바꾸지 않았다 |

## 6. 이번에 알게 된 한계 (고치지 않고 기록)

- `minutesByWeekday`는 **요일만** 보므로 **지난주 같은 요일** 기록이 이번 주 막대에 함께 더해진다. 단위 테스트에 `현재 한계`라는 이름으로 기대값(175)을 고정해 두었고, 고칠 때 이 테스트를 함께 바꾼다.
- 이 앱에는 **통합 테스트가 0건**이다. 기기 실행이 불가능한 환경이라 "미실행"이며, 15주차 시연 전에 개인 PC에서 수동 확인으로 대신한다.

## 7. 미실행 / 한계

| 항목 | 상태 | 재개 조건 |
|---|---|---|
| 교재 16.2~16.3.1 원문 읽기 | **미확인** | 전자책/종이책 확보 시 1·2장 대조 후 이 문서에 차이 기록 |
| 에뮬레이터·실기기 수동 검사 | **미실행** | Android SDK·기기 확보 시 `flutter run` |
| 통합 테스트 작성 | **미실행(0건)** | 기기 확보 시 `integration_test`로 "앱 시작 → 45분 추가" 1건 |
