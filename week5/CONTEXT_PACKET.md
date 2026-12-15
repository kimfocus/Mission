# 완료·취소 기능 작업 컨텍스트 — 5주차

작성: 김문영 (2023136045) · 대상: [`lib/main.dart`](lib/main.dart)의 `TaskPage`

## 1. 목표와 현재 상태

- **목표:** 두 할 일의 완료·취소가 카드 표시(아이콘·취소선·버튼 문구)와 남은 수에 **함께** 반영되고, 같은 버튼을 다시 누르면 원복된다.
- **현재 상태(작업 시작 시점):** `starter_main.dart`의 TODO 세 곳이 비어 있었다 — `TODO(AC1)` 완료 여부 상태 없음, `TODO(AC2)` `_toggleDone` 비어 있음, `TODO(AC3)` `_remaining`이 `return 2;` 하드코딩. 화면 골격(`TaskPage`, `_titles`, `ListView`, `Card`/`ListTile`)은 이미 있었다.
- **현재 상태(작업 종료 시점):** TODO 세 곳을 채웠다. `_done`(원본) + `_remaining`(계산 getter) + `setState` 안의 반전. 화면 구조·문구는 바꾸지 않았다.
- **상태 소유자와 이유:** `_TaskPageState`. 한 화면 안에서만 쓰는 값이고, 서버·저장·공유가 없는 5주차 범위이므로 외부 상태관리 패키지를 넣을 이유가 없다.

## 2. 이번 작업에 필요한 자료

| 자료 | 이번 작업에 필요한 이유 | 확인한 사실 |
|---|---|---|
| `lib/main.dart` | 실제 화면·상태·TODO 위치 확인 | `_titles` 두 개, `TODO(AC1)` 주석 아래 `_done` 자리, `_remaining`이 `return 2;`, `_toggleDone(int index)` 빈 몸통, `TextButton` 문구가 `완료` 고정 |
| `STATE_CONTEXT_MAP.md` | 원본/계산 구분과 영향 범위 확인 | 완료 여부 = 원본, 남은 수 = 계산값, 읽는 화면 4곳 |
| Flutter `State.setState` 문서(SDK 소스 doc comment) | 갱신 알림의 API 계약 확인 | "Notify the framework that the internal state of this object has changed." — 호출 뒤 `build`가 다시 실행된다 |
| `05주차_실습.md` 3단계 | 수정해야 할 세 지점의 순서 | AC1 → AC2 → AC3 순서로 채우고, 첫 항목을 눌러 `2→1→2`를 확인 |

- **관련 없는 파일을 왜 제외했는가:** 이번 기능은 `lib/main.dart` 한 파일 안에서 끝난다. `pubspec.yaml`·플랫폼 폴더·`test/`는 수정 대상이 아니므로 AI에게 전달하는 자료에서 뺐다(전체 프로젝트를 붙이면 수정 범위가 흐려진다).
- **새 오류가 다른 파일을 가리킬 때 범위를 넓히는 기준:** 분석 오류가 `pubspec.yaml`이나 다른 라이브러리를 가리키면 그때 해당 파일을 자료에 추가한다. 화면 동작 오류는 다시 `lib/main.dart` 안에서 찾는다.

## 3. 변경 계약과 인수 조건

- **수정 범위:** `TODO(AC1)` ~ `TODO(AC3)`와 그 값을 읽는 표시 코드(`leading`, `title`, `trailing`)뿐.
- **금지 범위:** 새 패키지, 서버, 로그인, 영구 저장, 새 화면, 새 파일.
- **AC1:** 시작 화면에 할 일 두 개와 `남은 할 일: 2`가 보인다.
- **AC2:** 첫 항목 완료·취소 시 카드 표시(아이콘·취소선·버튼 문구)가 왕복한다.
- **AC3:** 같은 동작에서 남은 수가 `2→1→2`로 바뀐다.
- **AC4:** 남은 수를 별도 원본으로 저장하지 않는다(계산 getter).
- **검사 명령:** `flutter analyze`, `flutter test --concurrency=1`
- **증거:** `evidence/ac1-initial.png`, `evidence/ac2-done.png`, `evidence/ac2-undone.png`, `evidence/analyze.txt`, `evidence/test.txt`

## 4. 실패와 갱신

| 관찰 시점 | 실제 값·화면 | 기대값 | 첫 오류·관련 코드 | 다음 행동 |
|---|---|---|---|---|
| 첫 구현 직후 | `_remaining`을 `int` 필드로 두고 `_toggleDone`에서 `--`/`++` 하는 방식이 떠올랐다 | 계산값이면 충분(AC4) | 계산값을 원본으로 중복 저장하면 두 값이 어긋날 수 있다 | 필드 대신 `get _remaining => _done.where((done) => !done).length;`로 구현 |
| 테스트 1차 | 3건 모두 통과(AC1·AC2/AC3·AC4) | 통과 | 없음 | 캡처 생성으로 진행 |
| 캡처 1차 | PNG 3장 생성, 화면 문구·숫자 육안 확인 | AC1~AC3과 일치 | 없음 | `flutter analyze` 재실행(오류 0) |

## 5. 다음 작업을 위한 인계

- **완료한 AC:** AC1, AC2, AC3, AC4 (테스트 3건 + 캡처 3장). AC5(작업 맥락 문서)와 AC6(요청 비교)은 이 문서와 `PROMPT_COMPARISON.md`로 정리했다.
- **아직 미확인 또는 실패한 AC:** AC7의 "화면 증거"는 **위젯 테스트 렌더링 캡처**이며 에뮬레이터·실기기 화면은 **미실행**이다(Android SDK·디스플레이 없음).
- **선택한 상태 소유자와 근거:** `_TaskPageState`. 단일 화면·비영속 상태라 State 하나로 충분하고, `setState`가 갱신 계약을 명확히 한다.
- **증거 파일과 분석 결과 위치:** `evidence/`(PNG 3장, `analyze.txt`, `test.txt`, `-exit.txt`), 테스트 코드 `test/widget_test.dart`·`test/golden_test.dart`.
- **다음 한 행동:** 개인 PC의 에뮬레이터에서 같은 순서(초기 → 완료 → 취소)를 손으로 눌러 **기기 화면 캡처**를 남기고, 이 문서의 "미실행" 항목을 갱신한다.
