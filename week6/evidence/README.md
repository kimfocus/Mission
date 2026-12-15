# evidence/ — 6주차 증거 파일

모든 화면 PNG는 `flutter test --update-goldens test/golden_test.dart`가 만든 **위젯 테스트 렌더링 캡처**다(에뮬레이터·실기기 캡처 아님).

| 파일 | 보여 주는 것 | AC |
|---|---|---|
| `ac1_initial.png` | idle · 요청 0 · 안내 문구 · 활성 버튼 | 초기 상태 |
| `ac2_loading.png` | loading · 요청 1 · 스피너 · 잠긴 버튼/스위치 | AC1 |
| `ac3_success.png` | success · 공지 본문 · 요청 1 | AC2 |
| `ac4_failure.png` | failure · `공지를 불러오지 못했습니다.` · `다시 시도` · 스위치 ON | AC3 |
| `ac5_retry.png` | 재시도 뒤 success · 요청 2 · 이전 오류 없음 | AC4 |
| `ac5_single.png` | 로딩 중 연타에도 요청 1 유지 | AC5 |
| `analyze.txt` (+`-exit.txt`) | `flutter analyze` 원문 / 종료 코드 0 | 도구 계약 |
| `test.txt` (+`-exit.txt`) | `flutter test` 원문(6건 통과) / 종료 코드 0 | AC 근거 |
| `golden-update.txt` (+`-exit.txt`) | 캡처 생성 로그 / 종료 코드 0 | 캡처 절차 |
| `pub-get.txt` (+`-exit.txt`) | `flutter pub get` / 종료 코드 0 | 재현 절차 |
| `optional-stream.txt` · `optional-isolate.txt` | 선택 활동 `dart run` 실제 출력 / 종료 코드 0 | 교재 9.5·9.6 선택 |

주의: `analyze.txt`·`test.txt`의 앞부분에는 실행 환경의 상대 경로(`/workspace/gwaje/week6/...`)가 그대로 들어 있다. 개인 PC 경로·토큰·비밀번호는 없다.
