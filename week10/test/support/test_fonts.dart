import 'dart:ui' as ui;

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

/// 위젯 테스트·캡처에서 한글이 네모(두부)로 보이지 않도록 `NotoSansKR`을 등록한다.
/// 앱 테마가 `fontFamily: 'NotoSansKR'`을 쓰므로 테스트에서도 같은 이름으로 등록해야
/// 글자 폭·줄바꿈이 앱과 같아진다. Regular·Bold를 함께 올려 굵기 차이도 실제와 같게 만든다.
Future<void> loadNotoSansKr() async {
  final loader = FontLoader('NotoSansKR')
    ..addFont(rootBundle.load('assets/fonts/NotoSansKR-Regular.ttf'))
    ..addFont(rootBundle.load('assets/fonts/NotoSansKR-Bold.ttf'));
  await loader.load();
}

/// Material 아이콘 글리프가 네모로 그려지지 않도록 등록한다.
/// 위젯 테스트에는 이 폰트가 기본 등록되지 않으며, `FontLoader`로는 이 환경에서
/// 적용되지 않아 `dart:ui`의 `loadFontFromList`를 쓴다.
Future<void> loadMaterialIcons() async {
  final data = await rootBundle.load('assets/fonts/MaterialIcons-Regular.otf');
  await ui.loadFontFromList(
    data.buffer.asUint8List(),
    fontFamily: 'MaterialIcons',
  );
}
