import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pro/READER/list_data.dart';
import 'package:pro/READER/reader_juz_list.dart';
import 'package:pro/READER/reader_quran.dart';
import 'package:pro/READER/reader_surah_list.dart';
import 'package:pro/READER/quran_pdf.dart';
import 'package:pro/scroll_screen.dart';
import 'package:pro/utils/text.dart';

class Reader extends ConsumerStatefulWidget {
  const Reader({super.key});

  @override
  ConsumerState<Reader> createState() => _ReaderState();
}

class _ReaderState extends ConsumerState<Reader> {
  List<String> names = [
    'The Holy Quran',
    'Mus\'haf Madina Nabawiya',
    'Mushaf al-Tajwid',
    'Quran in French',
    'Quran in English',
    'Quran in Indonesian',
    'Quran in Turkish',
    'Quran in Urdu',
    'Mus\'haf Qaloon',
    'Mus\'haf Warsh',
    'Mus\'haf Al Douri',
    'Mus\'haf Qatar',
    'Quran Madina 1',
    'Quran Madina 2',
  ];
  List<String> images = [
    'assets/images/reader1.webp',
    'assets/images/reader2.jpeg',
    'assets/images/reader3.webp',
    'assets/images/reader1.webp',
    'assets/images/reader2.jpeg',
    'assets/images/reader3.webp',
    'assets/images/reader1.webp',
    'assets/images/reader2.jpeg',
    'assets/images/reader3.webp',
    'assets/images/reader1.webp',
    'assets/images/reader2.jpeg',
    'assets/images/reader3.webp',
    'assets/images/reader13.png',
    'assets/images/reader14.png',
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 40,
        actions: [
          CircleAvatar(
            backgroundColor: Theme.of(context).cardColor,
            child: Icon(
              CupertinoIcons.search,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          SizedBox(width: 16),
        ],
      ),
      body: ScrollScreen(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 10),
              child: Text(
                'Reader',
                style: NormalText(
                  context,
                ).copyWith(fontSize: 34, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.only(left: 20),
              child: SizedBox(
                height: 230,
                child: ListView.builder(
                  itemCount: 14,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    // text & image container
                    return GestureDetector(
                      onTap: () {
                        String pdfUrl = '';
                        if (index == 0) {
                          pdfUrl =
                              'https://softfingersofficial.site/pro/pdf/equran1.pdf';
                        } else if (index == 2) {
                          pdfUrl =
                              'https://softfingersofficial.site/pro/pdf/equran3.pdf';
                        } else if (index == 12) {
                          pdfUrl =
                              'https://softfingersofficial.site/pro/pdf/equran13.pdf';
                        } else if (index == 13) {
                          pdfUrl =
                              'https://softfingersofficial.site/pro/pdf/equran14.pdf';
                        }
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => QuranPdf(pdfUrl: pdfUrl),
                          ),
                        );
                                            },
                      child: Padding(
                        padding: const EdgeInsets.only(right: 10),
                        child: SizedBox(
                          width: 130,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // image container
                              SizedBox(
                                width: 130,
                                height: 190,
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: Image.asset(
                                    images[index],
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                names[index],
                                style: NormalText(
                                  context,
                                ).copyWith(height: 1.1, fontSize: 16),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.only(left: 10, right: 10, top: 30),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Continue Reading',
                    style: NormalText(
                      context,
                    ).copyWith(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    padding: EdgeInsets.symmetric(vertical: 34, horizontal: 10),
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Theme.of(context).cardColor,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Center(
                      child: Text(
                        'Your last reading appears here',
                        style: NormalText(context).copyWith(
                          fontSize: 16,
                          color: Theme.of(context).dividerColor,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Surah',
                          style: NormalText(
                            context,
                          ).copyWith(fontSize: 26, fontWeight: FontWeight.bold),
                        ),
                        Text(
                          'Search',
                          style: PrimaryText(context).copyWith(
                            fontSize: 18,
                            color: Theme.of(context).primaryColor,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: EdgeInsets.only(top: 12, bottom: 20),
                    decoration: BoxDecoration(
                      color: Theme.of(context).cardColor,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    width: double.infinity,
                    height: 355,
                    child: Column(
                      children: [
                        SizedBox(
                          height: 270,
                          child: ListView.separated(
                            separatorBuilder: (context, index) {
                              return Padding(
                                padding: const EdgeInsets.only(left: 32),
                                child: Divider(thickness: 0.4, height: 26),
                              );
                            },
                            physics: NeverScrollableScrollPhysics(),
                            itemCount: 4,
                            itemBuilder: (context, index) {
                              return Column(
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (_) => ReaderQuran(
                                            startPage: surahPageList[index],
                                          ),
                                        ),
                                      );
                                    },
                                    child: ListTile(
                                      contentPadding:
                                          const EdgeInsets.symmetric(
                                            horizontal: 18,
                                          ),
                                      minTileHeight: 0,
                                      minVerticalPadding: 0,
                                      leading: Text(
                                        '${index + 1}',
                                        style: NormalText(context).copyWith(
                                          color: Theme.of(context).dividerColor,
                                          fontSize: 14,
                                        ),
                                      ),
                                      minLeadingWidth: 2,
                                      horizontalTitleGap: 12,
                                      title: Row(
                                        children: [
                                          Text(
                                            namesEng[index],
                                            style: NormalText(context).copyWith(
                                              fontSize: 18,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          const SizedBox(width: 4),
                                          Text(
                                            namesAr[index],
                                            style: NormalText(context).copyWith(
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                      subtitle: Text(
                                        '${ayahNo[index]} ayah, ${revelation[index]}',
                                        style: NormalText(context).copyWith(
                                          color: Theme.of(context).dividerColor,
                                        ),
                                      ),
                                      trailing: Text(
                                        '${surahPageList[index]}',
                                        style: NormalText(context).copyWith(
                                          color: Theme.of(context).dividerColor,
                                          fontSize: 16,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              );
                            },
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 28),
                          child: Divider(thickness: 0.4, height: 26),
                        ),
                        Spacer(),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ReaderSurahList(),
                                ),
                              );
                            },
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'See 110 more',
                                  style: PrimaryText(context).copyWith(
                                    color: Theme.of(context).primaryColor,
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Icon(
                                  CupertinoIcons.forward,
                                  size: 22,
                                  color: Colors.pink,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Text(
                      'Juzʼ',
                      style: NormalText(
                        context,
                      ).copyWith(fontSize: 26, fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.only(top: 12, bottom: 20),
                    decoration: BoxDecoration(
                      color: Theme.of(context).cardColor,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    width: double.infinity,
                    height: 355,
                    child: Column(
                      children: [
                        SizedBox(
                          height: 270,
                          child: ListView.separated(
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: 4,
                            separatorBuilder: (_, __) => const Padding(
                              padding: EdgeInsets.only(left: 50),
                              child: Divider(thickness: 0.4, height: 26),
                            ),
                            itemBuilder: (context, index) {
                              return GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => ReaderQuran(
                                        startPage: juzPageList[index],
                                      ),
                                    ),
                                  );
                                },
                                child: ListTile(
                                  contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 18,
                                  ),
                                  minTileHeight: 0,
                                  minVerticalPadding: 0,
                                  leading: Container(
                                    padding: const EdgeInsets.all(6),
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                        width: 2,
                                        color: Theme.of(context).primaryColor,
                                      ),
                                      shape: BoxShape.circle,
                                    ),
                                    child: Text(
                                      '${index + 1}',
                                      style: NormalText(context),
                                    ),
                                  ),
                                  minLeadingWidth: 2,
                                  horizontalTitleGap: 12,
                                  title: Text(
                                    'بِسْمِ اللّٰهِ الرَّحْمٰنِ الرَّحِیْمِ',
                                    style: NormalText(context).copyWith(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  subtitle: Text(
                                    'Surah Al-Fatihah, Ayah ${index + 1}',
                                    style: NormalText(context).copyWith(
                                      color: Theme.of(context).dividerColor,
                                    ),
                                  ),
                                  trailing: Text(
                                    '${juzPageList[index]}',
                                    style: NormalText(context).copyWith(
                                      color: Theme.of(context).dividerColor,
                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                        const Padding(
                          padding: EdgeInsets.only(left: 50),
                          child: Divider(thickness: 0.4, height: 26),
                        ),
                        const Spacer(),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ReaderJuzList(),
                                ),
                              );
                            },
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'See 26 more',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.pink,
                                  ),
                                ),
                                const Icon(
                                  CupertinoIcons.forward,
                                  size: 22,
                                  color: Colors.pink,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Text(
                'Verse of the day',
                style: NormalText(
                  context,
                ).copyWith(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Text(
                'Surah Al-Baqarah',
                style: NormalText(
                  context,
                ).copyWith(fontSize: 18, color: Theme.of(context).dividerColor),
              ),
            ),

            Container(
              margin: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              width: double.infinity,
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(24),
              ),

              padding: EdgeInsets.all(16),
              child: Column(
                children: [
                  Text(
                    'خَتَمَ اللّٰهُ عَلٰى قُلُوْبِهِمْ وَ عَلٰى سَمْعِهِمْؕ-وَ عَلٰۤى اَبْصَارِهِمْ غِشَاوَةٌ٘-وَّ لَهُمْ عَذَابٌ عَظِیْمٌ',
                    style: NormalText(
                      context,
                    ).copyWith(fontSize: 20, fontWeight: FontWeight.bold),
                    textAlign: TextAlign.right,
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Text(
                        'Surah 2, ayah 7',
                        style: NormalText(context).copyWith(
                          fontSize: 14,
                          color: Theme.of(context).dividerColor,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<String> namesEng = [
    'Surah Al-Fatihah',
    'Surah Al-Baqarah',
    'Surah Ali Imran',
    'Surah An-Nisa',
  ];

  List<String> namesAr = [
    'سورة الفاتحة',
    'سورة البقرة',
    'سورة آل عمران',
    'سورة النساء',
  ];

  List<String> ayahNo = ['7', '286', '200', '176'];

  List<String> revelation = ['Meccan', 'Medinan', 'Medinan', 'Medinan'];
}

List<int> juzPageList = [1, 22, 42, 62];
