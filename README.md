# 2023136045 김문영

앱프로그래밍(Flutter) 과제 저장소입니다. 주차별로 강의 실습 과제와 개인 앱 프로젝트를 정리했습니다.

- **학번·이름:** 2023136045 김문영
- **GitHub:** [@kimfocus](https://github.com/kimfocus)
- **개인 앱:** **집중로그 (FocusLog)** — 과목별 공부 시간을 기록하고 오늘 목표 대비 진행률을 한 화면에서 보는 앱 ([`week10/`](week10/))
- **확인 환경:** Flutter 3.24.5 (stable) / Dart 3.5.4 · Debian GNU/Linux 13 x86_64 컨테이너

## 폴더 규칙에 대해 (한 줄 안내)

과제 안내문은 `week07/`, `week10/`처럼 **두 자리 주차 폴더**를 예시로 씁니다. 이 저장소는 참고 저장소(`2023136068-ai/gwaje`)의 관례를 따라 **`week2` ~ `week13`(한 자리)** 로 적었습니다. 즉 안내문의 `week07/`은 이 저장소의 **`week7/`**, `week02/`는 **`week2/`** 와 같은 폴더입니다. 8주차는 중간평가 주간이라 폴더가 없습니다.

## 주차별 정리

| 주차 | 주제 | 폴더 | 형태 | 검증 (analyze / test) |
|---|---|---|---|---|
| 02 | 첫 Flutter 실행 증거 | [`week2/`](week2/) | Flutter 앱 + 증거 | 0 issues / 2건 통과 |
| 03 | StudyGoal 요구사항 컨텍스트 | [`week3/`](week3/) | Flutter 앱 + 문서 | 0 issues / 7건 통과 |
| 04 | 위젯을 조합한 화면 | [`week4/`](week4/) | Flutter 앱 | 0 issues / 6건 통과 |
| 05 | 상태 기능과 작업 컨텍스트 | [`week5/`](week5/) | Flutter 앱 + 문서 3종 | 0 issues / 4건 통과 |
| 06 | 비동기 공지 앱 | [`week6/`](week6/) | Flutter 앱 + 문서 4종 | 0 issues / 6건 통과 |
| 07 | 개인 앱 기획·중간평가 준비 | [`week7/`](week7/) | 문서 4종 | 해당 없음(코드 없음) |
| 09 | 주제 확인·10주차 준비 | [`week9/`](week9/) | 문서 2종 | 해당 없음(코드 없음) |
| 10 | PRD와 개인 앱 첫 화면 | [`week10/`](week10/) | **개인 앱(집중로그)** | 0 issues / **30건 통과** |
| 11 | 개발 기록·중간발표 | [`week11/`](week11/) | 문서 + 발표자료(2쪽) | 해당 없음 |
| 12 | 피드백 반영·정책과 스킬·현황 | [`week12/`](week12/) | 문서 + `week10` 코드 변경 | 0 issues / 30건 통과 |
| 13 | 테스트 이론과 적용 | [`week13/`](week13/) | 문서 2종 + 단위 테스트 18건 | 0 issues / 30건 통과 |

## 개인 앱 — 집중로그 (FocusLog)

| 항목 | 내용 |
|---|---|
| 문제 | 스톱워치는 시간만, 노트는 내용만 남긴다 → 과목별 시간을 **손으로 옮겨 적고 더해야** 한다 |
| 핵심 가치 | 과목을 고르고 `집중 시작`을 누르면 **시간이 그 과목에 쌓이고 오늘 목표 대비 진행률이 바로 갱신**된다 |
| 첫 화면 | 오늘 요약(총 시간·달성률·남은 시간·막대) · 주간 요일별 막대 · 과목 필터 · 기록 목록 · `집중 시작` |
| 범위 | 요약·목록·분 직접 추가(1~240 검증)·과목 필터·집중 타이머(1분 미만 미기록) |
| 제외 | 기록 삭제, 과목 추가, 앱 재시작 후 저장, 로그인·서버·알림 |
| 문서 | PRD [`week10/docs/PRD.md`](week10/docs/PRD.md) · 첫 화면 [`week10/docs/first-screen.md`](week10/docs/first-screen.md) · 현황 [`week10/IMPLEMENTATION.md`](week10/IMPLEMENTATION.md) |
| 정책·스킬 | [`week10/AGENTS.md`](week10/AGENTS.md) · [`week10/.agents/skills/prd-check/SKILL.md`](week10/.agents/skills/prd-check/SKILL.md) |

## 검증 상태 한눈에

| 항목 | 상태 |
|---|---|
| `flutter analyze` — Flutter 앱 6개(`week2`~`week6`, `week10`) | **모두 `No issues found!` (오류 0·경고 0), 종료 코드 0** |
| `flutter test --concurrency=1` | week2 **2** · week3 **7** · week4 **6** · week5 **4** · week6 **6** · week10 **30** = **55건 통과, 실패 0** |
| 화면 증거 | 모두 **위젯 테스트 렌더링 캡처**(360×667 @3x)이며 **에뮬레이터·실기기 캡처가 아니다** |
| Android 에뮬레이터·실기기 실행 | **미실행** — 이 작업 환경에 Android SDK·디스플레이·Chrome이 없다(`flutter doctor` ✗). 각 README의 '미실행' 표에 이유를 적었다 |
| 강의자료(슬라이드 HTML/PDF·기초내용·장표별 설명) | **저장소에 넣지 않았다** |

## 재현 방법

각 Flutter 프로젝트 폴더에서:

```bash
flutter pub get
flutter analyze
flutter test --concurrency=1
flutter test --update-goldens test/golden_test.dart   # 화면 캡처(evidence/*.png) 재생성
```

## 저장소 운영

- 한 주제 = 한 커밋 이상. 커밋 메시지는 `feat:` / `docs:` / `test:` / `chore:` 로 시작하고, 본문에 "무엇을 왜 바꿨는지"를 적었습니다.
- 빈 커밋으로 횟수를 채우지 않았습니다.
- 비밀번호·토큰·개인정보는 어느 폴더에도 없습니다(로그의 경로는 작업 컨테이너 경로뿐).
