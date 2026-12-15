# 📝 Week 02 — 첫 Flutter 실행 증거 묶음

- **제출자:** 김문영 (2023136045) · GitHub [@kimfocus](https://github.com/kimfocus)
- **저장소:** https://github.com/kimfocus/Mission (`week2/`)
- **과제:** 개발환경 체크리스트 · 첫 앱 실행 · GitHub 첫 commit · 학습기록
- **프로젝트 이름:** `week2_first_app` (`week2/lib/main.dart`)
- **확인 환경:** Flutter 3.24.5 (stable) / Dart 3.5.4 · Debian GNU/Linux 13 x86_64 컨테이너 · 2026-12-15 (KST)

---

## 1. 개발환경 체크리스트

- [x] `git --version`이 실행된다. → `git version 2.47.3`
- [x] `flutter --version`이 실행된다. → `Flutter 3.24.5 / Dart 3.5.4`
- [x] `flutter doctor -v`에서 Android 개발에 필요한 상태를 설명할 수 있다. → 아래 표
- [x] `flutter devices`에서 사용한 실행 대상을 확인했다. → `Linux (desktop) · linux-x64` 1개

명령과 결과 전체: [`evidence/environment.txt`](evidence/environment.txt) (git·dart·flutter·devices·doctor 전문)

### `flutter doctor -v` 진단과 오늘 사용할 플랫폼에 미치는 영향

| 항목 | doctor 표시 | 오늘 작업에 미친 영향 | 다음 행동 |
|---|---|---|---|
| Flutter / Dart | ✓ 3.24.5 / 3.5.4 | SDK 정상, `pub get`·`analyze`·`test` 모두 실행 가능 | 없음 |
| Android toolchain | ✗ `Unable to locate Android SDK` | **Android 에뮬레이터·실기기 실행 불가** → 이번 주 실행 화면은 위젯 테스트 렌더링 캡처로 대체 | 개인 PC(Android Studio 설치 환경)에서 `flutter run` 1회 실행 |
| Chrome (web) | ✗ `Cannot find Chrome executable` | 브라우저 실행 화면 확인 불가. 다만 `flutter build web`은 Chrome 없이 성공 | 필요 시 `CHROME_EXECUTABLE` 설정 |
| Linux desktop toolchain | ✗ `clang++`·`cmake`·`ninja`·`pkg-config` 없음 | `flutter run -d linux` 실패(`Error: CMake is required for Linux development.`) | 데스크톱 실행은 이 환경에서 불가 |
| Android Studio | ! 미설치 | 위와 같은 이유 | 개인 PC에서 설치 |
| Connected device | ✓ Linux(desktop) 1대 | `flutter devices`가 인식하는 대상은 데스크톱뿐 | — |
| Network resources | ✓ 이상 없음 | `flutter pub get`이 패키지를 정상 수신(`Got dependencies!`) | 없음 |

한 줄 판단: **이 컨테이너에서는 SDK·패키지·정적 분석·테스트는 모두 정상이지만, Android SDK와 디스플레이가 없어 "실행 화면"은 기기 캡처가 아니라 위젯 테스트 렌더링으로 남겼다.**

---

## 2. 첫 앱 실행

| 항목 | 기록 |
|---|---|
| 프로젝트 | `week2_first_app` |
| 내가 바꾼 문구 | `안녕하세요, Flutter!` + `2023136045 김문영` (기본 카운터 앱을 대체) |
| 실행 명령 | `flutter test --concurrency=1 --update-goldens test/first_run_test.dart` (렌더링 캡처) / `flutter build web --release` (컴파일 확인) |
| 실행 대상(device) | `Linux (desktop) · linux-x64` (테스트 렌더러: flutter_tester) |
| 실행 시각 | 2026-12-15 12:52 KST |
| 화면 증거 | [`evidence/first_run.png`](evidence/first_run.png) — **위젯 테스트 렌더링 캡처**(논리 360×667 @3x) |

### 실행 시도와 결과 (실패도 그대로 기록)

| # | 명령 | 결과 | 종료 코드 | 로그 |
|---|---|---|---|---|
| 1 | `flutter run -d linux --debug` | **실패** — `Error: CMake is required for Linux development.` (clang·cmake·ninja 미설치) | 1 | [`evidence/run-linux-attempt.txt`](evidence/run-linux-attempt.txt) |
| 2 | `flutter build web --release` | **성공** — `✓ Built build/web` (25.1s). 코드가 실제로 컴파일됨을 확인 | 0 | [`evidence/build-web.txt`](evidence/build-web.txt) |
| 3 | `flutter test --update-goldens test/first_run_test.dart` | **성공** — 앱 위젯을 폰 크기로 렌더해 PNG 저장 | 0 | [`evidence/golden-update.txt`](evidence/golden-update.txt) |
| 4 | `flutter test --concurrency=1` | **성공** — 2개 테스트 통과 | 0 | [`evidence/test.txt`](evidence/test.txt) |

- 웹 화면은 빠른 확인 자료일 수는 있지만 Android 실행 증거를 대신하지 않는다는 과제 기준에 따라, 위 표의 1번(데스크톱 실행)은 **실패로 남기고** 화면은 3번 캡처로 대체했다. Android 실행은 **미실행**이다.

---

## 3. GitHub 저장소와 첫 commit

- **본인 소유 저장소:** https://github.com/kimfocus/Mission (`week2/` 폴더에 이 앱이 그대로 들어 있다)
- **정상 실행 상태를 기록한 commit:** `e30d908` — `chore: verify first Flutter run (week2)`
  - 이 커밋에 화면을 만든 코드(`week2/lib/main.dart`의 `안녕하세요, Flutter!`, `2023136045 김문영`)와 위젯 테스트, `evidence/` 로그가 함께 들어 있다.
  - 화면 PNG(`evidence/first_run.png`)와 테스트 로그는 같은 커밋의 코드에서 나온 결과다(캡처 테스트가 그 코드를 직접 렌더한다).

---

## 4. 학습기록

| 항목 | 작성 내용 |
|---|---|
| **목표** | Flutter SDK가 설치된 Linux 컨테이너에서 `week2_first_app`을 실제로 컴파일·렌더해 "실행되는 화면" 증거와 함께 저장소 첫 커밋을 남기려 했다. |
| **관찰** | `flutter doctor -v`에서 Flutter·네트워크는 ✓였고, Android toolchain·Chrome·Linux desktop toolchain은 ✗, Android Studio는 !로 표시됐다. `flutter devices`가 인식한 대상은 `Linux (desktop)` 하나였다. |
| **원인** | 화면이 뜨지 않은 이유는 코드가 아니라 실행 환경이었다. Android SDK와 디스플레이가 없고, `flutter run -d linux`는 `clang++`·`cmake`·`ninja` 미설치로 CMake 단계에서 멈췄다. |
| **행동** | 실행 경로를 두 갈래로 바꿨다. (1) `flutter build web --release`로 **컴파일**을 확인하고, (2) `flutter test --update-goldens`로 앱 위젯을 폰 크기(360×667 @3x)에 렌더해 PNG를 만들었다. 한글 두부(□)를 막기 위해 `NotoSansKR`을 테스트 렌더러에 등록했다. |
| **결과** | 수정 전에는 "실행 화면"이 없었다. 지금은 `run-linux-attempt.txt`(실패 원문·종료 코드 1), `build-web.txt`(빌드 성공·종료 코드 0), `first_run.png`(실제 렌더 화면), `test.txt`(2개 통과·종료 코드 0)가 남아 **무엇이 되고 무엇이 안 됐는지 구분**된다. |
| **다음** | 3주차 전에 개인 PC(Android Studio·에뮬레이터가 있는 환경)에서 `flutter run`을 한 번 실행해 **기기 화면 캡처**를 남기고, 이 README의 "미실행" 항목을 갱신한다. |

---

## 5. 정적 분석과 테스트 결과

| 명령 | 결과 | 종료 코드 | 원문 |
|---|---|---|---|
| `flutter pub get` | `Got dependencies!` | 0 | [`evidence/pub-get.txt`](evidence/pub-get.txt) · [`evidence/pub-get-exit.txt`](evidence/pub-get-exit.txt) |
| `flutter analyze` | `No issues found!` (오류 0 · 경고 0 · 정보 0) | 0 | [`evidence/analyze.txt`](evidence/analyze.txt) · [`evidence/analyze-exit.txt`](evidence/analyze-exit.txt) |
| `flutter test --concurrency=1` | **2개 통과**(문구 확인 1 + 캡처 1), 실패 0 | 0 | [`evidence/test.txt`](evidence/test.txt) · [`evidence/test-exit.txt`](evidence/test-exit.txt) |
| `flutter build web --release` | `✓ Built build/web` | 0 | [`evidence/build-web.txt`](evidence/build-web.txt) · [`evidence/build-web-exit.txt`](evidence/build-web-exit.txt) |

---

## 6. 제출 전 검증

- [x] 캡처·로그에 명령과 결과가 함께 보인다 (`environment.txt`, `test.txt`, `build-web.txt`).
- [x] 오류 원문을 중간에서 자르지 않았다 (`run-linux-attempt.txt`에 실패 메시지 전문).
- [x] 앱 화면과 commit이 같은 코드에서 나온 결과다 (캡처 테스트가 `lib/main.dart`를 직접 렌더).
- [x] 저장소 링크에 교수자가 접근할 수 있다(공개 저장소).
- [x] 비밀번호·토큰·개인 경로의 민감정보가 없다. 로그의 경로는 작업 컨테이너 경로(`/workspace/gwaje/week2`)뿐이다.

## 7. 미실행 / 한계 (숨기지 않고 기록)

| 항목 | 상태 | 이유 / 재개 조건 |
|---|---|---|
| Android 에뮬레이터·실기기에서 앱 화면 보기 | **미실행** | Android SDK·디스플레이 없음. 개인 PC에서 `flutter run` |
| Chrome 브라우저에서 화면 보기 | **미실행** | Chrome 실행 파일 없음. `flutter build web` 결과물은 `build/web`(저장소에 커밋하지 않음) |
| Linux 데스크톱 실행 | **실패** | `cmake`·`clang++`·`ninja` 없음 ([`evidence/run-linux-attempt.txt`](evidence/run-linux-attempt.txt)) |
| `evidence/first_run.png`의 성격 | 위젯 테스트 렌더링 캡처 | 에뮬레이터·실기기 캡처가 아니다 |
