# 중간평가 준비표 — 1~7주차

범위: 1~7주차. 객관식 25문항 + 주관식 5문항, 총 30문항·30점.
**아래 질문은 복습 예시이며 실제 시험 문제가 아니다.** 정의 암기와 함께 화면·코드·기획 상황에 적용하는 연습을 한다.

상태 표기: `설명 가능` / `예제 적용 가능` / `보완 필요`

| 주차 | 복습할 내용 | 스스로 설명·적용할 질문 | 현재 상태 | 보완 행동·자료 위치 | 확인 계획 |
|---|---|---|---|---|---|
| 1 | 강의·AI 협업·도구 선택 | AI 제안을 검토해야 하는 이유는? | 설명 가능 | [`../week5/PROMPT_COMPARISON.md`](../week5/PROMPT_COMPARISON.md) — 자료를 준 응답과 안 준 응답의 차이 | 12/16 저녁: 두 응답의 차이를 3문장으로 말해 보기 |
| 2 | 환경·진단·실행·Git | `doctor` 성공과 앱 실행 성공은 어떻게 다른가? | 예제 적용 가능 | [`../week2/README.md`](../week2/README.md) 1·2장(doctor ✓인데 `flutter run -d linux` 실패) | 12/17: 내 PC에서 `flutter doctor -v`와 `flutter run`을 따로 실행해 비교 |
| 3 | 요구사항·제약·객체지향 | 기능 요구와 완료조건은 어떻게 연결되는가? | 예제 적용 가능 | [`../week3/FEATURE_CONTEXT.md`](../week3/FEATURE_CONTEXT.md) (AC1~AC3 ↔ `_addGoal`·`_toggleGoal`) | 12/17: AC 하나를 골라 코드 줄과 대응시키기 |
| 4 | 위젯·레이아웃·패턴 | 화면에 맞는 위젯을 어떤 기준으로 고르는가? | 설명 가능 | [`../week4/README.md`](../week4/README.md) 2·3장(위젯 선택표·공식 문서 근거) | 12/18: `Row` vs `Column` vs `ListView` 선택 이유 말하기 |
| 5 | 상태·이벤트·요청 설계 | 사용자 행동 뒤 무엇이 바뀌고 다시 그려지는가? | 예제 적용 가능 | [`../week5/STATE_CONTEXT_MAP.md`](../week5/STATE_CONTEXT_MAP.md) 1·2장 | 12/18: `_done` → `_remaining` 흐름을 그림 없이 설명 |
| 6 | 비동기·도구 계약·프롬프트 | Future와 Stream, 로딩과 실패를 어떻게 구분하는가? | 보완 필요 | [`../week6/learning.md`](../week6/learning.md) 3·4·5장 | 12/19: `Future`/`Stream` 차이 2문장 + `_failNext`가 안 꺼지는 이유 |
| 7 | 앱 기획·컨텍스트 엔지니어링 | 다음 작업에 어떤 자료를 왜 전달하는가? | 예제 적용 가능 | [`context-pack.md`](context-pack.md) 자료표, [`review-handoff.md`](review-handoff.md) | 12/19: 8주차에 전달할 자료 3개를 골라 이유 쓰기 |

## 가장 먼저 보완할 두 항목

1. **6주차 비동기(`보완 필요`)** — `await` 전후 상태 변화와 loading/success/failure 전이를 말로 설명하는 것이 아직 느리다. "공지 앱에서 스위치를 켜 두면 왜 재시도도 실패하는가"를 스스로 답해 보는 것으로 확인한다.
2. **2주차 환경 진단(`예제 적용 가능`, 실행 경험 부족)** — 이 작업 환경에서 기기 실행을 못 했기 때문에 **실행 성공 경험**이 없다. 개인 PC에서 `flutter run`을 직접 성공시켜 "doctor ✓ ≠ 실행 성공"을 몸으로 확인한다.

## 주간 활동 계획 (개인 저장소)

- 주 3~4회, **의미 있는 변경**(문서 보완·코드·테스트·증거)만 커밋한다. 빈 커밋으로 횟수를 채우지 않는다.
- 매주 최소 1회는 `dart format` → `flutter analyze` → `flutter test`를 실행하고 로그를 `evidence/`에 남긴다.
