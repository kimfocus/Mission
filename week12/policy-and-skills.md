# 프로젝트 정책과 스킬 — 사용 경로와 적용 결과 (12주차)

- 작성: 김문영 (2023136045) · 2026-12-15 (KST)
- 앱 폴더: [`../week10/`](../week10/)
- 과제 요구: "프로젝트 정책과 스킬을 사용한 경로와 적용 결과를 설명한다"

## 1. 만든 파일과 경로

| 종류 | 실제 경로 | 역할 |
|---|---|---|
| **정책 파일** | [`week10/AGENTS.md`](../week10/AGENTS.md) | 이 앱에서 항상 지킬 기준: 요구사항 확인 · 변경 범위 · 검사 순서 · 기록 형식 · 하지 않을 것 |
| **스킬** | [`week10/.agents/skills/prd-check/SKILL.md`](../week10/.agents/skills/prd-check/SKILL.md) | PRD와 구현을 대조하고 `IMPLEMENTATION.md`를 갱신하는 **반복 절차**(요구사항 ID → 코드 위치 → 실행 → 기록) |
| **구현 현황** | [`week10/IMPLEMENTATION.md`](../week10/IMPLEMENTATION.md) | 요구사항 ID·AC별 상태·코드 위치·검사 결과·남은 일 |

- 이름 규칙: 정책 파일은 `GEMINI.md` 또는 `AGENTS.md` 중 하나를 고르라고 안내되어 있어 **`AGENTS.md`** 를 골랐다(도구 중립적인 이름).
- 스킬은 `.agents/skills/prd-check/SKILL.md` 경로에 두고, 머리말에 `name: prd-check` · `description`(언제 쓰는지)을 넣었다.
- 별도 규칙 파일(`.agents/rules/*.md`)은 만들지 않았다 — 정책 내용이 `AGENTS.md` 한 파일로 충분했고, 같은 내용을 중복해 두면 어느 쪽이 최신인지 헷갈린다.

## 2. 실제로 사용한 경로 (이번 주 작업 순서)

| 단계 | 무엇을 했나 | 도구/근거 |
|---|---|---|
| ① | 앱 폴더(`week10/`)에서 **`AGENTS.md`를 먼저 읽고** 기준을 확인 | `week10/AGENTS.md` 1~5장 |
| ② | `docs/PRD.md`에서 요구사항 ID(R1~R10)와 AC1~AC8 문장을 그대로 인용 | `docs/PRD.md` 4·8장 |
| ③ | "PRD와 현재 코드의 차이를 정리해 줘. 아직 수정하지 마." → **차이 3건** 확인(아래 3장) | PRD ↔ `lib/` 대조 |
| ④ | `prd-check` 스킬 절차대로 **R6(주간 요약)** 을 확인 → 미구현 판정 | `.agents/skills/prd-check/SKILL.md` 1~4단계 |
| ⑤ | 계획대로 **R6 구현 + R1 기준 수정 + AC7 추가** (한 번에 한 행동씩) | `lib/widgets/weekly_bars.dart`, `lib/screens/today_screen.dart` |
| ⑥ | `dart format lib test` → `flutter analyze` → `flutter test --concurrency=1` 실행 | 종료 코드 0/0/0, 로그 `week10/evidence/` |
| ⑦ | 스킬 6단계대로 **`IMPLEMENTATION.md` 갱신**(상태·코드 위치·근거·남은 일) | `week10/IMPLEMENTATION.md` |

## 3. 정책·스킬이 실제로 바꾼 것 (적용 결과)

| 정책/스킬 항목 | 이것이 없었다면 | 실제로 어떻게 작동했나 | 결과 |
|---|---|---|---|
| 정책 1: "PRD ID와 AC를 먼저 읽는다" | 화면을 먼저 고치고 요구를 나중에 맞춘다 | R1("오늘")과 코드(전체 합산)의 **불일치를 먼저 발견** | 결함 수정(`sessionsOn`) |
| 정책 2: "계산은 `study_stats.dart` 한 곳" | 화면마다 계산이 흩어져 값이 어긋난다 | 주간 막대도 `minutesByWeekday`를 그대로 사용 | 중복 계산 0 |
| 정책 3: "검사 순서 format → analyze → test" | 테스트만 돌리고 형식·경고를 놓친다 | 4단계를 매번 같은 순서로 실행 | analyze 0, test 12건 통과, format 변경 0 |
| 정책 3: "실행하지 않은 검사는 미실행" | 테스트 통과를 기기 확인으로 오해 | 기기 실행을 모든 문서에서 **미실행(이유)** 으로 표기 | 문서 신뢰도 유지 |
| 스킬 1단계: "모호하면 질문, 임의 해석 금지" | AC7 문구를 임의로 만들어 PRD와 어긋난다 | 빈 상태 문구를 PRD에 먼저 적고 AC7로 고정 | PRD·코드·테스트 문구 일치 |
| 스킬 3단계: "키로 읽는다" | 같은 문자열이 주간 카드와 요약 카드에 있어 테스트가 깨진다 | `Key('total')`·`Key('percent')`로 단언 | AC7 테스트가 실제로 `0분` 중복 문제를 잡아냄 |
| 스킬 6단계: "IMPLEMENTATION 갱신" | 무엇이 확인됐고 무엇이 미실행인지 사라진다 | R1~R10·AC1~AC8 상태표를 이번 주에 갱신 | `IMPLEMENTATION.md` |

## 4. 확인하지 못한 것 (미실행·미확인)

| 항목 | 상태 | 이유 |
|---|---|---|
| Antigravity 앱에서 프로젝트 연결·Settings > Customizations에서 규칙 확인 | **미실행** | 이 작업 환경에는 Antigravity가 설치되어 있지 않고 GUI가 없다. 정책·스킬 파일은 **파일로 존재**하며, 위 2장의 절차는 이 에이전트가 같은 순서로 수행했다 |
| `/prd-check` 처럼 슬래시로 스킬을 직접 호출 | **미실행** | 도구별 UI 기능이라 이 환경에서 확인할 수 없다 |
| 다른 모델·도구에서 정책 파일이 자동으로 읽히는지 | **미확인** | 파일 경로·이름만 안내대로 맞췄고, 도구별 자동 인식은 확인하지 않았다 |
| Artifact Review Policy·Local Permissions 화면 | **미확인** | GUI 없음. 문서 기준(`AGENTS.md`)과 도구 권한 설정은 역할이 다르다는 점만 문서에 적어 두었다 |

## 5. 다음 사람(또는 다음 대화)에게

```text
week10/AGENTS.md를 먼저 읽고, week10/docs/PRD.md와 week10/IMPLEMENTATION.md를 대조해
R6의 남은 일(주간 막대의 주 경계)부터 계획해 줘. 적용한 정책·스킬의 경로도 함께 알려 줘.
```

이렇게 시작하면 읽을 문서(`AGENTS.md` → `PRD.md` → `IMPLEMENTATION.md`)와 이어서 할 작업(주간 막대 주 경계)이 바로 정해진다.
