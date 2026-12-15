# 📝 Week 06 — 로딩·성공·실패가 구분되는 비동기 공지 앱

- **제출자:** 김문영 (2023136045) · [@kimfocus](https://github.com/kimfocus)
- **저장소:** https://github.com/kimfocus/Mission (`week6/`)
- **프로젝트:** `week6_notice` — 강의 제공 `06주차/실습자료/starter_main.dart`의 구조와 모의 서비스를 유지하고 `loadNotice()`의 TODO 3곳만 완성
- **확인 환경:** Flutter 3.24.5 / Dart 3.5.4 · Linux x86_64 컨테이너 · 2026-12-15 (KST)

## 1. 제출 목록 대응

| 과제가 요구한 것 | 제출물 |
|---|---|
| 구현한 `lib/main.dart`와 재현 가능한 실행 방법 | [`lib/main.dart`](lib/main.dart) · 아래 6장 실행 방법 |
| AC1–AC5의 실제 관측과 통과·실패·미검증 표시 | [`ac_check.md`](ac_check.md) 1장 |
| 로딩·성공·실패·재시도 화면과 중복 클릭 전후 요청 횟수 | `evidence/ac1_initial.png`~`ac5_single.png` 6장 · `ac_check.md` 2장 |
| 실제 요청 A/B, 사용 모델, 응답 차이, 선택 이유 | [`prompt_comparison.md`](prompt_comparison.md) |
| 도구 계약, analyze 원문과 종료 코드 | [`tool_contract.md`](tool_contract.md) · `evidence/analyze.txt`(+`-exit.txt`) |
| 자신의 설명: await 전후 상태, 오류 처리, 결과 검증의 한계 | [`learning.md`](learning.md) |
| 개인 GitHub 저장소와 제출 commit 링크 | https://github.com/kimfocus/Mission/tree/main/week6 · 커밋 `6ab35a7` |

## 2. 수정한 곳 (범위를 지켰는가)

`lib/main.dart`의 `loadNotice()` 안 **TODO 세 곳만** 채웠다.

| TODO | 바꾼 내용 |
|---|---|
| `TODO_START` | 임시값 `LoadStatus.idle` → `LoadStatus.loading` (이전 결과·오류를 지우는 코드는 제공된 그대로) |
| `TODO_SUCCESS` | `_notice = text; _status = LoadStatus.success;` |
| `TODO_FAILURE` | `_error = '공지를 불러오지 못했습니다.'; _status = LoadStatus.failure;` |

바꾸지 않은 것: `fetchNotice`(모의 서비스, 1초 지연, `NOTICE_UNAVAILABLE`), `_failNext` 동작, `_requestCount` 증가 위치, 화면 구조·문구, `mounted` 검사, 중복 요청 차단, `debugPrint`. **새 패키지 없음**(`pubspec.yaml` 의존성 변화 없음).

- **분석 설정 변경 1건:** 선택 활동 예제 `optional/stream_controller.dart`·`optional/isolate_native.dart`는 콘솔에서 `dart run`으로 실행하며 결과를 `print`로 출력하는 것이 목적이라, 앱 코드와 같은 린트(`avoid_print`)가 어긋난다. 두 파일을 고치지 않고 `analysis_options.yaml`의 `analyzer.exclude`에 `optional/**`를 넣어 **앱 코드 분석 결과와 섞이지 않게** 했다(이유를 그 파일에 주석으로 적었다).

> 코드를 읽으며 확인한 사실: `_failNext`는 요청 뒤 **자동으로 꺼지지 않는다**(`final fail = _failNext;`로 복사만 한다). 그래서 AC4의 재시도 성공은 스위치를 OFF로 되돌린 뒤 확인해야 한다 — `ac_check.md` 1장에 적었다.

## 3. AC1–AC5 결과 요약

| AC | 기대 행동 | 판정 | 증거 |
|---|---|---|---|
| AC1 | 요청 직후 loading, 스피너, 버튼 잠금, 이전 결과 제거 | **통과** | `evidence/ac2_loading.png` |
| AC2 | 1초 뒤 success, 공지 본문, 스피너 종료, 버튼 활성 | **통과** | `evidence/ac3_success.png` |
| AC3 | 실패 스위치 ON → failure, `공지를 불러오지 못했습니다.`, `다시 시도` | **통과** | `evidence/ac4_failure.png` |
| AC4 | OFF로 되돌리고 재시도 → 새 loading 뒤 success, 이전 오류 제거 | **통과** | `evidence/ac5_retry.png` |
| AC5 | 로딩 중 연타 → 버튼 잠김, 요청 횟수 1 유지 | **통과** | `evidence/ac5_single.png` |

- 판정 근거는 모두 **위젯 테스트가 읽은 값**이다(`Key('status')`, `Key('requests')`, 버튼 `onPressed`). 에뮬레이터·실기기에서 눈으로 본 결과는 **미검증**이다(`ac_check.md` 3장).
- 6개 테스트(제공 테스트 3 + 캡처 테스트 3) 전부 통과, 실패 0.

## 4. 요청 A/B 비교 (요약)

| | 요청 A (기능만) | 요청 B (코드·AC·도구 계약 제공) |
|---|---|---|
| 쓰인 모델 | 이 작업을 함께한 AI 에이전트(Claude 계열) | 같은 모델, 독립된 새 대화 |
| 실제 이름·범위 | ✗ 일반론, 이미 있는 `mounted` 검사를 "넣어라"고 중복 지시 | ✓ `_notice`·`_error`·`_failNext` 등 실제 이름, 세 곳만 |
| AC·검증 구분 | ✗ AC 번호 없음, "테스트 + 눈으로" | ✓ AC별 테스트/캡처/analyze 구분 |
| 선택 | **B** — 같은 계획을 실제 코드에 바로 적용할 수 있었다 | |

자세한 응답 요지와 평가표: [`prompt_comparison.md`](prompt_comparison.md). 다른 AI 도구와의 비교는 **미실행**.

## 5. 검증 결과

| 명령 | 결과 | 종료 코드 | 원문 |
|---|---|---|---|
| `flutter pub get` | `Got dependencies!` | 0 | [`evidence/pub-get.txt`](evidence/pub-get.txt) |
| `flutter analyze` | `No issues found!` (2026-12-15 13:00:50 KST, 4.1s) | 0 | [`evidence/analyze.txt`](evidence/analyze.txt) · [`evidence/analyze-exit.txt`](evidence/analyze-exit.txt) |
| `flutter test --concurrency=1` | **6개 통과** | 0 | [`evidence/test.txt`](evidence/test.txt) · [`evidence/test-exit.txt`](evidence/test-exit.txt) |
| `flutter test --update-goldens test/golden_test.dart` | 캡처 6장 생성 | 0 | [`evidence/golden-update.txt`](evidence/golden-update.txt) |
| `dart run optional/stream_controller.dart` (선택) | `single: 1,2` / `broadcast: 3 / 3` | 0 | [`evidence/optional-stream.txt`](evidence/optional-stream.txt) |
| `dart run optional/isolate_native.dart` (선택) | `main: main` / `worker: chapter9-worker` / `sum: 5050` | 0 | [`evidence/optional-isolate.txt`](evidence/optional-isolate.txt) |

## 6. 실행 방법 (재현)

```bash
cd week6
flutter pub get
flutter test --concurrency=1                                # 전체 6건
flutter test --update-goldens test/golden_test.dart         # evidence/*.png 재생성
flutter analyze
flutter run                                                  # 기기·에뮬레이터가 있는 PC에서
```

## 7. 제출 전 확인 (과제 표)

| 기준 | 확인 결과 |
|---|---|
| 비동기 이해 | `learning.md` 1·3·4·5장 — Future/Stream 차이, await 전후 상태, 동시성/병렬성, `async`가 isolate로 옮기지 않음 |
| 기능 | AC1–AC5 통과(테스트 6건) · 실패 뒤 복구(AC4) 포함 |
| 수정 범위 | 모의 서비스·화면 구조 유지, 패키지 추가 없음 — `git show --stat 6ab35a7`으로 확인 |
| 프롬프트 | 공통 조건 유지, 실제 응답 차이를 근거로 비교(`prompt_comparison.md`) |
| 도구 | 목적·입력·출력·오류·권한·실행 기록(`tool_contract.md`) |
| 학습 기록 | 자신의 이해·한계·미검증 구분(`learning.md` 6장) |

## 8. 미실행 / 한계

| 항목 | 상태 | 이유 |
|---|---|---|
| 에뮬레이터·실기기에서 AC1~AC5 육안 확인 | **미실행** | 디스플레이·Android SDK 없음 |
| 실제 1초 벽시계 대기 | **미검증** | 테스트는 가상 시간(`pump`)으로 진행 |
| 브라우저(Chrome) 실행 | **미실행** | Chrome 실행 파일 없음 |
| 속도 개선 측정 | **하지 않음** | isolate 예제는 결과만 확인했고 속도를 재지 않았다 |
| `evidence/*.png`의 성격 | 위젯 테스트 렌더링 캡처 | 에뮬레이터·실기기 캡처가 아니다 |
