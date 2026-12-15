# Feature Context — StudyGoal 추가·완료 전환

3주차 실습 과제 문서. 강의에서 제공한 `FEATURE_CONTEXT_TEMPLATE.md`의 `학생 작성 1~5`를 채우고,
코드 완성 뒤 `실행 결과`를 기록했다. (템플릿의 안내 문구는 남기지 않고 제출본만 정리했다.)

- 작성자: 김문영 (2023136045)
- 기능 이름: **StudyGoal 추가·완료 전환** (강의 지정 기능, 임의 변경 없음)
- 구현 파일: `lib/study_goal_app.dart` (진입점 `lib/main.dart`)

---

## 1. 사용자 목표

> 학생이 오늘 공부할 목표를 한 화면에 적어 두고, 끝난 항목을 체크해 남은 목표를 바로 구분한다.

기술 이름(SQLite, setState 등)이 아니라 사용자가 얻는 결과로 썼다.

## 2. 사용자 스토리

> 앱프로그래밍을 배우는 학생으로서 나는 **오늘의 학습 목표를 추가하고 끝난 목표를 완료로 표시**하고 싶다. 그래서 **지금 무엇이 남았는지 목록에서 바로 확인**할 수 있다.

- 사용자: 수업 과제를 병행하는 학부생(본인)
- 행동: 목표 추가, 체크로 완료·미완료 전환
- 이유: 남은 학습 항목을 한 화면에서 확인

## 3. 기능 범위와 제약

| 항목 | 내용 |
|---|---|
| 포함 범위 | ① 1~20자의 학습 목표를 추가한다 ② 공백 입력을 차단하고 오류 문구를 표시한다 ③ 목표를 완료 또는 미완료로 전환한다 |
| 제외 범위 | ① 로그인과 여러 사용자 ② 서버 또는 데이터베이스 저장 ③ 알림과 일정 연동 ④ 앱 재시작 후 상태 복원 |
| 입력 | 목표 제목 문자열(TextField), 체크박스 탭 |
| 출력 | 목록 항목(제목 + `완료`/`미완료` 부제), 오류 문구 `목표를 입력하세요`, 빈 목록 문구 `등록된 학습 목표가 없습니다.` |
| 예외 | 공백만 입력, 앞뒤 공백 포함 입력(trim), 20자 초과 입력(입력 단계에서 차단) |
| UI 제약 | 오류는 입력란 아래 빨간 문구로 표시, 상태는 체크 표시와 부제 문구로 함께 구분, 터치 대상은 체크박스 목록 타일 전체 |

### 범위 확인 (읽고 표시)

만든다

- [x] 1~20자의 학습 목표를 추가한다.
- [x] 공백 입력을 차단하고 오류 문구를 표시한다.
- [x] 목표를 완료 또는 미완료로 전환한다.

만들지 않는다

- [x] 로그인과 여러 사용자
- [x] 서버 또는 데이터베이스 저장
- [x] 알림과 일정 연동
- [x] 앱 재시작 후 상태 복원

> 20자 제한은 `TextField`의 `maxLength: 20`으로만 걸었다. 제공 코드의 `_addGoal` 판정 로직(trim → 빈 값 검사 → 추가)은 손대지 않았고, `_toggleGoal`의 TODO만 완성했다.

## 4. 수용조건과 완료 증거

| ID | Given | When | Then | 증거 |
|---|---|---|---|---|
| **AC1** | 목표 목록이 비어 있고 `Dart 객체지향`이 입력되어 있다 | 사용자가 `추가` 버튼을 누른다 | 목록에 `Dart 객체지향`이 `미완료` 상태로 한 건 보이고, 빈 목록 문구는 사라진다 | [`evidence/AC1_add_goal.png`](evidence/AC1_add_goal.png) · `test/study_goal_test.dart` AC1 |
| **AC2** | 목표 입력란에 공백만(3칸) 입력되어 있다 | 사용자가 `추가` 버튼을 누른다 | 목록은 바뀌지 않고 입력란 아래에 `목표를 입력하세요`가 표시된다 | [`evidence/AC2_empty_input.png`](evidence/AC2_empty_input.png) · `test/study_goal_test.dart` AC2 |
| **AC3** | `Dart 객체지향` 목표가 미완료 상태로 목록에 있다 | 사용자가 그 항목의 체크박스를 선택한다 | 체크 표시와 부제가 `완료`로 함께 바뀌고, 다시 선택하면 `미완료`로 함께 원복된다 | [`evidence/AC3_toggle_status.png`](evidence/AC3_toggle_status.png) · `test/study_goal_test.dart` AC3 |

