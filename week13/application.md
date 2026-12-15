# 적용 기록 — 집중로그 사례 한 건에 AAA 적용

- 작성: 김문영 (2023136045) · 13주차 · 2026-12-15 (KST)
- 이론 정리: [`reading.md`](reading.md)
- 사례: **"분 45를 추가하면 오늘 합계·달성률·남은 시간이 함께 갱신된다"** (PRD R3 · AC2)

## 1. 내 앱의 사례 — PRD 문장과 시작 상태

**PRD 문장 (그대로 인용)** — [`../week10/docs/PRD.md`](../week10/docs/PRD.md) 8장 AC2:

> **AC2** | 분에 `45`를 넣고 추가하면 총 `2시간`·`100%`·`남은 0분`·기록 4건으로 **함께** 바뀐다.

- **시작 상태(Arrange):** 오늘 화면에 오늘 기록 3건(자료구조 45 · 알고리즘 20 · 영어 10 = 75분), 목표 120분, 달성률 63%, 남은 45분. (지난 이틀 기록 3건은 목록·합계에 들어가지 않는다 — R1은 "오늘"이다)
- **실행 방법(Act):** 상단 ✎(`기록 추가`) → 과목 `자료구조`(기본값) → 분에 `45` 입력 → `추가`.
- **PRD 확인 기준(Assert):** 총 `2시간`(120분) · `100%` · `남은 0분` · 목록 4건.

## 2. Arrange — 준비

| 준비 항목 | 값 | 왜 필요한가 |
|---|---|---|
| 날짜 고정 | `DateTime(2026, 12, 15, 10, 0)` (화) | `DateTime.now()`를 쓰면 실행 날짜에 따라 "오늘"이 달라져 테스트가 흔들린다 |
| 시작 기록 | 예시 세션 6건(오늘 3 + 지난 이틀 3) | **오늘 합계가 75분**이 되도록. 지난 날 기록이 합계에 섞이지 않는지도 함께 확인된다 |
| 목표 | 상수 120분 | 달성률·남은 시간 계산의 기준 |
| 화면 | `FocusLogApp(now: ...)` | 테스트에서만 쓰는 통로. 앱 실행에는 영향이 없다 |

```dart
// Arrange: 오늘(2026-12-15 화)에 75분 기록이 있고 목표는 120분이다.
await tester.pumpWidget(FocusLogApp(now: fixedNow));
expect(tester.widget<Text>(find.byKey(const Key('total'))).data, '1시간 15분');
```

## 3. Act — 행동 하나

```dart
// Act: 기록 추가 → 분 45 → 추가
await tester.tap(find.byKey(const Key('open-add')));
await tester.pumpAndSettle();
await tester.enterText(find.byKey(const Key('minutes-field')), '45');
await tester.tap(find.byKey(const Key('add-confirm')));
await tester.pumpAndSettle();
```

- 행동은 **"한 번 추가했다"** 하나다. 여기서 과목을 바꾸거나 두 번 추가하면 이 테스트가 답하려는 질문(추가 1회의 영향)이 흐려진다.

## 4. Assert — 기대와 비교

```dart
// Assert: 세 숫자와 목록 건수가 함께 바뀐다.
expectSummary(tester, '2시간', '100%', '남은 0분');
expect(sessionCount(tester), 4);
```

| 비교 대상 | 기대 | 실제(실행 결과) | 판정 |
|---|---|---|---|
| 총 시간 (`Key('total')`) | `2시간` | `2시간` | 일치 |
| 달성률 (`Key('percent')`) | `100%` | `100%` | 일치 |
| 남은 시간 (`Key('remaining')`) | `남은 0분` | `남은 0분` | 일치 |
| 목록 건수(목록 delegate의 itemCount) | 4 | 4 | 일치 |

- **키로 읽는 이유:** 같은 `0분`이라는 문구가 요약 카드와 주간 카드에 동시에 나올 수 있다. 화면에 보이는 텍스트 개수로 세면 엉뚱한 곳을 잡는다(12주차 AC7 테스트가 실제로 이 문제로 실패했다 — 7장).

## 5. 실행 근거 (실제 로그)

| 실행 | 명령 | 결과 | 종료 코드 | 로그 |
|---|---|---|---|---|
| 사례 지정 실행(AC2 한 건) | `flutter test --concurrency=1 test/widget_test.dart --plain-name 'AC2'` | **1건 통과** — `AC2: 분을 추가하면 합계·달성률·남은 시간이 함께 바뀐다` | **0** | [`../week10/evidence/test_ac2_add.txt`](../week10/evidence/test_ac2_add.txt) · `-exit.txt` |
| 단위 테스트(순수 함수) | `flutter test --concurrency=1 test/unit/study_stats_test.dart` | **18건 통과** | **0** | [`../week10/evidence/test_unit.txt`](../week10/evidence/test_unit.txt) |
| 전체 | `flutter test --concurrency=1` | **30건 통과**(단위 18 + 위젯 8 + 캡처 4) | **0** | [`../week10/evidence/test_all.txt`](../week10/evidence/test_all.txt) |
| 정적 분석 | `flutter analyze` | `No issues found!` | **0** | [`../week10/evidence/analyze.txt`](../week10/evidence/analyze.txt) |
| 형식 | `dart format lib test` | 14개 파일, 변경 0 | **0** | [`../week10/evidence/format.txt`](../week10/evidence/format.txt) |
| 화면 근거 | `flutter test --update-goldens test/golden_test.dart` | 캡처 7장 | 0 | `week10/evidence/ac2_added.png` |

