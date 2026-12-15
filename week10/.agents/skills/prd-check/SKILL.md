---
name: prd-check
description: PRD와 구현을 대조하고, 기능 확인 뒤 IMPLEMENTATION.md의 현황을 갱신할 때 사용한다. 집중로그(week10) 전용.
---

# PRD 구현 확인 (집중로그)

입력: `docs/PRD.md`, `IMPLEMENTATION.md`, 대상 요구사항 ID(R1~R10) 또는 AC 번호, 관련 코드.

## 절차

1. **대상 ID와 인수 조건을 읽는다.** PRD 4장(기능 표)과 8장(AC 표)에서 문장을 그대로 인용한다.
   모호하면 질문하고, 임의로 해석해 채우지 않는다.
2. **관련 코드 위치를 찾는다.**
   - 계산 규칙 → `lib/models/study_stats.dart`
   - 오늘 화면 → `lib/screens/today_screen.dart`, 요약 카드 → `lib/widgets/summary_card.dart`
   - 주간 막대 → `lib/widgets/weekly_bars.dart`
   - 타이머 → `lib/screens/timer_screen.dart`
3. **실제 화면·테스트에서 조건을 확인한다.** 문자열은 `Key('total')`·`Key('percent')`·`Key('remaining')` 같은 키로 읽는다
   (같은 문구가 두 곳에 나올 수 있어 텍스트만으로 세지 않는다).
4. **검사를 실행한다:** `dart format lib test` → `flutter analyze` → `flutter test --concurrency=1`.
   화면 증거가 필요하면 `flutter test --update-goldens test/golden_test.dart`로 `evidence/*.png`를 갱신한다.
5. **실행한 명령과 결과를 기록한다.** 실패·미실행·미구현을 구분한다. 기기 실행은 이 환경에서 미실행이다.
6. **`IMPLEMENTATION.md`를 갱신한다:** 상태(`미구현/구현·미검증/확인 완료/실패/미실행`), 코드 위치,
   확인한 입력·행동·결과, 근거 파일, 남은 일, 다음 작업.
7. **PRD를 임의로 줄이지 않는다.** 구현이 PRD와 다르면 PRD 9장(변경 기록)에 이유를 적고 고친다.

## 하지 않을 것

- 코드를 읽어 보고 "잘 된다"고 판단해 `확인 완료`로 적지 않는다(실행 전에는 `구현·미검증`).
- 테스트를 통과시키려고 단언을 약화시키지 않는다.
- PRD에 없는 기능을 확인 과정에서 추가하지 않는다.
