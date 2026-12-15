import 'package:flutter/material.dart';

/// 집중로그의 색·글자 크기 규칙을 한 곳에 모은 파일.
/// 화면 파일에는 색 상수를 직접 쓰지 않고 이 파일의 값만 쓴다.
const Color kInk = Color(0xFF1F2A28);
const Color kMuted = Color(0xFF5C6B67);
const Color kAccent = Color(0xFF2F6B5E);
const Color kAccentSoft = Color(0xFFE3EDE8);
const Color kCardSurface = Color(0xFFFFFFFF);

ThemeData buildFocusTheme() {
  final scheme = ColorScheme.fromSeed(
    seedColor: kAccent,
    primary: kAccent,
    surface: kCardSurface,
  );
  return ThemeData(
    colorScheme: scheme,
    useMaterial3: true,
    fontFamily: 'NotoSansKR',
    scaffoldBackgroundColor: const Color(0xFFF4F6F3),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFFF4F6F3),
      surfaceTintColor: Colors.transparent,
      centerTitle: false,
      titleTextStyle: TextStyle(
        fontFamily: 'NotoSansKR',
        fontSize: 20,
        fontWeight: FontWeight.w700,
        color: kInk,
      ),
    ),
    chipTheme: const ChipThemeData(
      side: BorderSide(color: Color(0xFFD3DDD8)),
      backgroundColor: kCardSurface,
      labelStyle: TextStyle(
        fontFamily: 'NotoSansKR',
        fontSize: 13,
        color: kInk,
      ),
      selectedColor: kAccentSoft,
    ),
    cardTheme: const CardTheme(
      color: kCardSurface,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(16)),
        side: BorderSide(color: Color(0xFFE1E8E4)),
      ),
    ),
  );
}
