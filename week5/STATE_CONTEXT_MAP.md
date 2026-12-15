# 상태 계약과 컨텍스트 지도 — 5주차 완료·취소

- 대상 코드: [`lib/main.dart`](lib/main.dart) (`TaskPage` / `_TaskPageState`)
- 작성: 김문영 (2023136045)
- 이 문서의 이름·값은 모두 **실제 코드에서 읽은 것**이다(추측 이름 없음).

## 1. 상태 계약

| 값 | 원본/계산 | 초기값 | 변경 이벤트 | 읽는 화면 | 소유자 |
|---|---|---|---|---|---|
| 완료 여부 `_done[i]` | **원본** | `[false, false]` (두 항목 모두 미완료) | `TextButton` 탭 → `_toggleDone(i)` → `setState` 안에서 `_done[index] = !_done[index]` | 목록 아이콘(`check_circle`/`radio_button_unchecked`), 제목 취소선, 버튼 문구(`취소`/`완료`), 위쪽 `남은 할 일` 숫자 | `_TaskPageState` (화면이 직접 소유) |
| 남은 할 일 수 `_remaining` | **계산** | `_done`에서 계산되므로 별도 초기값 없음 → 첫 화면 2 | `_done`이 바뀌면 `build` 때마다 다시 계산 | 위쪽 `남은 할 일: $_remaining` | 별도 저장 없음 (`get _remaining` → `_done.where((done) => !done).length`) |
| 할 일 제목 `_titles` | 원본(읽기 전용) | `['5주차 강의 복습', '상태 흐름도 작성']` | 이번 범위에서는 바뀌지 않음(`final`) | 목록 제목 | `_TaskPageState` |

- **"누가 상태를 소유하는가"**: 완료 여부는 `_TaskPageState`(위젯의 State)다. 별도 모델 클래스나 전역 상태가 아니므로, 이 화면이 사라지면 상태도 사라진다.
- **"계산값을 원본으로 중복 저장하지 않는다"(AC4)**: `_remaining`은 `int` 필드가 아니라 `get`이다. 완료 여부만 바꾸면 숫자는 자동으로 따라온다.

## 2. 상태 흐름도

```text
사용자 입력            이벤트 함수          원본 상태 변경        계산값             화면 표시
─────────────          ─────────────        ─────────────        ──────────         ─────────────────────────
목록의 '완료' 탭  →    _toggleDone(index) →  _done[index] 반전 →  _remaining 계산 →  아이콘·취소선·버튼 문구·남은 수
(TextButton)           (setState 안)         (List<bool>)         (where().length)   (4곳이 같은 프레임에 갱신)

'취소' 탭        →    _toggleDone(같은 index) →  같은 값 반전(원복) →  재계산      →  같은 4곳이 원복
```

## 3. 파일·화면·상태·데이터 지도

| 범주 | 이번 기능의 최소 관련 대상 | 변경 시 다시 확인할 것 |
|---|---|---|
| 파일 | `lib/main.dart` 하나 (앱 전체가 이 파일에 있다) | `_done`·`_remaining`·`_toggleDone`과 `ListTile`의 세 표시(leading/title/trailing) |
| 화면 | `TaskPage` (→ `_TaskPageState.build`) | 상단 `남은 할 일` 텍스트, 두 개의 `Card`/`ListTile` |
| 상태 | `_done`(원본), `_remaining`(계산) | `_done`의 길이와 `_titles`의 길이가 같은지(`i` 인덱스 사용) |
| 데이터 | 할 일 제목 목록 `_titles`, 완료 여부 `_done` | 제목을 추가하면 `_done`에도 같은 길이의 값을 넣어야 한다 |
| 증거 | `evidence/ac1-initial.png`, `ac2-done.png`, `ac2-undone.png`, `analyze.txt`, `test.txt` | 캡처 순서(초기 → 완료 → 원복)와 파일 이름이 AC 번호와 맞는지 |

## 4. 변경 영향 (요구: "완료 버튼을 다시 누르면 미완료로 돌아온다")

- 바꿀 코드: `_toggleDone`은 **이미 역동작을 포함한다**(`_done[index] = !_done[index]`). 같은 버튼을 두 번째로 누르면 같은 경로로 값이 되돌아간다. 새 함수를 만들지 않는다.
- 재검증할 화면: 첫 항목의 아이콘(체크 ↔ 빈 동그라미), 제목 취소선, 버튼 문구(`취소` ↔ `완료`), 위쪽 숫자(2 → 1 → 2). → `evidence/ac1-initial.png` → `ac2-done.png` → `ac2-undone.png` 세 장으로 확인.

## 5. 앱을 완전히 다시 시작하면

`_done`은 State의 메모리 값이므로 앱을 완전히 다시 시작하면 `[false, false]`로 돌아온다. 5주차 범위에는 저장(SharedPreferences·DB)이 없으므로 이 동작이 정상이다.
