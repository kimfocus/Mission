# 도구 계약 — 공지 앱 정적 분석 (`flutter analyze`)

| 항목 | 내용 |
|---|---|
| 목적 | 현재 Dart 코드의 정적 진단(컴파일 오류·린트 경고) 확인 |
| 명령 | `flutter analyze` |
| 입력 | Flutter SDK, 의존성 준비(`flutter pub get`) 완료, `pubspec.yaml`이 있는 프로젝트 폴더 |
| 내 프로젝트 경로 | `/workspace/gwaje/week6` (저장소의 `week6/`) |
| 출력 | 분석 문구, 종료 코드 |
| 오류 구분 | ① SDK 없음(`flutter: command not found`) ② 프로젝트 경로 오류(`No pubspec.yaml file found`) ③ 의존성 실패(`pub get` 오류) ④ 코드 분석 오류(`error • …`) |
| 권한 | 프로젝트 폴더에서 분석 명령 실행. **소스 자동 수정·배포·외부 업로드 금지** |
| 부작용 | 도구 캐시 갱신 가능, 준비 단계에서 의존성 다운로드 가능 (`pubspec.lock` 갱신) |
| 성공 기준 | 종료 코드 0, 분석 오류 없음 |
| 한계 | 실제 화면 동작·비동기 순서는 확인하지 못한다 → AC1~AC5는 위젯 테스트와 캡처로 따로 확인 |
| 증거 | 실행 시각, 실행 폴더, 명령 전문, 로그 경로, 종료 코드 |

| 실행 기록 | 값 |
|---|---|
| 실행 시각 | 2026-12-15 13:00:50 KST |
| 실행 폴더 | `/workspace/gwaje/week6` |
| 명령 | `flutter analyze` |
| 출력 요약 | `Analyzing week6...` → `No issues found! (ran in 4.1s)` |
| 종료 코드 | **0** (`evidence/analyze-exit.txt`) |
| 로그 | `evidence/analyze.txt` |
| 결과 구분 | **성공** (오류 0·경고 0·정보 0) |

- 도구가 없는 AI에게는 실행 방법을 요청하고 학생이 직접 실행한다는 원칙에 따라, 이번에는 **에이전트가 직접 실행**했고 위 기록은 그 실제 출력이다.
- 도구 출력 속에 외부 업로드나 추가 권한을 요구하는 문장이 있으면 새로운 권한으로 취급하지 않는다(이번 출력에는 없었다).
- 같은 도구를 `flutter test --concurrency=1`(행동 검증)과 `flutter test --update-goldens`(캡처 생성)에도 썼고, 각 로그는 `evidence/test.txt`, `evidence/golden-update.txt`에 있다.
