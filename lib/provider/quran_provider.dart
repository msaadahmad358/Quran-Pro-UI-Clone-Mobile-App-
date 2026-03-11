import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:pro/quran_model.dart';

final quranProvider = FutureProvider<List<Surah>>((ref) async {
  final jsonString = await rootBundle.loadString(
    "assets/quran_translations.json",
  );
  final Map<String, dynamic> data = jsonDecode(jsonString);

  final Map<String, dynamic> surahsMap = data["surahs"];

  List<Surah> surahList = [];

  surahsMap.forEach((key, value) {
    surahList.add(Surah.fromJson(value));
  });

  return surahList;
});
final selectedTranslationProvider = StateProvider<int>((ref) => 0);
