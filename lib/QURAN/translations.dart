import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pro/SETTINGS/font_screen.dart';
import 'package:pro/scroll_screen.dart';
import 'package:pro/utils/text.dart';
import '../provider/quran_provider.dart';

class Translations extends ConsumerStatefulWidget {
  final int indexSelected;
  const Translations({super.key, required this.indexSelected});

  @override
  ConsumerState<Translations> createState() => _TranslationsState();
}

class _TranslationsState extends ConsumerState<Translations> {
  int indexSelected = 0;
  int? lastSelectedTranslation; // track last selected from downloaded
  bool showAsTextTranslation = false; // existing

  double sliderValue = 2;
  bool showTranslations = true;
  List<int> downloaded = [5];
  List<int> available = [];
  Set<int> downloadingItems = {};

  @override
  void initState() {
    super.initState();
    indexSelected = widget.indexSelected;

    available = List.generate(
      flags.length,
      (i) => i,
    ).where((i) => !downloaded.contains(i)).toList();
  }

  @override
  Widget build(BuildContext context) {
    return ScrollScreen(
      child: Padding(
        padding: const EdgeInsets.only(top: 80),
        child: Container(
          padding: EdgeInsets.only(top: 10, left: 10, right: 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(32),
            color: Theme.of(context).splashColor,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 70,
                padding: EdgeInsets.symmetric(horizontal: 10),
                child: Row(
                  children: [
                    // Empty space before tabs to allow centering
                    Expanded(
                      child: Center(
                        child: Container(
                          padding: EdgeInsets.all(4),
                          height: 45,
                          decoration: BoxDecoration(
                            color: Theme.of(context).disabledColor,
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              // Translations Tab
                              GestureDetector(
                                onTap: () {
                                  setState(() {
                                    showTranslations = true;
                                  });
                                },
                                child: Container(
                                  width: 120,
                                  height: 40,
                                  decoration: BoxDecoration(
                                    color: showTranslations
                                        ? Theme.of(context).canvasColor
                                        : Colors.transparent,
                                    borderRadius: BorderRadius.circular(30),
                                  ),
                                  alignment: Alignment.center,
                                  child: Text(
                                    'Translations',
                                    style: NormalText(context).copyWith(
                                      color: showTranslations
                                          ? Theme.of(
                                              context,
                                            ).colorScheme.onSurface
                                          : Colors.grey,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 18,
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(width: 8),
                              // Appearance Tab
                              GestureDetector(
                                onTap: () {
                                  setState(() {
                                    showTranslations = false;
                                  });
                                },
                                child: Container(
                                  width: 120,
                                  height: 40,
                                  decoration: BoxDecoration(
                                    color: !showTranslations
                                        ? Theme.of(context).canvasColor
                                        : Colors.transparent,
                                    borderRadius: BorderRadius.circular(30),
                                  ),
                                  alignment: Alignment.center,
                                  child: Text(
                                    'Appearance',
                                    style: NormalText(context).copyWith(
                                      color: !showTranslations
                                          ? Theme.of(
                                              context,
                                            ).colorScheme.onSurface
                                          : Colors.grey,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 18,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    // Close button on the right
                    GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: CircleAvatar(
                        backgroundColor: Theme.of(context).cardColor,
                        child: Icon(
                          Icons.close,
                          size: 32,
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 20),

              // ------------------- CONDITIONAL CONTENT -------------------
              if (showTranslations) ...[
                Container(
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: Column(
                    children: [
                      ListTile(
                        horizontalTitleGap: 12,
                        minVerticalPadding: 0,
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 14,
                        ),
                        minTileHeight: 0,
                        minLeadingWidth: 0,
                        leading: CircleAvatar(
                          radius: 18,
                          backgroundImage: AssetImage(flags[1]),
                        ),
                        title: Text(
                          'Quran in arabic',
                          style: NormalText(context).copyWith(
                            height: 1.2,
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        subtitle: Text(
                          'القرآن باللغۃ العربیۃ',
                          style: NormalText(
                            context,
                          ).copyWith(color: Colors.grey),
                        ),
                        trailing: GestureDetector(
                          onTap: () {},
                          child: Icon(
                            CupertinoIcons.check_mark,
                            color: Theme.of(context).colorScheme.primary,
                            size: 20,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 40),
                        child: const Divider(thickness: 0.5),
                      ),

                      Padding(
                        padding: const EdgeInsets.only(
                          left: 16,
                          right: 8,
                          bottom: 10,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'As Text',
                              style: NormalText(context).copyWith(fontSize: 18),
                            ),
                            Transform.scale(
                              scale: 0.8,
                              child: CupertinoSwitch(
                                value: showAsTextTranslation,
                                onChanged: (val) {
                                  setState(() {
                                    showAsTextTranslation = val;

                                    if (val) {
                                      // SWITCH ON: hide currently selected translation in Surah page
                                      if (lastSelectedTranslation != null) {
                                        ref
                                                .read(
                                                  selectedTranslationProvider
                                                      .notifier,
                                                )
                                                .state =
                                            -1;
                                      }
                                    } else {
                                      // SWITCH OFF: restore last selected translation
                                      if (lastSelectedTranslation != null) {
                                        ref
                                                .read(
                                                  selectedTranslationProvider
                                                      .notifier,
                                                )
                                                .state =
                                            lastSelectedTranslation!;
                                      }
                                    }
                                  });
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 4),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    'The option as a text allows you to have text instead of Images for Arabic ONLY so you can have bigger characters and change the fonts',
                    style: NormalText(
                      context,
                    ).copyWith(color: Theme.of(context).dividerColor),
                  ),
                ),
                const SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsets.only(left: 10, bottom: 2),
                  child: Text(
                    'Downloaded'.toUpperCase(),
                    style: NormalText(context).copyWith(color: Colors.grey),
                  ),
                ),

                Container(
                  padding: EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: ListView.separated(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: downloaded.length,
                    separatorBuilder: (_, __) => Divider(thickness: 0.5),
                    itemBuilder: (context, index) {
                      final actualIndex = downloaded[index];

                      return ListTile(
                        horizontalTitleGap: 12,
                        minVerticalPadding: 0,
                        contentPadding: EdgeInsets.symmetric(horizontal: 12),
                        minTileHeight: 0,
                        minLeadingWidth: 0,
                        leading: CircleAvatar(
                          radius: 18,
                          backgroundImage: AssetImage(flags[actualIndex]),
                        ),
                        title: Text(
                          translationKeys[actualIndex].replaceAll(
                            '_translation',
                            '',
                          ),
                          style: NormalText(
                            context,
                          ).copyWith(fontSize: 18, fontWeight: FontWeight.w500),
                        ),
                        subtitle: Text(
                          translationKeys[actualIndex].replaceAll(
                            '_translation',
                            '',
                          ),
                          style: NormalText(
                            context,
                          ).copyWith(color: Colors.grey),
                        ),
                        onTap: () {
                          lastSelectedTranslation =
                              actualIndex; // <-- important
                          ref.read(selectedTranslationProvider.notifier).state =
                              actualIndex;
                          setState(() {});
                        },

                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            // Show check mark if this translation is selected
                            if (ref.watch(selectedTranslationProvider) ==
                                actualIndex)
                              Icon(
                                CupertinoIcons.check_mark,
                                color: Theme.of(context).colorScheme.primary,
                                size: 16,
                              ),
                            SizedBox(width: 6),
                            GestureDetector(
                              onTap: () {
                                lastSelectedTranslation = actualIndex;
                                ref
                                        .read(
                                          selectedTranslationProvider.notifier,
                                        )
                                        .state =
                                    actualIndex;
                                setState(() {});
                              },

                              child: Icon(
                                CupertinoIcons.delete,
                                color: Theme.of(context).primaryColor,
                                size: 22,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 4),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    'Choose translation languages. You can select max 2 translations.',
                    style: NormalText(context).copyWith(color: Colors.grey),
                  ),
                ),
                SizedBox(height: 20),
                Container(
                  padding: EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: ListTile(
                    horizontalTitleGap: 12,
                    minVerticalPadding: 0,
                    contentPadding: EdgeInsets.symmetric(horizontal: 12),
                    minTileHeight: 0,
                    minLeadingWidth: 0,
                    leading: CircleAvatar(
                      radius: 18,
                      backgroundImage: AssetImage(flags[1]),
                    ),

                    title: Text(
                      translationKeys[2].replaceAll('_translation', ''),
                      style: NormalText(context).copyWith(
                        height: 1.2,
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    subtitle: Text(
                      translationKeys[2].replaceAll('_translation', ''),
                      style: NormalText(context).copyWith(color: Colors.grey),
                    ),
                    trailing: Icon(
                      CupertinoIcons.cloud_download,
                      color: Theme.of(context).primaryColor,
                      size: 22,
                    ),
                  ),
                ),
                SizedBox(height: 20),
                Container(
                  padding: EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: ListView.separated(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: available.length,
                    separatorBuilder: (context, index) => Padding(
                      padding: EdgeInsets.only(left: 41),
                      child: Divider(thickness: 0.5),
                    ),
                    itemBuilder: (context, index) {
                      final actualIndex = available[index];

                      return Container(
                        child: ListTile(
                          horizontalTitleGap: 12,
                          minVerticalPadding: 0,
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: 18,
                            vertical: 8,
                          ),
                          minTileHeight: 0,
                          minLeadingWidth: 0,

                          leading: CircleAvatar(
                            radius: 18,
                            backgroundImage: AssetImage(flags[actualIndex]),
                          ),

                          trailing: GestureDetector(
                            onTap: () async {
                              if (downloadingItems.contains(actualIndex)) {
                                return; // already downloading
                              }

                              // start downloading
                              setState(() {
                                downloadingItems.add(actualIndex);
                              });

                              // simulate download for 2 seconds
                              await Future.delayed(Duration(seconds: 2));

                              // remove from downloading, move item to downloaded
                              setState(() {
                                downloadingItems.remove(actualIndex);
                                if (!downloaded.contains(actualIndex)) {
                                  downloaded.add(actualIndex);
                                  available.remove(actualIndex);
                                }
                              });

                              // show alert dialog for 2 seconds
                              showDialog(
                                context: context,
                                barrierDismissible: false,
                                builder: (context) {
                                  Future.delayed(Duration(seconds: 2), () {
                                    Navigator.of(context).pop();
                                  });
                                  return Dialog(
                                    backgroundColor: Colors.black,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: SizedBox(
                                      height: 240,
                                      width: 60,
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          // Tick Icon (can replace with animated tick if needed)
                                          Icon(
                                            CupertinoIcons.check_mark,
                                            color: Colors.white,
                                            size: 80,
                                          ),
                                          SizedBox(height: 20),
                                          Text(
                                            "${translationKeys[actualIndex].replaceAll('_translation', '')} downloaded",
                                            textAlign: TextAlign.center,
                                            style: NormalText(context),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              );
                            },
                            child: downloadingItems.contains(actualIndex)
                                ? SizedBox(
                                    width: 18,
                                    height: 18,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color: Theme.of(
                                        context,
                                      ).colorScheme.primary,
                                    ),
                                  )
                                : Icon(
                                    CupertinoIcons.cloud_download,
                                    color: Theme.of(context).primaryColor,
                                    size: 22,
                                  ),
                          ),

                          title: Text(
                            translationKeys[actualIndex],
                            style: NormalText(context).copyWith(
                              height: 1.2,
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                            ),
                          ),

                          subtitle: Text(
                            translationKeys[actualIndex],
                            style: NormalText(
                              context,
                            ).copyWith(color: Colors.grey),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                /**
                 * 
                 * 
                 * 
                 * 
                 * 
                 * 
                 * 
                 * 
                 * 
                 * 
                 * 
                 * 
                 * 
                 * 
                 * 
                 * 
                 * 
                 * 
                 * 
                 * 
                 * 
                 * 
                 * 
                 * 
                 * 
                 * 
                 * 
                 * 
                 * 
                 * 
                 * 
                 * 
                 * 
                 * 
                 * 
                 * 
                 * 
                 */
              ] else ...[
                Container(
                  padding: EdgeInsets.all(10),
                  height: MediaQuery.of(context).size.height,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 10),
                        child: Text(
                          'Text Style',
                          style: NormalText(context).copyWith(
                            color: Colors.grey,
                            fontSize: 20,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      const SizedBox(height: 4),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => FontScreen(),
                            ),
                          );
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            vertical: 22,
                            horizontal: 20,
                          ),
                          decoration: BoxDecoration(
                            color: Theme.of(context).cardColor,
                            borderRadius: BorderRadius.circular(22),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Font & Size',
                                style: NormalText(context).copyWith(
                                  height: 1.2,
                                  fontSize: 20,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              Icon(Icons.arrow_forward_ios, size: 18),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: 16),
                      Padding(
                        padding: const EdgeInsets.only(left: 10),
                        child: Text(
                          'Scroll Speed',
                          style: NormalText(context).copyWith(
                            color: Colors.grey,
                            fontSize: 20,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Container(
                        padding: EdgeInsets.symmetric(
                          vertical: 28,
                          horizontal: 20,
                        ),
                        decoration: BoxDecoration(
                          color: Theme.of(context).cardColor,
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: SliderTheme(
                          data: SliderTheme.of(context).copyWith(
                            trackHeight: 1,
                            thumbShape: RoundSliderThumbShape(
                              enabledThumbRadius: 8,
                            ),
                            overlayShape: RoundSliderOverlayShape(
                              overlayRadius: 12,
                            ),
                          ),
                          child: Slider(
                            value: sliderValue,
                            min: 0,
                            max: 4,
                            divisions: 4,
                            label: (sliderValue * 100).round().toString(),
                            activeColor: Theme.of(context).primaryColor,
                            inactiveColor: Colors.grey,
                            onChanged: (value) {
                              setState(() {
                                sliderValue = value;
                              });
                            },
                          ),
                        ),
                      ),
                      SizedBox(height: 20),
                      Container(
                        padding: EdgeInsets.symmetric(
                          vertical: 20,
                          horizontal: 20,
                        ),
                        decoration: BoxDecoration(
                          color: Theme.of(context).cardColor,
                          borderRadius: BorderRadius.circular(22),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Audio Sync',
                              style: NormalText(context).copyWith(
                                height: 1.2,
                                fontSize: 20,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Icon(
                              CupertinoIcons.lock_fill,
                              size: 18,
                              color: Theme.of(context).primaryColor,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 4),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Text(
                          'The Quran verses are synchronized with the audio in a good way. Available for some reciters only',
                          style: NormalText(
                            context,
                          ).copyWith(color: Colors.grey),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  List<String> translationKeys = [
    "Albanian - Sherif Ahmeti",
    "Amazigh - Ramdane At Mansour",
    "Arabic - Jalalayn Tafseer",
    "Arabic - Muyassar Tafseer",
    "Quran In Arabic",
    "Azerbaijan - Mammadaliyev And Bunyadov",
    "Bosnian - Besim Korkut",
    "Chinese - Ma Jian",
    "Czech - Preklad I Hrbek",
    "Divehi",
    "Dutch - Salomo Keyzer",
    "English - Mohammad Habib Shakir",
    "Phonetique - Transliteration",
    "English - Abdullah Yusuf Ali",
    "Finnish - Qurandb",
    "French - Muhammad Hamidullah",
    "German - Abu Rida Muhammad",
    "Hindi - Muhammad Farooq Khan",
    "Indonesian",
    "Italian - Hamza Roberto Piccardo",
    "Japanese",
    "Kurdish - Burhan Muhammad Amin",
    "Malay - Abdullah Muhammad Basmeih",
    "Malayalam - Cheriyamundam Abdul Hameed",
    "Norwegian - Einar Berg",
    "Persian - Naser Makarem Shirazi",
    "Polish - Jozefa Bielawskiego",
    "Portuguese - Samir El Hayek",
    "Russian - Elmir Kuliev",
    "Sindhi - Taj Mehmood Amroti",
    "Somali - Mahmud Muhammad Abduh",
    "Spanish - Julio Cortes",
    "Swedish - Knut Bernstrom",
    "Tamil - Jan Turst Foundation",
    "Turkish - Ali Bulac",
    "Urdu - Fateh Muhammad Jalandhry",
    "Uzbek - Muhammad Sodik Muhammad Yusuf",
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
