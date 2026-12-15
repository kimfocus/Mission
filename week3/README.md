# 📝 Week 03 — StudyGoal 추가·완료 전환 (요구사항 컨텍스트)

- **제출자:** 김문영 (2023136045) · [@kimfocus](https://github.com/kimfocus)
- **저장소:** https://github.com/kimfocus/Mission (`week3/`)
- **프로젝트:** `week03_goal_lab` — 강의에서 제공한 `starter_main.dart` 구조 유지
- **확인 환경:** Flutter 3.24.5 / Dart 3.5.4 · Linux x86_64 컨테이너 · 2026-12-15 (KST)

## 1. 산출물

| 파일 | 내용 |
|---|---|
| [`lib/study_goal_app.dart`](lib/study_goal_app.dart) | `StudyGoal` 모델 + 화면. `_toggleGoal`의 TODO를 완성했고 `TextField`에 `maxLength: 20`만 추가했다 |
| [`lib/main.dart`](lib/main.dart) | `runApp(const StudyGoalApp())` 진입점 |
| [`FEATURE_CONTEXT.md`](FEATURE_CONTEXT.md) | 사용자 목표·스토리, 범위/제약 표, AC1~AC3(Given/When/Then/증거), `_addGoal` 해석, 실행 결과 |
| [`test/study_goal_test.dart`](test/study_goal_test.dart) | AC1·AC2·AC3 + 1~20자 범위 확인 (4건) |
| [`test/golden_test.dart`](test/golden_test.dart) | AC1~AC3 화면 캡처 (3건) |
| `evidence/AC1_add_goal.png` · `AC2_empty_input.png` · `AC3_toggle_status.png` | 수용조건별 화면 증거 |
| `evidence/analyze.txt` · `analyze-exit.txt` · `test.txt` · `test-exit.txt` · `golden-update.txt` · `pub-get.txt` · `environment.txt` | 실행 원문과 종료 코드 |

## 2. 사용자 목표와 스토리

- **대상 사용자:** 수업 과제와 시험 준비를 병행하는 학부생(본인)
- **해결하려는 문제:** 오늘 할 학습 항목이 머릿속에만 있어, 무엇이 남았는지 매번 다시 떠올려야 한다.
- **사용자 스토리:** 앱프로그래밍을 배우는 학생으로서 나는 **오늘의 학습 목표를 추가하고 끝난 목표를 완료로 표시**하고 싶다. 그래서 **지금 무엇이 남았는지 목록에서 바로 확인**할 수 있다.

## 3. 기능 범위와 제약

| 항목 | 필수 내용 | 이번 구현 |
|---|---|---|
| 포함 범위 | 실제로 구현할 행동 3개 이상 | ① 1~20자 목표 추가 ② 공백 입력 차단 + 오류 문구 ③ 완료·미완료 전환 |
| 제외 범위 | 만들지 않을 기능 3개 이상 | ① 로그인/여러 사용자 ② 서버·DB 저장 ③ 알림·일정 연동 ④ 앱 재시작 후 복원 |
| 입력 | 사용자·시스템이 주는 값 | 목표 제목(TextField, 최대 20자), 체크박스 탭 |
| 출력 | 화면·상태·저장 결과 | 목록 항목(제목 + `완료`/`미완료`), 오류 `목표를 입력하세요`, 빈 목록 `등록된 학습 목표가 없습니다.` (저장 없음) |
| 예외 | 빈 값·범위 초과·잘못된 순서 | 공백만 입력 → 오류 / 21자 이상 → 입력 단계에서 20자로 제한 / 빈 목록에서 체크 시도 → 대상 없음 |
| UI 제약 | 오류 표시·상태 구분·접근성 | 오류는 입력란 아래 빨간 문구, 상태는 체크 표시와 부제 문구를 **함께** 변경, 탭 대상은 목록 타일 전체(최소 48dp 이상) |

## 4. 수용조건과 완료 증거

| ID | Given / When / Then | 증거 |
|---|---|---|
| **AC1** | 목록이 비어 있고 `Dart 객체지향`이 입력됨 / `추가`를 누름 / 목록에 `Dart 객체지향`이 **미완료**로 1건, 빈 목록 문구 사라짐 | [`evidence/AC1_add_goal.png`](evidence/AC1_add_goal.png) |
| **AC2** | 공백만 입력됨 / `추가`를 누름 / 목록 그대로 + `목표를 입력하세요` 표시 | [`evidence/AC2_empty_input.png`](evidence/AC2_empty_input.png) |
| **AC3** | `Dart 객체지향`이 미완료로 있음 / 체크박스 선택 / 체크 + `완료`로 함께 변경(다시 누르면 원복) | [`evidence/AC3_toggle_status.png`](evidence/AC3_toggle_status.png) |

세 증거 모두 실제 앱 위젯(`StudyGoalApp`)을 360×667 @3x로 렌더한 **위젯 테스트 렌더링 캡처**다. 같은 테스트 파일이 캡처 직전에 같은 화면의 문자열·체크 상태를 `expect`로 읽으므로, 시작 상태·행동·기대 결과가 한 증거에서 확인된다.

## 5. 구현과 Git 기록

- **커밋:** `05bd6a3` — `feat: implement StudyGoal add and toggle acceptance criteria (week3)`
  - 변경 파일: `lib/main.dart`, `lib/study_goal_app.dart`, `test/study_goal_test.dart`, `test/golden_test.dart`, `evidence/`(PNG·로그), `FEATURE_CONTEXT.md`
  - 커밋 메시지 아래 본문에 "제공 코드에서 `_toggleGoal` TODO만 채우고 `_addGoal`은 유지, `TextField`에 20자 제한 추가"를 적었다.
- **저장소:** https://github.com/kimfocus/Mission (`week3/`)

### `_toggleGoal` 구현 (TODO 완성)

```dart
void _toggleGoal(int index) {
  setState(() {
    _goals[index].toggle();   // 상태 변경은 StudyGoal이 스스로 한다
  });                          // 화면 갱신은 소유자(State)가 setState로 한다
}
```

## 6. 검증 결과

| 명령 | 결과 | 종료 코드 | 원문 |
|---|---|---|---|
| `flutter pub get` | `Got dependencies!` | 0 | [`evidence/pub-get.txt`](evidence/pub-get.txt) |
| `flutter analyze` | `No issues found!` (오류 0·경고 0·정보 0) | 0 | [`evidence/analyze.txt`](evidence/analyze.txt) |
| `flutter test --concurrency=1` | **7개 통과** (동작 4 + 캡처 3), 실패 0 | 0 | [`evidence/test.txt`](evidence/test.txt) |

## 7. 제출 전 검증 체크

- [x] 명세와 실행 화면이 같은 기능을 가리킨다(AC1~AC3 모두 이 앱의 `StudyGoalPage`).
- [x] 제외 범위의 기능을 구현하지 않았다(저장·로그인·알림 없음).
- [x] 수용조건 세 개에 각각 증거 파일이 연결되어 있다.
- [x] 빈 값 오류가 실제 화면(`AC2_empty_input.png`)과 테스트에서 확인된다.
- [x] 커밋에서 변경 파일과 이유를 확인할 수 있다.
- [x] 비밀번호·토큰·개인 식별 정보가 없다(학번은 과제 제출에 필요한 정보).

## 8. 미실행 / 한계

| 항목 | 상태 | 이유·재개 조건 |
|---|---|---|
| Android 에뮬레이터·실기기에서 손으로 재현 | **미실행** | 이 환경에 Android SDK·디스플레이가 없다(`flutter doctor` ✗). 개인 PC에서 `flutter run` 후 같은 3장면 재현 |
| 키보드만으로 조작(접근성 스크린리더) | **미실행** | TalkBack/VoiceOver 실행 환경 없음. `CheckboxListTile`이 기본 semantics를 제공한다는 점만 코드로 확인 |
| 앱 재시작 후 상태 | 없음(제외 범위) | 메모리 상태만 사용. 재시작하면 초기 화면으로 돌아간다 |
