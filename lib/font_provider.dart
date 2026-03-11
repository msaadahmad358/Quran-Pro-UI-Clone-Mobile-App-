import 'package:flutter_riverpod/legacy.dart';

class FontState {
  final String fontFamily;
  final double fontSize;

  FontState({required this.fontFamily, required this.fontSize});

  FontState copyWith({String? fontFamily, double? fontSize}) {
    return FontState(
      fontFamily: fontFamily ?? this.fontFamily,
      fontSize: fontSize ?? this.fontSize,
    );
  }
}

final fontProvider = StateNotifierProvider<FontNotifier, FontState>((ref) {
  return FontNotifier();
});

class FontNotifier extends StateNotifier<FontState> {
  FontNotifier()
    : super(
        FontState(
          fontFamily: "Nabi", // default
          fontSize: 14, // default
        ),
      );

  void changeFontFamily(String newFont) {
    state = state.copyWith(fontFamily: newFont);
  }

  void changeFontSize(double newSize) {
    state = state.copyWith(fontSize: newSize);
  }
}
