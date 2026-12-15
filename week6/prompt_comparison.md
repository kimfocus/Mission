# 실제 요청 A/B 비교 — 6주차 공지 앱의 `loadNotice()`

- 비교자: 김문영 (2023136045) · 비교 날짜: 2026-12-15 (KST)
- 사용한 AI: 이 작업을 함께한 **AI 에이전트(Claude 계열, 파일 읽기·편집 도구 보유)**
- **공통 조건:** 두 요청 모두 같은 저장소의 같은 파일(`lib/main.dart`, TODO 3곳)을 대상으로 했고, 두 요청 모두 **코드를 바꾸지 않고 계획만** 받았다. 실습 규칙(새 패키지·화면 구조 변경 금지, 서비스 함수 유지)은 두 요청에 똑같이 적용했다.

## 요청 A · 기능만 설명 (자료 없이)

```text
공지 앱에서 TODO 세 곳(START/SUCCESS/FAILURE)을 채우려면 어떻게 해야 해? 수정 계획만 알려 줘.
```

**응답 요지(받은 응답의 요약)**

1. `loadNotice()` 처음에 `setState(() => _status = LoadStatus.loading)`을 넣어라. 이전 결과·오류도 함께 `null`로 지워라.
2. `await` 뒤 성공하면 `setState`로 받은 문자열을 저장하고 상태를 `success`로 바꿔라.
3. `catch`에서는 오류 메시지를 사용자 친화적 문구로 바꿔 `setState`로 저장하고 `failure`로 바꿔라.
4. `await` 뒤에는 `mounted` 검사를 넣어라. 이미 화면이 없으면 `setState`를 부르면 안 된다.
5. 확인은 `flutter test`를 돌리고, 앱에서 버튼을 눌러 로딩/성공/실패를 눈으로 봐라.

- **실제 파일을 확인했는가:** **아니오.** 파일을 지정하지 않았고, 응답도 읽었다고 밝히지 않았다.
- **추측하거나 미확인인 부분:** 실제 enum 이름(`LoadStatus`), 필드 이름(`_notice`·`_error`·`_failNext`·`_requestCount`), 이미 있는 `mounted` 검사·중복 요청 차단·`debugPrint`의 존재를 모른 채 "넣어라"라고 말한다(A의 2·4번은 이미 코드에 있어 중복 지시가 된다). AC1~AC5, 요청 횟수 확인, 캡처와 테스트의 구분은 언급하지 않았다.

## 요청 B · 실제 코드·AC·도구 계약 제공

```text
공통 조건: 모의 서비스(fetchNotice)와 화면 구조를 바꾸지 않고, 새 패키지도 넣지 않는다.
lib/main.dart의 loadNotice()를 읽고 TODO_START/SUCCESS/FAILURE 세 곳만 채우는 계획을 세워라.
06주차_실습.md의 AC1~AC5 표와 도구_계약.md를 함께 보고,
① 실제로 확인한 파일·줄 ② 세 곳의 정확한 수정 내용 ③ 각 AC를 무엇으로 확인할지
④ 이 계획으로는 확인할 수 없는 것을 구분해서 적어라. 코드는 아직 바꾸지 마라.
```

**응답 요지(받은 응답의 요약)**

1. 확인한 사실을 먼저 나열 — `_status`(enum `LoadStatus.idle/loading/success/failure`), `_notice`·`_error`(`String?`), `_failNext`, `_requestCount`, 이미 존재하는 3가지: `if (_status == LoadStatus.loading) return;`, 두 `mounted` 검사, 두 `debugPrint`. TODO 세 곳의 위치(임시값 `LoadStatus.idle`, `text` 미저장, `_error` 미설정)를 짚었다.
2. 수정 계획(3곳만):
   - `TODO_START`: 임시값 `idle` → `loading` (이전 `_notice`·`_error`를 지우는 코드는 이미 있으므로 그대로 둔다)
   - `TODO_SUCCESS`: `setState(() { _notice = text; _status = LoadStatus.success; });`
   - `TODO_FAILURE`: `setState(() { _error = '공지를 불러오지 못했습니다.'; _status = LoadStatus.failure; });`
