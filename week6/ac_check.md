# AC 검증표 — 6주차 비동기 공지 앱

- 관측 도구: `flutter test --concurrency=1` (위젯 테스트가 실제 앱 위젯을 렌더하고 `Key('status')`·`Key('requests')`·버튼 상태를 직접 읽음)
- 관측 시각: 2026-12-15 13:01:52 KST · 결과 `All tests passed!` (6개) · 로그 [`evidence/test.txt`](evidence/test.txt)
- **이 표의 "관측"은 위젯 테스트 렌더링에서 읽은 값이다. 에뮬레이터·실기기 화면은 확인하지 않았다(3장).**

## 1. AC1~AC5

| AC | 재현 순서 | 기대 행동 | 실제 관측 (위젯 테스트) | 판정 | 증거 |
|---|---|---|---|---|---|
| **AC1** | 실패 스위치 OFF에서 `공지 불러오기` 1회 | 즉시 loading, 진행 표시, 버튼 잠금, 이전 결과·오류 제거 | `상태: loading`, `요청 횟수: 1`, `CircularProgressIndicator` 1개, `FilledButton.onPressed == null`(잠김), 스위치도 비활성 | **통과** | `evidence/ac2_loading.png` |
| **AC2** | 1초 대기 | success, 공지 본문, 로딩 종료, 버튼 활성 | `상태: success`, `6주차 실습 자료가 열렸습니다.` 1건, 스피너 0개, `onPressed != null` | **통과** | `evidence/ac3_success.png` |
| **AC3** | `실패 상황 만들기` ON으로 요청 | failure, 안내 문구, `다시 시도`, 로딩 종료 | `상태: failure`, `공지를 불러오지 못했습니다.` 1건, `다시 시도` 1건, 스피너 0개 | **통과** | `evidence/ac4_failure.png` |
| **AC4** | 실패를 OFF로 되돌리고 재시도 | 새 loading 뒤 success, 이전 오류 제거 | 재시도 직후 `상태: loading`이고 `공지를 불러오지 못했습니다.` 0건(이전 오류 제거), 1초 뒤 `상태: success`, `요청 횟수: 2` | **통과** | `evidence/ac5_retry.png` |
| **AC5** | 로딩 중 `공지 불러오기` 연속 클릭 | 버튼 잠김, 요청 횟수 한 번만 증가 | 로딩 중 2회 더 탭 → `상태: loading` 유지, `요청 횟수: 1` 그대로, 완료 뒤에도 `요청 횟수: 1` | **통과** | `evidence/ac5_single.png` |
| 초기 상태 | 앱 시작 | idle, 요청 0, 안내 문구 | `상태: idle`, `요청 횟수: 0`, `버튼을 눌러 공지를 불러오세요.` | **통과** | `evidence/ac1_initial.png` |
| 확장 | 로딩 중 화면 제거 | 예외 없음 | `tester.takeException() == null` (제공 테스트 3번째) | **통과** | [`evidence/test.txt`](evidence/test.txt) |

### 실패 스위치의 실제 의미 (코드를 먼저 읽고 시나리오를 맞춤)

`_failNext`는 요청을 보낼 때 `final fail = _failNext;`로 **복사**해 쓰고, 요청이 끝난 뒤 **저절로 꺼지지 않는다.** 부제("켜면 다음 요청이 실패합니다.")와 달리 스위치를 켜 둔 동안에는 모든 요청이 실패한다. 그래서 AC4의 "재시도 성공"은 스위치를 **다시 눌러 OFF로 되돌린 뒤** 재시도하는 순서로 확인했다. 이 동작은 제공 코드의 계약이고 수정 범위(=`loadNotice()`의 TODO 3곳) 밖이므로 **고치지 않았다.**

## 2. 중복 클릭 전후 요청 횟수

| 단계 | 누른 횟수 | `요청 횟수:` 표시 | 근거 |
|---|---|---|---|
| 시작(idle) | 0 | `요청 횟수: 0` | `_requestCount = 0` |
| `공지 불러오기` 1회 | 1 | `요청 횟수: 1` | `loadNotice()` 진입 시 `_requestCount += 1` |
| 로딩 중 2회 더 연타 | 총 3 | `요청 횟수: 1` 유지 | 함수 첫 줄 `if (_status == LoadStatus.loading) return;` + `onPressed: loading ? null : loadNotice` |
| 완료(success) 뒤 | 총 3 | `요청 횟수: 1` | 연타 호출은 첫 줄에서 반환되어 `fetchNotice`가 1회만 실행됨 |

## 3. 에뮬레이터·실기기 관측 (별도)

| 항목 | 상태 | 비고 |
|---|---|---|
| 실기기·에뮬레이터에서 AC1~AC5 육안 확인 | **미검증** | 이 작업 환경에는 디스플레이·Android SDK가 없다(`flutter doctor` ✗) |
| `evidence/*.png`의 성격 | **위젯 테스트 렌더링 캡처** | `flutter test --update-goldens test/golden_test.dart`가 실제 위젯을 렌더해 만든 PNG |
| 실제 1초 벽시계 대기 | **미검증** | 테스트는 `pump(Duration(seconds: 1))`로 가상 시간을 진행한다 |
| 손가락 연타의 입력 처리 | **미검증** | 테스트는 `tester.tap` 3회이며, 실제 터치 이벤트·시각 피드백은 확인하지 않았다 |
| 기기별 글꼴·레이아웃 차이 | **미검증** | 캡처는 `NotoSansKR`을 테스트에 등록해 만든 화면이다 |

실기기 확인 절차: `cd week6 && flutter run` → 초기 → `공지 불러오기`(성공) → 스위치 ON → 요청(실패) → 스위치 OFF → `다시 시도`(성공) → 로딩 중 연타.

## 4. 증거 파일 ↔ AC

| 파일 | 보여 주는 것 | AC |
|---|---|---|
| `evidence/ac1_initial.png` | idle, 요청 0, 안내 문구, 활성 버튼 | 초기 상태 |
| `evidence/ac2_loading.png` | loading, 요청 1, 스피너, 회색(잠긴) 버튼·스위치 | AC1 |
| `evidence/ac3_success.png` | success, 본문, 요청 1, 스피너 없음 | AC2 |
| `evidence/ac4_failure.png` | failure, 실패 안내, `다시 시도`, 스위치 ON | AC3 |
| `evidence/ac5_retry.png` | 재시도 뒤 success, 요청 2, 이전 오류 없음 | AC4 |
| `evidence/ac5_single.png` | 로딩 중 연타에도 요청 1 유지 | AC5 |
| `evidence/analyze.txt` (+`-exit.txt`) | analyze 원문과 종료 코드 0 | 도구 계약 |
| `evidence/test.txt` (+`-exit.txt`) | 6개 테스트 통과, 종료 코드 0 | AC 검증 근거 |
