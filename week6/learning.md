# 학습 기록 — 6주차 비동기 공지 앱

작성: 김문영 (2023136045) · 2026-12-15 (KST)

## 1. await 전후에 무엇이 달라졌나

| 시점 | `_status` | `_notice` | `_error` | 화면 |
|---|---|---|---|---|
| `loadNotice()` 시작 직후, `await` **전** | `loading` (setState로 먼저 바꿈) | `null` (이전 결과 지움) | `null` (이전 오류 지움) | 스피너 + `공지를 불러오는 중입니다.`, 버튼 비활성 |
| `await fetchNotice(...)` **뒤**(성공) | `success` | `'6주차 실습 자료가 열렸습니다.'` | `null` | 본문 표시, 스피너 없음, 버튼 활성 |
| `await` **뒤**(예외) | `failure` | `null` | `'공지를 불러오지 못했습니다.'` | 안내 문구, 버튼 `다시 시도` |

- 핵심: `await` **전에** `loading`으로 바꿔 두기 때문에 1초 동안 화면이 "기다리는 중"임을 보여 줄 수 있다. `await` 뒤의 `setState`는 결과를 반영하는 두 번째 갱신이다.
- `await` 뒤에는 `if (!mounted) return;`으로 화면이 이미 사라졌는지 먼저 확인한다. 그렇지 않으면 사라진 State에 `setState`를 호출해 예외가 난다(제공 테스트 3번째가 이 경우를 확인한다).

## 2. 오류를 잡은 뒤 사용자에게 무엇을 보여 주나

- 개발자용 정보(`NOTICE_UNAVAILABLE` 예외 문자열)는 `debugPrint('NOTICE_LOAD_FAILED: $error')`로 **로그에만** 남기고, 화면에는 사용자가 이해할 수 있는 `공지를 불러오지 못했습니다.`를 보여 준다.
- 실패 상태에서는 같은 버튼이 `다시 시도`로 바뀌어 다음 행동을 알려 준다. 재시도는 `loading`을 다시 거치므로 이전 오류 문구가 먼저 사라진다(AC4).

## 3. Future와 Stream의 차이, 공지 요청에 Future가 맞는 이유

- **Future**는 "한 번 끝나는 값"이다(성공 값 또는 오류). `await`하면 그 한 번의 결과를 기다린다.
- **Stream**은 "시간에 따라 여러 번 오는 값의 흐름"이다. `listen`으로 구독하고, `close`/`cancel`로 정리한다.
- 공지 요청은 **한 번 요청해서 한 번의 결과(문자열 하나)** 를 받는다. 여러 번 갱신되는 흐름이 아니므로 Future가 맞다. 공지가 실시간으로 갱신되어야 한다면 Stream(또는 여러 번의 Future)이 필요하다.

## 4. 동시성과 병렬성의 차이

- **동시성(concurrency):** 여러 작업이 "동시에 진행되는 것처럼" 겹쳐서 처리된다. 한 스레드에서 이벤트 루프가 작업을 번갈아 실행한다.
- **병렬성(parallelism):** 실제로 여러 코어에서 **동시에** 실행된다(별도 isolate/스레드).
- 이 앱은 1초 기다리는 동안 화면 애니메이션과 버튼 입력이 계속 처리된다(동시성). 하지만 계산이 여러 코어로 나뉘어 빠라진 것은 아니다(병렬성 아님).

## 5. `async`를 붙였다고 계산이 다른 isolate로 옮겨 가나

- **아니다.** `async`/`await`는 "기다리는 동안 다른 일을 할 수 있게" 실행 순서를 바꿀 뿐, 같은 isolate(같은 스레드, 같은 이벤트 루프)에서 실행된다.
- CPU를 많이 쓰는 계산(예: 큰 JSON 파싱)은 `await`로 해결되지 않는다. 그때는 `Isolate.run`처럼 별도 isolate로 옮겨야 한다. 단, isolate 사이에서는 값을 복사해 주고받아야 한다.

## 6. 결과를 어떻게 검증했고, 무엇을 검증하지 못했나 (한계)

- 검증한 것: `flutter test --concurrency=1` 6건 통과(`notice_test.dart` 3 + 캡처 3), `flutter analyze` 오류 0. 화면 6장을 위젯 테스트 렌더링으로 남겼다.
- 검증하지 못한 것: ① 실제 기기·에뮬레이터에서 손가락으로 누른 결과(디스플레이 없음) ② 실제 1초 벽시계 대기(테스트는 `pump(Duration(seconds: 1))`로 가상 시간을 진행) ③ 브라우저에서의 화면(Chrome 없음) ④ 다른 AI 도구와의 응답 비교.
- 그래서 "테스트가 통과했다"와 "기기에서 잘 보인다"를 섞어 쓰지 않았다.

## 7. 선택 활동 — 실제 실행 출력 (Linux x64, `dart run`)

```text
$ dart run optional/stream_controller.dart
single: 1,2
broadcast: 3 / 3
흐름과 구독 정리 완료
(종료 코드 0 — evidence/optional-stream.txt)

$ dart run optional/isolate_native.dart
main: main
worker: chapter9-worker
sum: 5050
(종료 코드 0 — evidence/optional-isolate.txt)
```

| 기록 | 자신의 관측 |
|---|---|
| 단일 구독 결과 | `1,2` — 구독 후에 보낸 값 두 개를 순서대로 받았고, `close()` 뒤 `onDone`이 불려 `Completer`가 완료됐다 |
| broadcast의 두 구독 결과 | `3 / 3` — 두 구독이 같은 값을 각각 받았다. **구독 전에 보낸 `0`은 받지 않았다**(broadcast는 구독 전 이벤트를 저장하지 않는다) |
| isolate 결과와 이름 | `main: main`, `worker: chapter9-worker`, `sum: 5050` — 별도 isolate에서 계산해 값만 돌려받았다. 실행 플랫폼은 **Dart VM(`dart run`, Linux x64)** 이며 브라우저가 아니다 |
| 미검증 항목 | **속도 개선은 측정하지 않았다**(측정한 것처럼 쓰지 않는다). 웹에서의 `compute` 동작도 실행하지 않았다 — 이 환경에 Chrome이 없다 |
