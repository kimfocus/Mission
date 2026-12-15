# 📝 Week 05 — 상태 기능과 작업 컨텍스트

- **제출자:** 김문영 (2023136045) · [@kimfocus](https://github.com/kimfocus)
- **저장소:** https://github.com/kimfocus/Mission (`week5/`)
- **프로젝트:** `week05_state_lab` — 강의 제공 `starter_main.dart`의 TODO(AC1)~TODO(AC3) 완성
- **확인 환경:** Flutter 3.24.5 / Dart 3.5.4 · Linux x86_64 컨테이너 · 2026-12-15 (KST)

## 1. 산출물

| 제출물 | 파일 |
|---|---|
| ① 입력에 반응하는 상태 기능 (완료·취소) | [`lib/main.dart`](lib/main.dart) |
| ② 원본/계산을 구분한 상태 계약 + 이벤트→상태→UI 흐름도 | [`STATE_CONTEXT_MAP.md`](STATE_CONTEXT_MAP.md) |
| ③ 파일·화면·상태·데이터를 연결한 컨텍스트 지도 | [`STATE_CONTEXT_MAP.md`](STATE_CONTEXT_MAP.md) 3장 |
| ④ 목표·현재 코드·근거·제약·AC·검증을 정리한 패킷 | [`CONTEXT_PACKET.md`](CONTEXT_PACKET.md) |
| ⑤ 같은 기능의 요청 A/B 비교 | [`PROMPT_COMPARISON.md`](PROMPT_COMPARISON.md) |
| ⑥ 초기·변경·원복 화면, analyze 결과, Git commit | `evidence/ac1-initial.png` · `ac2-done.png` · `ac2-undone.png` · `evidence/analyze.txt` · 커밋 `addeac3` |
| (검증 코드) | [`test/widget_test.dart`](test/widget_test.dart) 3건 · [`test/golden_test.dart`](test/golden_test.dart) 1건(캡처 3장) |

## 2. 상태 기능 요약

- **누가 상태를 소유하는가:** `_TaskPageState`(위젯 State). 한 화면 안에서만 쓰는 비영속 상태라 외부 상태관리 패키지를 쓰지 않았다.
- **원본 vs 계산:** 완료 여부 `_done`(원본, `[false, false]`) / 남은 수 `_remaining`(**계산 getter**, `_done.where((d) => !d).length`) — 별도 저장 없음.
- **이벤트 → 상태 → UI:** `'완료'/'취소'` 탭 → `_toggleDone(index)` → `setState` 안에서 `_done[index]` 반전 → `build` 재실행 → 아이콘·취소선·버튼 문구·상단 숫자 네 곳이 같은 프레임에 갱신.

```text
목록 버튼 탭 → _toggleDone(i) → _done[i] 반전 → _remaining 재계산 → 카드·상단 숫자
```

## 3. 인수 조건과 검증

| AC | 내용 | 검증 | 결과 |
|---|---|---|---|
| AC1 | 초기값과 첫 화면이 일치(항목 2개, 남은 수 2) | `evidence/ac1-initial.png`, `test/widget_test.dart` AC1 | **통과** |
| AC2 | 입력 한 번에 상태와 화면이 함께 바뀜(버튼 문구·아이콘·취소선·숫자) | `evidence/ac2-done.png`, AC2·AC3 테스트 | **통과** |
| AC3 | 역동작으로 값과 화면이 함께 원복(2→1→2) | `evidence/ac2-undone.png`, 같은 테스트 | **통과** |
| AC4 | 계산 가능한 표시값을 별도 원본으로 중복 저장하지 않음 | `_remaining`이 `get`임을 코드로 확인 + 테스트(둘 다 완료 시 0) | **통과** |
| AC5 | 작업 맥락의 파일·제약·AC가 실제 프로젝트와 일치 | `CONTEXT_PACKET.md`·`STATE_CONTEXT_MAP.md` ↔ `lib/main.dart` 대조 | **통과(문서 대조)** |
| AC6 | 두 요청의 응답을 실제 관찰로 비교하고 미확인 항목 구분 | `PROMPT_COMPARISON.md` | **통과(다른 AI 도구 비교는 미실행으로 표시)** |
| AC7 | 상태 기능·컨텍스트 문서·화면 증거·분석 결과가 같은 기능을 가리킴 | 위 파일 전부가 `TaskPage`의 완료·취소를 가리킨다 | **통과** |

## 4. 제출 설명 (과제가 요구한 네 문장)

- **누가 상태를 소유하는가:** `_TaskPageState`가 `_done`을 소유하고, 남은 수는 소유하지 않고 계산한다.
- **AI에게 어떤 자료를 왜 제공했는가:** `lib/main.dart`(실제 TODO 위치와 위젯 구조), `STATE_CONTEXT_MAP.md`(원본/계산 구분), `CONTEXT_PACKET.md`(목표·제약·AC). 이 셋이면 수정 범위를 세 지점으로 좁힐 수 있고, 플랫폼 폴더·`pubspec.yaml`은 무관해 뺐다.
- **실행 증거가 어느 AC를 확인하는가:** `ac1-initial.png`→AC1, `ac2-done.png`→AC2, `ac2-undone.png`→AC3, `test.txt`(3건 통과)→AC4 포함, `analyze.txt`→정적 검사.
- **다음 수정에 무엇을 다시 읽어야 하는가:** `lib/main.dart`의 `_done`·`_remaining`·`_toggleDone`와 `ListTile`의 `leading`/`title`/`trailing`, 그리고 `STATE_CONTEXT_MAP.md` 4장(변경 영향).

## 5. 검증 결과

| 명령 | 결과 | 종료 코드 | 원문 |
|---|---|---|---|
| `flutter analyze` | `No issues found!` (오류 0·경고 0) | 0 | [`evidence/analyze.txt`](evidence/analyze.txt) |
| `flutter test --concurrency=1` | **4개 통과**(동작 3 + 캡처 1), 실패 0 | 0 | [`evidence/test.txt`](evidence/test.txt) |
| 캡처 | `ac1-initial.png`·`ac2-done.png`·`ac2-undone.png` 3장 생성 | 0 | [`evidence/golden-update.txt`](evidence/golden-update.txt) |

## 6. Git

- **커밋:** `addeac3` — `feat: implement task done/undo state and document task context (week5)`
- 범위: `lib/main.dart`, 문서 3종, `test/`, `evidence/`. 새 패키지·화면·저장 없음.

## 7. 미실행 / 한계

| 항목 | 상태 | 이유·재개 조건 |
|---|---|---|
| 에뮬레이터·실기기에서 완료·취소 육안 확인 | **미실행** | Android SDK·디스플레이 없음. 개인 PC에서 `flutter run` |
| 다른 AI 도구(Gemini·ChatGPT)와의 A/B 비교 | **미실행** | 이 환경에서 쓸 수 있는 도구는 하나였다. `PROMPT_COMPARISON.md`에 미검증으로 표시 |
| 앱 재시작 후 상태 | 초기값으로 돌아감(설계상 정상) | 영구 저장은 5주차 범위 밖 |
| `evidence/*.png`의 성격 | 위젯 테스트 렌더링 캡처 | 에뮬레이터·실기기 캡처가 아니다 |
