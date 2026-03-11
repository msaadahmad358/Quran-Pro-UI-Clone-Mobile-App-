import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pro/font_provider.dart';
import 'package:pro/provider/quran_provider.dart';

import 'package:pro/QURAN/translations.dart';
import 'package:pro/utils/surah.dart';
import 'package:pro/utils/text.dart';
import 'package:audioplayers/audioplayers.dart';

class SurahPage extends ConsumerStatefulWidget {
  final String name;
  final int surahIndex;
  const SurahPage({super.key, required this.surahIndex, required this.name});

  @override
  ConsumerState<SurahPage> createState() => _SurahPageState();
}

class _SurahPageState extends ConsumerState<SurahPage> {
  late AudioPlayer player;
  late UrlSource path;
  bool isPlaying = false;

  Duration _duration = Duration.zero;
  Duration _position = Duration.zero;

  @override
  void initState() {
    super.initState();

    final surahNo = (widget.surahIndex + 1).toString().padLeft(
      3,
      '0',
    ); // 001 → 114

    path = UrlSource('https://server9.mp3quran.net/hthfi/$surahNo.mp3');

    player = AudioPlayer();

    player.onDurationChanged.listen((d) {
      setState(() => _duration = d);
    });

    player.onPositionChanged.listen((p) {
      setState(() => _position = p);
    });

    player.onPlayerComplete.listen((_) {
      setState(() {
        _position = _duration;
        isPlaying = false;
      });
    });
  }

  Future<void> playPause() async {
    if (isPlaying) {
      await player.pause();
      setState(() => isPlaying = false);
    } else {
      await player.play(path);
      setState(() => isPlaying = true);
    }
  }

  @override
  void dispose() {
    player.dispose();
    super.dispose();
  }

