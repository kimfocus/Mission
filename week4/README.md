# 📝 Week 04 — 위젯을 조합한 모바일 화면

- **제출자:** 김문영 (2023136045) · [@kimfocus](https://github.com/kimfocus)
- **저장소:** https://github.com/kimfocus/Mission (`week4/`)
- **프로젝트:** `week04_widget_lab` — 「오늘의 스터디 보드」 화면 1개
- **확인 환경:** Flutter 3.24.5 / Dart 3.5.4 · Linux x86_64 컨테이너 · 2026-12-15 (KST)

## 1. 화면 소개

하루 공부 계획을 한 화면에서 보는 **오늘의 스터디 보드**다.

- 위쪽 **요약 카드**: 지금 집중 중인지(집중 전/집중 중), 항목 수, 계획 시간 합계
- 가운데 **동작 버튼**: `집중 시작` ↔ `일시정지`. 누르면 카드의 상태 문구·아이콘과 버튼 라벨이 **함께** 바뀐다
- 아래 **목록**: 과목 7개(아이콘 · 과목 · 할 일 · 예상 분). 화면보다 길어 세로로 스크롤된다

| 파일 | 내용 |
|---|---|
| [`lib/main.dart`](lib/main.dart) | 화면 전체(위젯 조합) |
| [`test/widget_test.dart`](test/widget_test.dart) | AC1·AC2·AC3 동작 확인 (3건) |
| [`test/golden_test.dart`](test/golden_test.dart) | AC1~AC3 화면 캡처 (3건) |
| `evidence/AC1_layout_display.png` · `AC2_layout_scroll.png` · `AC3_action_state.png` | 실행 화면 |
| `evidence/analyze.txt` · `test.txt` · `golden-update.txt` (+`-exit.txt`) | 실행 원문과 종료 코드 |

## 2. 위젯 선택표

| 만들 기능 | 위젯 범주 | 선택한 위젯 | 선택 이유 (실제 코드 위치) |
|---|---|---|---|
| 화면의 큰 틀, 상단 제목 | 구조 | `Scaffold` + `AppBar` | 앱의 기본 골격과 상단 바를 한 번에 정한다. 제목 `오늘의 스터디 보드`와 새로 고침 아이콘을 `AppBar.actions`에 둔다 (`Week04App`→`StudyBoardPage.build`) |
| 화면을 세 영역(요약·버튼·목록)으로 세로 배치 | 배치 | `Column` | 자식이 위에서 아래로 고정 순서이고, 목록만 `Expanded`로 남은 높이를 차지하게 하려면 세로 Flex가 맞다 |
| 요약 카드 안에서 아이콘·상태 문구·안내·화살표를 가로 배치 | 배치 | `Row` (+ `Expanded`) | 한 줄에 4개를 좌→우로 놓고, 가운데 글자 묶음만 남는 폭을 채우게 한다(`Expanded`). `Row`는 스크롤하지 않으므로 넘칠 내용은 넣지 않았다 |
| 집중 전/집중 중을 색과 함께 구분 | 보여 주기 | `Icon` + `Text` | 상태를 글자(`집중 전`)와 아이콘(`timer_outlined`/`local_fire_department`), 색(primary/error) 세 가지로 함께 알린다 |
| 항목 목록(과목·할 일·분) | 배치 + 보여 주기 | `ListView.builder` + `Card`/`ListTile` | 7개 항목 중 화면에 보이는 것만 만든다(`builder`). 나중에 항목이 늘어도 그대로 쓸 수 있다 |
| 집중 시작·일시정지 동작 | 동작 | `FilledButton.icon` + `setState` | 누르는 즉시 화면이 바뀐다. 버튼 문구와 아이콘을 상태에서 파생시켜 한 곳만 고치면 둘이 어긋나지 않는다 |
| 새로 고침 안내 | 동작 | `IconButton` + `SnackBar` | 화면을 바꾸지 않는 짧은 안내는 스낵바로 충분하다(이번 주 범위에서 데이터 새로 고침은 없음) |

## 3. 결정 근거표 (공식 문서 확인 내용)

| 공식 문서 위치 | 직접 확인한 내용 | 이 화면에 적용한 이유 |
|---|---|---|
| <https://api.flutter.dev/flutter/widgets/ListView-class.html> | "`ListView.builder` … builds the children on demand. This constructor is appropriate for list views with a large (or infinite) number of children because the builder is called only for those children that are actually visible." | 항목 7개짜리 목록이지만 앞으로 늘어날 수 있으므로 `ListView.builder`를 골랐다. 화면에 보이는 항목만 만들어 스크롤이 가볍다. (AC2에서 스크롤 전에는 마지막 항목 위젯이 아예 없음을 테스트로 확인했다) |
| 같은 문서 | "ListView is the most commonly used scrolling widget. It displays its children one after another in the scroll direction." | 목록이 화면보다 길 때 세로 스크롤이 필요해 `ListView`를 `Expanded` 안에 두었다 |
| <https://api.flutter.dev/flutter/widgets/Row-class.html> | "A widget that displays its children in a horizontal array." / "To cause a child to expand to fill the available horizontal space, wrap the child in an `Expanded` widget." / "The Row widget does not scroll (and in general it is considered an error to have more children in a `Row` than will fit…)" | 요약 카드의 가운데 글자 묶음이 남는 폭을 채우도록 `Expanded`로 감쌌고, `Row`에는 넘칠 만큼 많은 자식을 넣지 않았다(넘치면 노란 줄무늬 오버플로 경고가 뜬다) |
| <https://api.flutter.dev/flutter/material/Scaffold-class.html>, <https://api.flutter.dev/flutter/material/AppBar-class.html> | `Scaffold`는 머티리얼 앱의 기본 레이아웃 구조를 제공하고, `AppBar`는 `actions`에 아이콘 버튼을 받는다 | 화면 틀과 상단 액션을 표준 위젯으로 처리했다 |
| SDK 소스 doc comment (`packages/flutter/lib/src/widgets/framework.dart`의 `State.setState`) | "Notify the framework that the internal state of this object has changed." — 호출하면 이어서 `build`가 다시 실행된다 | `_isFocusing`을 바꿀 때 `setState`로 감싸 카드·버튼이 함께 다시 그려지게 했다 |

- 구분: 위 표의 1~4행은 **웹 공식 문서를 직접 열어 확인한 문장**이고, 5행은 **설치된 SDK 소스의 주석으로 확인한 내용**이다. 이 화면에서 직접 실행해 본 것은 AC1~AC3 세 가지(테스트·캡처)이며, 문서의 예제 코드는 실행하지 않았다.

## 4. 수용조건과 실행 화면

| ID | 시작 상태 → 행동 → 기대 결과 | 증거 |
|---|---|---|
| **AC1** | 앱 실행 → (행동 없음) → `AppBar` 제목, 요약 카드(`집중 전`, `항목 7개 · 계획 255분`), 첫 항목 `자료구조`가 보인다 | [`evidence/AC1_layout_display.png`](evidence/AC1_layout_display.png) |
| **AC2** | 첫 화면(마지막 항목 없음) → 목록을 위로 400px 끌기 → `운영체제`와 `35분`이 보인다 | [`evidence/AC2_layout_scroll.png`](evidence/AC2_layout_scroll.png) |
| **AC3** | 첫 화면(`집중 전`, `집중 시작`) → 버튼 누르기 → 카드가 `집중 중`·불꽃 아이콘, 버튼이 `일시정지`로 함께 바뀐다(다시 누르면 원복) | [`evidence/AC3_action_state.png`](evidence/AC3_action_state.png) |

세 PNG는 앱 위젯을 360×667 @3x로 렌더한 **위젯 테스트 렌더링 캡처이며**, 에뮬레이터·실기기 캡처가 아니다.

## 5. 검증 결과 (제출 항목 5)

| 명령 | 결과 | 종료 코드 | 원문 |
|---|---|---|---|
| `flutter pub get` | `Got dependencies!` | 0 | [`evidence/pub-get.txt`](evidence/pub-get.txt) |
| `flutter analyze` | `No issues found!` — 경고·오류 0 | 0 | [`evidence/analyze.txt`](evidence/analyze.txt) · [`evidence/analyze-exit.txt`](evidence/analyze-exit.txt) |
| `flutter test --concurrency=1` | **6개 통과**(동작 3 + 캡처 3), 실패 0 | 0 | [`evidence/test.txt`](evidence/test.txt) · [`evidence/test-exit.txt`](evidence/test-exit.txt) |
| **Git commit** | `519b9bc` — `feat: compose week4 mobile screen with layout and action widgets` | — | [저장소 `week4/`](https://github.com/kimfocus/Mission/tree/main/week4) |

## 6. 제출 전 검증 체크

- [x] `Scaffold`와 `AppBar`로 화면의 큰 틀을 만들었다.
- [x] `Text`, `Icon` 가운데 두 가지 이상을 사용했다(둘 다 사용, 서로 다른 아이콘 13종).
- [x] `Row`, `Column`, `ListView` 가운데 두 가지 이상으로 배치했다(세 가지 모두).
- [x] 버튼을 누르면 화면에서 결과를 확인할 수 있다(AC3, 테스트·캡처).
- [x] 위젯 선택표의 각 행이 실제 코드 위치와 연결된다.
- [x] 공식 문서에서 확인한 내용(1~4행)과 SDK 주석·직접 실행(5행, AC1~AC3)을 구분했다.
- [x] `flutter analyze` 경고·오류가 없다(종료 코드 0).
- [x] 비밀번호·토큰·개인 식별 정보가 없다.

## 7. 미실행 / 한계

| 항목 | 상태 | 이유·재개 조건 |
|---|---|---|
| Android 에뮬레이터·실기기에서 화면 보기 | **미실행** | Android SDK·디스플레이 없음(`flutter doctor` ✗). 개인 PC에서 `flutter run` |
| 스크롤 관성·터치 피드백 육안 확인 | **미실행** | 테스트는 `drag` 400px과 `pumpAndSettle`로만 확인했다 |
| 실제 기기 글꼴 차이 | **미실행** | 캡처는 `NotoSansKR`을 테스트에 등록해 만든 화면이다. 기기 기본 글꼴에서는 줄바꿈이 달라질 수 있다 |