- `ac2_added.png`는 **위젯 테스트 렌더링 캡처**다(에뮬레이터·실기기 캡처 아님). 사례의 화면 근거는 이 파일과 위 테스트가 **같은 실행에서 같은 값**을 읽었다는 점이다.

## 6. 단위 테스트와 위젯 테스트 중 무엇이 맞는가 (선택 이유)

| 질문 | 맞는 검사 | 이유 |
|---|---|---|
| "45분을 더하면 **합계가 120분**이 되는가" | **단위** | `totalMinutes`·`remainingMinutes`·`achievementPercent`의 규칙 문제다. 화면을 띄우지 않고 18건으로 빠르게 확인된다 |
| "추가를 누르면 **화면의 세 숫자가 함께** 바뀌는가" | **위젯** | 입력 → 저장 → `setState` → 다시 그리기의 연결이 대상이다. 단위 테스트로는 "버튼이 실제로 그 값과 연결됐는가"를 알 수 없다 |

- **이 사례에는 위젯 테스트를 골랐다.** AC2의 요구가 "**함께** 바뀐다"이므로, 계산 규칙(단위)만 확인하면 "화면 연결이 끊긴" 실패를 놓친다.
- 반대로 `remainingMinutes(120, 150) == 0`(음수 금지)은 **단위 테스트가 맞다.** 이 규칙은 화면과 무관하고, 위젯 테스트로 확인하면 느리고 실패 원인이 흐려진다.
- **반대를 택하면 놓치는 것:** AC2를 단위 테스트만으로 확인하면 버튼 연결·대화상자 검증·목록 갱신을 놓친다. 위젯 테스트만으로 확인하면 `formatMinutes(77)` 같은 표시 규칙의 경계(59/60/61분)를 일일이 화면으로 재현해야 한다.

## 7. 수동 검사(직접 눌러 보기)와 자동 테스트의 구분

| 구분 | 상태 | 내용 |
|---|---|---|
| 자동 테스트 | **실행** | 위 5장의 로그(30건·18건·AC2 1건) |
| 수동 검사(에뮬레이터·실기기·브라우저에서 직접 누르기) | **미실행** | 이 환경에 Android SDK·디스플레이·Chrome이 없다 |
| 수동 검사를 자동으로 옮길 때의 선택 | — | 지금은 자동 위젯 테스트가 그 자리를 대신한다. 실제 기기 확인은 **15주차 시연 전까지** 개인 PC에서 같은 순서(앱 실행 → ✎ → 45 → 추가)로 1회 수행한다 |

## 8. 확인 기준 · 스킬 경로 · 변경 커밋

| 항목 | 내용 |
|---|---|
| **확인 기준(검사 방식 선택 이유)** | 위 6장. AC2는 위젯, 계산 규칙은 단위. 통합 테스트는 기기가 없어 **0건(미실행)** |
| **스킬 경로** | [`../week10/.agents/skills/prd-check/SKILL.md`](../week10/.agents/skills/prd-check/SKILL.md) — 1단계(PRD ID·AC 문장 읽기) → 3단계(`Key`로 화면 확인) → 4단계(`format`/`analyze`/`test`) 순서를 그대로 따랐다. 함께 쓴 정책: [`../week10/AGENTS.md`](../week10/AGENTS.md)(검사 순서·상태 표기 규칙) |
| **쓰지 않은 스킬** | 이 과제에서 사용하지 않은 스킬(브라우저·배포 관련)은 없다 — 이번 작업은 저장소 안의 코드·테스트·로그만 다뤘다 |
| **변경 커밋** | `4e2e16f` — `test: add study_stats unit tests with AAA (week13)` — `week10/test/unit/study_stats_test.dart` 신규, 문서 `week13/` 추가 |
| **교재 기준 대조** | 교재 원문을 확인하지 못해 **미확인**이다. 읽게 되면 이 사례의 AAA 구간 표기를 교재 기준으로 다시 대조한다(`reading.md` 각주 1) |

## 9. 이번 작업에서 실제로 드러난 문제

| 문제 | 원인 | 처리 |
|---|---|---|
| 단위 테스트 작성 중 `minutesByWeekday`가 **지난주 같은 요일** 기록까지 더한다는 사실 확인 | 함수가 요일(1~7)만 보고 주 시작일을 구분하지 않는다 | **고치지 않고 한계로 고정**: 테스트 이름을 "현재 한계"로 두고 기대값 175를 명시(`study_stats_test.dart` 마지막). 12주차 `status.md`의 '남은 일'과 일치 |
| 거짓 통과 위험 | 화면 문자열만 세면 같은 문구가 두 곳에 있을 때 엉뚱한 위젯을 통과시킬 수 있다 | 위젯 테스트는 `Key` 기반, 단위 테스트는 반환값 기반으로 분리 |