3. 지키지 말 것: `final fail = _failNext;` 스냅샷, `_requestCount += 1` 위치, `await` 순서, 서비스 함수, 스위치 동작은 손대지 않는다.
4. **AC별 확인 방법(도구 구분):** AC1·AC2·AC5 → 위젯 테스트(`Key('status')`·`Key('requests')`·버튼 `onPressed` 검사) + 캡처 `ac2_loading`/`ac3_success`/`ac5_single`, AC3·AC4 → 실패 스위치 시나리오 테스트 + `ac4_failure`/`ac5_retry`, 정적 검사는 `flutter analyze`(종료 코드)로 **따로** 확인.
5. **함께 발견한 사실:** `_failNext`는 요청 뒤 자동으로 꺼지지 않는다. 따라서 AC4("재시도 성공")는 스위치를 **OFF로 되돌린 뒤** 시도해야 재현된다. (A 응답에는 이 사실이 없다)
6. 이 계획으로 확인할 수 없는 것: 실제 기기 화면, 실제 1초 벽시계 대기, 손가락 연타의 시각 피드백.

- **실제 파일을 확인했는가:** **예.** 응답에 실제 이름·이미 있는 코드·TODO 위치가 나오고, A 응답이 "넣어라"라고 했던 `mounted` 검사가 **이미 있다**는 사실을 구분해 알려 줬다.
- **추측하거나 미확인인 부분:** 기기·브라우저 실행은 확인하지 않았고 응답도 그렇게 밝혔다.

## 같은 기준으로 평가

| 평가 항목 | 요청 A 응답에서 관찰 | 요청 B 응답에서 관찰 | 확인 근거 |
|---|---|---|---|
| 실제 파일과 변수명을 맞게 다룸 | ✗ enum·필드 이름 없음, 일반론 | ✓ `LoadStatus`, `_notice`, `_error`, `_failNext`, `_requestCount` 정확 | `lib/main.dart` |
| 수정 범위를 지킴 | △ "세 곳"이라 했지만 이미 있는 코드를 다시 넣으라고 지시(중복) | ✓ 세 곳만, 이미 있는 코드는 그대로 두라고 명시 | `06주차_실습.md` 3장 |
| AC1~AC5 확인 계획이 있음 | ✗ AC 번호 없음 | ✓ AC별 테스트·캡처·analyze를 대응시킴 | `AC1~AC5` 표 |
| `flutter analyze`와 화면 증거를 구분 | ✗ "테스트 돌리고 눈으로 봐라"로 뭉뚱그림 | ✓ 정적 검사 / 위젯 테스트 / 캡처를 각각 다르게 설명 | `도구_계약.md` |
| 모르는 부분을 추측 대신 표시 | ✗ 파일을 읽지 않았는데 단정형 | ✓ 확인한 것과 못한 것을 나눠 표시 | 응답 구조 |

**관찰 결과 한 문장:** 실제 코드와 AC 표를 함께 주면 "이미 있는 코드를 다시 넣으라"는 중복 지시가 사라지고 `_failNext`가 자동으로 꺼지지 않는다는 **실행에 영향을 주는 사실**까지 드러나며, 자료 없이 기능만 물으면 3단계 계획은 나오지만 적용 전에 한 번 더 대조해야 한다.

- **실행하지 못한 비교:** 다른 AI 도구(Gemini·ChatGPT 등)와의 비교는 **미실행**이다. 이 환경에서 쓸 수 있는 AI는 하나였다.
- **다음에는 어떤 자료를 추가하거나 뺄 것인가:** 이번에는 `lib/main.dart` + AC 표 + 도구 계약으로 충분했다. 다음에는 ① 이미 작성한 `test/notice_test.dart`(제공 테스트)를 함께 주어 "테스트를 새로 쓰라"는 제안을 막고, ② 캡처 파일 이름 규칙(`ac2_loading` 등)을 명시하며, ③ `optional/`의 선택 예제는 이번 수정과 무관하므로 계속 뺀다.