- 시작 상태·행동·기대 결과가 한 파일에서 확인된다: 위 PNG는 모두 앱 위젯을 직접 렌더한 **위젯 테스트 렌더링 캡처**이고, 같은 테스트 파일의 `expect`가 같은 화면에서 값을 읽는다.
- AC3은 원복(왕복)까지 같은 테스트에서 확인했다(`isTrue` → `isFalse`).

## 5. 구현과 Git 기록

| 항목 | 내용 |
|---|---|
| 저장소 | https://github.com/kimfocus/Mission (`week3/`) |
| 기능 커밋 | `feat: implement StudyGoal add and toggle acceptance criteria (week3)` |
| 변경 파일 | `lib/main.dart`, `lib/study_goal_app.dart`, `test/study_goal_test.dart`, `test/golden_test.dart`, `evidence/*` |
| `flutter analyze` | 오류 0 · 경고 0 · 정보 0 (`No issues found!`, 종료 코드 0) — [`evidence/analyze.txt`](evidence/analyze.txt) |
| 테스트 | 7개 통과(AC1·AC2·AC3·범위 확인 4 + 캡처 3), 실패 0, 종료 코드 0 — [`evidence/test.txt`](evidence/test.txt) |

### `_addGoal` 읽기 — 각 줄이 어느 AC를 만족하는가

| 코드 | 만족하는 AC | 확인되는 화면 |
|---|---|---|
| `final title = _controller.text.trim();` | AC1(정상 입력), AC2(공백 입력) | 앞뒤 공백이 지워진 제목만 목록에 들어간다 |
| `if (title.isEmpty) { setState(... _errorText = '목표를 입력하세요'); return; }` | AC2 | 목록은 그대로, 입력란 아래 오류 문구 |
| `setState(() { _goals.add(StudyGoal(title)); _errorText = null; _controller.clear(); })` | AC1 | 목록 1건 추가, 오류 해제, 입력란 비움 |

---

## 코드 완성 후 실행 결과

- `flutter analyze` 결과: **오류 0건** (`No issues found!`, 종료 코드 0)
- AC1 결과: **통과** — 증거 [`evidence/AC1_add_goal.png`](evidence/AC1_add_goal.png)
- AC2 결과: **통과** — 증거 [`evidence/AC2_empty_input.png`](evidence/AC2_empty_input.png)
- AC3 결과: **통과** — 증거 [`evidence/AC3_toggle_status.png`](evidence/AC3_toggle_status.png)
- 추가 확인: 21자를 입력해도 20자까지만 목록에 들어간다(테스트 `범위 확인` 통과).
- 실패했다면 첫 실패 원인: 처음 캡처에서 오류 문구가 PNG에 없었다. 원인은 `pump()` 한 번만 하고 캡처해 **오류 문구의 페이드 인(300ms)** 이 끝나지 않은 것이었고, `pump(Duration(milliseconds: 300))`을 추가해 해결했다. (테스트 단언은 문자열 존재만 보므로 통과했지만 화면에는 아직 안 보였다 — 화면 증거를 눈으로 확인해 찾은 문제다.)
- 다음에 할 한 가지 행동: 실제 기기(에뮬레이터)에서 같은 세 장면을 손으로 재현해 기기 캡처로 한 번 더 남긴다(이 환경은 Android SDK·디스플레이가 없어 **미실행**).

## 미실행 / 한계

| 항목 | 상태 | 이유 |
|---|---|---|
| Android 에뮬레이터·실기기 화면 | **미실행** | Android SDK 없음(`flutter doctor` ✗) |
| 앱 재시작 후 상태 유지 | **범위 밖(미구현)** | 제외 범위 ④. 메모리 상태만 쓴다 |
| `evidence/*.png`의 성격 | 위젯 테스트 렌더링 캡처 | 에뮬레이터·실기기 캡처가 아니다 |