  void goToNextSurah() {
    if (widget.surahIndex < 113) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) =>
              SurahPage(surahIndex: widget.surahIndex + 1, name: widget.name),
        ),
      );
    }
  }

  void goToPreviousSurah() {
    if (widget.surahIndex > 0) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) =>
              SurahPage(surahIndex: widget.surahIndex - 1, name: widget.name),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final selectedIndex = ref.watch(selectedTranslationProvider);
    final fontState = ref.watch(fontProvider);
    final quran = ref.watch(quranProvider);

    return quran.when(
      error: (err, _) => Center(child: Text('error')),
      loading: () => const CircularProgressIndicator(),
      data: (surahs) {
        final surah = surahs[widget.surahIndex];

        return Scaffold(
          appBar: AppBar(
            toolbarHeight: 60,
            leadingWidth: 80,
            leading: Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: CircleAvatar(
                  backgroundColor: Theme.of(context).cardColor,
                  child: Icon(Icons.keyboard_arrow_down, size: 32),
                ),
              ),
            ),
            title: Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Image.asset(
                'assets/images/surah/surah_${surah.surah_number}.png',
                height: 110,
                color: Theme.of(context).primaryColor,
              ),
            ),
            centerTitle: true,
            actions: [
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Container(
                  height: 50,
                  padding: EdgeInsets.only(left: 8, right: 12),
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () => showModalBottomSheet(
                          isScrollControlled: true,
                          context: context,
                          builder: (context) => Translations(indexSelected: 0),
                        ),
                        child: CircleAvatar(
                          radius: 16,
                          backgroundImage:
                              (selectedIndex >= 0 &&
                                  selectedIndex < flags.length)
                              ? AssetImage(flags[selectedIndex])
                              : null,
                          child:
                              (selectedIndex < 0 ||
                                  selectedIndex >= flags.length)
                              ? const Icon(Icons.language, size: 12)
                              : null,
                        ),
                      ),
                      const SizedBox(width: 14),
                      GestureDetector(
                        onTap: () => showModalBottomSheet(
                          isScrollControlled: true,
                          context: context,
                          builder: (context) => Translations(indexSelected: 1),
                        ),
                        child: Icon(Icons.more_horiz, size: 28),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 10),
            ],
          ),
          body: Stack(
            children: [
              SingleChildScrollView(
                padding: const EdgeInsets.only(bottom: 300),
                child: Center(
                  child: Column(
                    children: [
                      const SizedBox(height: 10),
                      Image.asset(
                        'assets/images/a.png',
                        height: 54,
                        color: Theme.of(context).dividerColor,
                      ),
                      ListView.separated(
                        separatorBuilder: (context, index) {
                          return Divider(color: Theme.of(context).dividerColor);
                        },
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: surah.ayahs.length,
                        itemBuilder: (context, index) {
                          final ayah = surah.ayahs[index];
                          return Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 12,
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Container(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 10,
                                        vertical: 2,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Theme.of(
                                          context,
                                        ).primaryColor.withOpacity(0.3),
                                        borderRadius: BorderRadius.circular(6),
                                        border: Border.all(
                                          width: 2,
                                          color: Theme.of(context).primaryColor,
                                        ),
                                      ),
                                      child: Text(
                                        ayah.ayah_number,
                                        style: NormalText(
                                          context,
                                        ).copyWith(fontWeight: FontWeight.w500),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 10),
                                Align(
                                  alignment: Alignment.centerRight,
                                  child: Padding(
                                    padding: const EdgeInsets.only(
                                      top: 5,
                                      bottom: 15,
                                    ),
                                    child: Text(
                                      ayah.arabic_text,
                                      style: TextStyle(
                                        fontSize: fontState.fontSize,
                                        fontFamily: fontState.fontFamily,
                                      ),
                                      textDirection: TextDirection.rtl,
                                      softWrap: true,
                                    ),
                                  ),
                                ),

                                Padding(
                                  padding: const EdgeInsets.only(
                                    top: 5,
                                    bottom: 15,
                                  ),
                                  child: Text(
                                    (selectedIndex >= 0 &&
                                            selectedIndex <
                                                translationKeys.length)
                                        ? ayah.translations[translationKeys[selectedIndex]] ??
                                              ''
                                        : '',
                                    style: TextStyle(
                                      fontSize: fontState.fontSize,
                                      fontFamily: fontState.fontFamily,
                                      color: Theme.of(
                                        context,
                                      ).colorScheme.onSurface,
                                    ),
                                    textDirection:
                                        (selectedIndex == 2 ||
                                            selectedIndex == 3 ||
                                            selectedIndex == 4 ||
                                            selectedIndex == 24 ||
                                            selectedIndex == 26 ||
                                            selectedIndex == 31 ||
                                            selectedIndex == 38 ||
                                            selectedIndex == 40 ||
                                            selectedIndex == 41)
                                        ? TextDirection.rtl
                                        : TextDirection.ltr,
                                  ),
                                ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    Icon(
                                      Icons.more_horiz,
                                      size: 32,
                                      color: Theme.of(context).primaryColor,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
              // Audio Bar
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  decoration: BoxDecoration(color: Colors.black),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 10,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Icon(
                              CupertinoIcons.timer,
                              color: Colors.grey,
                              size: 20,
                            ),

                            Row(
                              children: [
                                IconButton(
                                  onPressed: () {
                                    player.seek(
                                      Duration(
                                        seconds: (_position.inSeconds - 10)
                                            .clamp(0, _duration.inSeconds),
                                      ),
                                    );
                                  },
                                  color: Colors.white,
                                  icon: Icon(Icons.replay_10),
                                ),
                                const SizedBox(width: 4),
                                GestureDetector(
                                  onTap: () {
                                    goToPreviousSurah();
                                  },
                                  child: Image.network(
                                    'https://cdn-icons-png.flaticon.com/128/1/1371.png',
                                    height: 14,
                                    color: Colors.white,
                                  ),
                                ),
                                const SizedBox(width: 4),
                                IconButton(
                                  onPressed: playPause,
                                  icon: Icon(
                                    isPlaying
                                        ? CupertinoIcons.pause_fill
                                        : CupertinoIcons.play_arrow_solid,
                                    size: 30,
                                    color: Colors.white,
                                  ),
                                ),
                                const SizedBox(width: 4),
                                GestureDetector(
                                  onTap: () {
                                    goToNextSurah();
                                  },
                                  child: Image.network(
                                    'https://cdn-icons-png.flaticon.com/128/1/1371.png',
                                    height: 14,
                                    color: Colors.white,
                                  ),
                                ),
                                const SizedBox(width: 4),
                                IconButton(
                                  onPressed: () {
                                    player.seek(
                                      Duration(
                                        seconds: (_position.inSeconds + 10)
                                            .clamp(0, _duration.inSeconds),
                                      ),
                                    );
                                  },

                                  icon: const Icon(
                                    Icons.forward_10,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                            CircleAvatar(
                              radius: 9,
                              child: Icon(Icons.more_horiz, size: 12),
                            ),
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 6),
                          child: SliderTheme(
                            data: SliderTheme.of(context).copyWith(
                              trackHeight: 1,
                              thumbShape: const RoundSliderThumbShape(
                                enabledThumbRadius: 5,
                                elevation: 0,
                              ),
                            ),
                            child: Slider(
                              value: _position.inSeconds.toDouble().clamp(
                                0,
                                _duration.inSeconds.toDouble(),
                              ),
                              min: 0,
                              max: _duration.inSeconds.toDouble() > 0
                                  ? _duration.inSeconds.toDouble()
                                  : 1,
                              onChanged: (value) async {
                                await player.seek(
                                  Duration(seconds: value.toInt()),
                                );
                              },
                              padding: EdgeInsets.all(0),
                              inactiveColor: Colors.grey,
                              activeColor: Theme.of(
                                context,
                              ).colorScheme.primary,
                            ),
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "${_position.inMinutes}:${(_position.inSeconds % 60).toString().padLeft(2, '0')}",
                              style: NormalText(context).copyWith(
                                color: Colors.grey,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Text(
                              "${_duration.inMinutes}:${(_duration.inSeconds % 60).toString().padLeft(2, '0')}",
                              style: NormalText(context).copyWith(
                                color: Colors.grey,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            SizedBox(
                              width: 220,
                              child: Text(
                                '${surah.surah_name_en} (${surahNameEng[widget.surahIndex]}) ${surah.surah_name_ur}',
                                style: NormalText(
                                  context,
                                ).copyWith(fontWeight: FontWeight.w600),
                                overflow: TextOverflow.ellipsis,
                                maxLines: 1,
                              ),
                            ),
                            Spacer(),
                            Icon(
                              CupertinoIcons.shuffle,
                              color: Colors.grey,
                              size: 16,
                            ),
                            const SizedBox(width: 10),
                            Icon(
                              CupertinoIcons.repeat,
                              color: Colors.grey,
                              size: 16,
                            ),
                          ],
                        ),
                        Text(
                          widget.name,
                          style: NormalText(context).copyWith(
                            fontWeight: FontWeight.w600,
                            color: Colors.grey,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            // Left side: List + 1.0x
                            Row(
                              children: [
                                Icon(
                                  CupertinoIcons.list_number,
                                  size: 18,
                                  color: Colors.grey,
                                ),
                                const SizedBox(width: 10),
                                Text(
                                  '1.0x',
                                  style: NormalText(context).copyWith(
                                    color: Colors.grey,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),

                            // Center: AirDrop image
                            Expanded(
                              child: Center(
                                child: Image.network(
                                  'https://cdn-icons-png.flaticon.com/512/1450/1450567.png',
                                  color: Colors.grey,
                                  height: 16,
                                ),
                              ),
                            ),
                            const SizedBox(width: 20),

                            // Right: Car icon
                            Icon(
                              CupertinoIcons.car,
                              size: 18,
                              color: Colors.grey,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  List<String> translationKeys = [
    "albanian_sherif_ahmeti_translation",
    "amazigh_ramdane_at_mansour_translation",
    "arabic_jalalayn_tafseer_translation",
    "arabic_muyassar_tafseer_translation",
    "quran_in_arabic_translation",
    "azerbaijan_mammadaliyev_and_bunyadov_translation",
    "bosnian_besim_korkut_translation",
    "chinese_ma_jian_translation",
    "czech_preklad_i_hrbek_translation",
    "divehi_translation",
    "dutch_salomo_keyzer_translation",
    "english_mohammad_habib_shakir_translation",
    "phonetique_transliteration_translation",
    "english_abdullah_yusuf_ali_translation",
    "finnish_qurandb_translation",
    "french_muhammad_hamidullah_translation",
    "german_abu_rida_muhammad_translation",
    "hindi_muhammad_farooq_khan_translation",
    "indonesian_translation",
    "italian_hamza_roberto_piccardo_translation",
    "japanese_translation",
    "kurdish_burhan_muhammad_amin_translation",
    "malay_abdullah_muhammad_basmeih_translation",
    "malayalam_cheriyamundam_abdul_hameed_translation",
    "norwegian_einar_berg_translation",
    "persian_naser_makarem_shirazi_translation",
    "polish_jozefa_bielawskiego_translation",
    "portuguese_samir_el_hayek_translation",
    "russian_elmir_kuliev_translation",
    "sindhi_taj_mehmood_amroti_translation",
    "somali_mahmud_muhammad_abduh_translation",
    "spanish_julio_cortes_translation",
    "swedish_knut_bernstrom_translation",
    "tamil_jan_turst_foundation_translation",
    "turkish_ali_bulac_translation",
    "urdu_fateh_muhammad_jalandhry_translation",
    "uzbek_muhammad_sodik_muhammad_yusuf_translation",
  ];
  List<String> flags = [
    'assets/images/flags/albanian.png',
    'assets/images/flags/arabic.png',
    'assets/images/flags/azerbaijani.png',
    'assets/images/flags/bengali.png',
    'assets/images/flags/bosnian.png',
    'assets/images/flags/chinese.png',
    'assets/images/flags/czech.png',
    'assets/images/flags/divehi.png',
    'assets/images/flags/dutch.png',
    'assets/images/flags/english.png',
    'assets/images/flags/finnish.png',
    'assets/images/flags/french.png',
    'assets/images/flags/german.png',
    'assets/images/flags/hindi.png',
    'assets/images/flags/indonesian.png',
    'assets/images/flags/italian.png',
    'assets/images/flags/japanese.png',
    'assets/images/flags/kurdish.png',
    'assets/images/flags/malay.png',
    'assets/images/flags/norwegian.png',
    'assets/images/flags/persian.png',
    'assets/images/flags/polish.png',
    'assets/images/flags/russian.png',
    'assets/images/flags/somali.png',
    'assets/images/flags/spanish.png',
    'assets/images/flags/swedish.png',
    'assets/images/flags/tamil.png',
    'assets/images/flags/turkish.png',
    'assets/images/flags/urdu.png',
    'assets/images/flags/uzbek.png',
  ];
}
