import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:pro/quran_model.dart';

class QuranService {
  Future<List<Surah>> loadQuran() async {
    final jsonString = await rootBundle.loadString(
      'assets/quran_translations.json',
    );

    final Map<String, dynamic> data = jsonDecode(jsonString);

    final Map<String, dynamic> surahsMap = data['surahs'];

    List<Surah> surahList = [];

    surahsMap.forEach((key, value) {
      surahList.add(Surah.fromJson(value));
    });

    return surahList;
  }
}
