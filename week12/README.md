# 📝 Week 12 — 피드백 반영·정책과 스킬·구현 현황

- **제출자:** 김문영 (2023136045) · [@kimfocus](https://github.com/kimfocus)
- **저장소:** https://github.com/kimfocus/Mission (`week12/`, 앱 코드는 `week10/`)
- **확인 환경:** Flutter 3.24.5 / Dart 3.5.4 · Linux x86_64 컨테이너 · 2026-12-15 (KST)

## 1. 제출물

| 과제 요구 | 제출물 |
|---|---|
| ① 중간발표 의견과 PRD 반영 내용 정리 | [`feedback-reflection.md`](feedback-reflection.md) — **받은 피드백이 없다는 사실을 먼저 밝히고**, 스스로 찾은 9건의 판단(반영 3 · 가치 문장 수정 1 · 보류/거절 5)을 기록 |
| ② PRD의 사용자 행동 한 가지 구현(또는 막힌 문제의 원인·시도) | **R6 주간 요약 구현** + R1 집계 기준 수정 + AC7 추가 — [`status.md`](status.md), 코드 `week10/lib/widgets/weekly_bars.dart` |
| ③ 프로젝트 정책과 스킬의 사용 경로·적용 결과 | [`policy-and-skills.md`](policy-and-skills.md) · 정책 [`../week10/AGENTS.md`](../week10/AGENTS.md) · 스킬 [`../week10/.agents/skills/prd-check/SKILL.md`](../week10/.agents/skills/prd-check/SKILL.md) |
| ④ 별도 구현 현황 문서(요구사항 ID·상태·근거·남은 일·다음 작업) | [`status.md`](status.md) (요약) + [`../week10/IMPLEMENTATION.md`](../week10/IMPLEMENTATION.md) (상세) |
| ⑤ 코드·문서를 검토해 의미 있는 커밋 | `b11cf68` — `feat: add weekly summary and empty state check (week12)` |

## 2. 이번 주에 실제로 한 일

| 순서 | 일 | 근거 |
|---|---|---|
| 1 | `AGENTS.md`(정책)와 `PRD.md`를 먼저 읽고 요구 ID·AC를 확인 | `week10/AGENTS.md`, `week10/docs/PRD.md` |
| 2 | PRD ↔ 코드 대조로 **차이 3건** 발견 (R6 없음 / R1이 전체 기간 합산 / AC7 없음) | `feedback-reflection.md` 1장 |
| 3 | `prd-check` 스킬 절차대로 R6 확인 → 미구현 판정, 계획 수립 | `policy-and-skills.md` 2장 |
| 4 | R6 주간 막대 구현, `sessionsOn()`으로 오늘 집계, 빈 상태 문구 분리 | `week10/lib/` |
| 5 | AC7·AC8 테스트 추가, 키 기반 단언으로 전환, 날짜 고정(`now`) | `week10/test/` |
| 6 | `format` → `analyze` → `test` 실행, `IMPLEMENTATION.md` 갱신 | 종료 코드 0/0/0 |
| 7 | 커밋 | `b11cf68` |

## 3. 검증 결과

| 검사 | 결과 | 종료 코드 | 원문 |
|---|---|---|---|
| `dart format lib test` | 13개 파일, 변경 0 | 0 | `week10/evidence/format.txt` |
| `flutter analyze` | `No issues found!` | 0 | `week10/evidence/analyze.txt` |
| `flutter test --concurrency=1` | **12건 통과**(동작 8 + 캡처 4), 실패 0 | 0 | `week10/evidence/test.txt` |
| 화면 캡처 | 7장 (`ac1_today`~`ac7_empty`) | 0 | `week10/evidence/*.png` |
| 기기·에뮬레이터 실행 | **미실행** (Android SDK·디스플레이·Chrome 없음) | — | — |

## 4. 이번 주에 확인한 결함과 수정 (스스로 찾은 것)

| 결함 | 어떻게 찾았나 | 수정 |
|---|---|---|
| R1("오늘")과 코드(전체 합산) 불일치 | PRD 문장과 `totalMinutes(_sessions)` 호출을 대조 | `sessionsOn(_sessions, _now)`로 오늘만 집계 |
| 첫 사용일(빈 상태) 화면 없음 | PRD AC 표에 빈 상태가 없음을 확인 | AC7 추가, 빈 상태 문구 분리 |
| 같은 문자열(`0분`)이 요약·주간 카드에 중복 → 테스트 실패 | AC7 테스트가 `findsOneWidget`에서 실패 | `Key('total')` 등 **키 기반 단언**으로 전환 |
| 주간 막대가 세로로 6px 넘침 | 위젯 테스트의 RenderFlex overflow 경고 | 막대 최대 20px, 상자 44px로 조정 |

## 5. 요구사항 현황 (요약 — 상세는 `status.md`)

| 상태 | 요구사항 |
|---|---|
| **확인 완료** | R1, R2, R3, R4, R5, R6 · AC1~AC8 |
| **미구현(제외)** | R7 기록 삭제, R8 과목 추가, R9 재시작 후 저장, R10 로그인·서버·알림 |
| **미해결(한계)** | 백그라운드에서 타이머 정지, 주간 막대의 주 경계(지난주 세션 혼입 가능) |
| **미실행** | 기기·에뮬레이터 실행, Antigravity 앱에서 정책·스킬 자동 인식 확인 |

## 6. 정직하게 남기는 것

- **중간발표 피드백은 실제로 받지 않았다.** 발표가 진행되지 않은 상태이므로, 피드백을 지어내지 않고 "스스로 찾은 의견"으로 구분해 기록했다(`feedback-reflection.md` 0장).
- 정책·스킬 파일은 **실제로 저장소에 있고 그 절차대로 작업했다.** 다만 Antigravity 앱 화면에서 규칙·스킬이 자동 인식되는지는 **확인하지 못했다**(GUI 없음).
- 실행하지 않은 검사는 `미실행`으로 남겼다. 커밋 성공은 실행 검증의 증거가 아니다.

## 7. 다음 작업 (13주차)

1. `week10/test/unit/study_stats_test.dart` — 순수 함수 단위 테스트 **AAA 주석**으로 작성.
2. 주간 막대 **주 경계** 한계를 단위 테스트로 드러내기.
3. 기기 실행으로 AC1~AC8 육안 확인(15주차 시연 전까지).
4. 백그라운드 타이머 처리 방식 결정.
