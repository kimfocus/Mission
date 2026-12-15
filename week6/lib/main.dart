import 'package:flutter/material.dart';

void main() => runApp(const NoticeApp());

enum LoadStatus { idle, loading, success, failure }

class NoticeApp extends StatelessWidget {
  const NoticeApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: '6주차 공지',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorSchemeSeed: Colors.teal,
          useMaterial3: true,
          fontFamily: 'NotoSansKR',
        ),
        home: const NoticePage(),
      );
}

/// 모의 서비스. 과제 지시에 따라 1초 지연·실패 스위치·문구를 바꾸지 않았다.
Future<String> fetchNotice({required bool fail}) async {
  await Future<void>.delayed(const Duration(seconds: 1));
  if (fail) throw Exception('NOTICE_UNAVAILABLE');
  return '6주차 실습 자료가 열렸습니다.';
}

class NoticePage extends StatefulWidget {
  const NoticePage({super.key});

  @override
  State<NoticePage> createState() => _NoticePageState();
}

class _NoticePageState extends State<NoticePage> {
  LoadStatus _status = LoadStatus.idle;
  String? _notice;
  String? _error;
  bool _failNext = false;
  int _requestCount = 0;

  Future<void> loadNotice() async {
    if (_status == LoadStatus.loading) return; // AC5: 로딩 중 중복 요청 차단
    final fail = _failNext;
    _requestCount += 1;
    // TODO_START 완료: 기다림을 화면에 먼저 표현하고, 이전 결과와 오류를 지운다.
    setState(() {
      _status = LoadStatus.loading;
      _notice = null;
      _error = null;
    });
    try {
      final text = await fetchNotice(fail: fail);
      if (!mounted) return;
      debugPrint('NOTICE_RESULT: $text');
      // TODO_SUCCESS 완료: 받은 본문을 저장하고 성공 상태로 바꾼다.
      setState(() {
        _notice = text;
        _status = LoadStatus.success;
      });
    } catch (error) {
      if (!mounted) return;
      debugPrint('NOTICE_LOAD_FAILED: $error');
      // TODO_FAILURE 완료: 사용자에게 보여 줄 안내를 저장하고 실패 상태로 바꾼다.
      setState(() {
        _error = '공지를 불러오지 못했습니다.';
        _status = LoadStatus.failure;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final loading = _status == LoadStatus.loading;
    return Scaffold(
      appBar: AppBar(title: const Text('6주차 공지')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 540),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text('상태: ${_status.name}', key: const Key('status')),
                Text('요청 횟수: $_requestCount', key: const Key('requests')),
                SwitchListTile(
                  title: const Text('실패 상황 만들기'),
                  subtitle: const Text('켜면 다음 요청이 실패합니다.'),
                  value: _failNext,
                  onChanged: loading
                      ? null
                      : (value) {
                          setState(() => _failNext = value);
                        },
                ),
                const SizedBox(height: 24),
                if (_status == LoadStatus.idle)
                  const Text('버튼을 눌러 공지를 불러오세요.'),
                if (loading) ...[
                  const Center(child: CircularProgressIndicator()),
                  const SizedBox(height: 12),
                  const Text('공지를 불러오는 중입니다.'),
                ],
                if (_status == LoadStatus.success) Text(_notice ?? ''),
                if (_status == LoadStatus.failure) Text(_error ?? ''),
                const SizedBox(height: 24),
                FilledButton(
                  key: const Key('load'),
                  onPressed: loading ? null : loadNotice,
                  child: Text(_status == LoadStatus.failure
                      ? '다시 시도'
                      : '공지 불러오기'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
