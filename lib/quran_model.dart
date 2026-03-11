// ignore_for_file: non_constant_identifier_names
class Quran {
  final Map<String, Surah> surahs;
  Quran({required this.surahs});
  factory Quran.fromJson(Map<String, dynamic> json) {
    final surahsJson = json['surahs'] as Map<String, dynamic>;
    final surahs = surahsJson.map(
      (key, value) => MapEntry(key, Surah.fromJson(value)),
    );
    return Quran(surahs: surahs);
  }
}

class Surah {
  final int surah_number;
  final String surah_name_en;
  final String surah_name_ur;
  final int total_ayahs;
  final int scraped_languages;
  final List<Ayah> ayahs;
  Surah({
    required this.surah_number,
    required this.surah_name_en,
    required this.surah_name_ur,
    required this.total_ayahs,
    required this.scraped_languages,
    required this.ayahs,
  });
  factory Surah.fromJson(Map<String, dynamic> json) {
    return Surah(
      surah_number: json['surah_number'],
      surah_name_en: json['surah_name_en'],
      surah_name_ur: json['surah_name_ur'],
      total_ayahs: json['total_ayahs'],
      scraped_languages: json['scraped_languages'],
      ayahs: (json['ayahs'] as List).map((e) => Ayah.fromJson(e)).toList(),
    );
  }
}

class Ayah {
  final String ayah_number;
  final String arabic_text;
  final Map<String, String> translations;
  Ayah({
    required this.ayah_number,
    required this.arabic_text,
    required this.translations,
  });
  factory Ayah.fromJson(Map<String, dynamic> json) {
    final translations = Map<String, String>.from(json)
      ..remove('ayah_number')
      ..remove('arabic_text');
    return Ayah(
      ayah_number: json['ayah_number'],
      arabic_text: json['arabic_text'],
      translations: translations,
    );
  }
}
