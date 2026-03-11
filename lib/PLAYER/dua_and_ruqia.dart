import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pro/utils/text.dart';
import 'package:readmore/readmore.dart';

class DuaAndRuqia extends ConsumerStatefulWidget {
  const DuaAndRuqia({super.key});

  @override
  ConsumerState<DuaAndRuqia> createState() => _DuaAndRuqiaState();
}

class _DuaAndRuqiaState extends ConsumerState<DuaAndRuqia> {
  int indexSelected = 0;
  int? lastSelectedTranslation; // track last selected from downloaded
  bool showAsTextTranslation = false; // existing

  double sliderValue = 2;
  bool showDua = true;
  List<int> downloaded = [5];
  List<int> available = [];
  Set<int> downloadingItems = {};

  @override
  void initState() {
    super.initState();

    available = List.generate(
      flags.length,
      (i) => i,
    ).where((i) => !downloaded.contains(i)).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 70,
        leadingWidth: 60,
        leading: Padding(
          padding: const EdgeInsets.only(bottom: 10, left: 16),
          child: GestureDetector(
            onTap: () {
              Navigator.pop(context);
            },
            child: CircleAvatar(
              backgroundColor: Theme.of(context).cardColor,
              child: Icon(Icons.close, size: 32),
            ),
          ),
        ),
        title: Padding(
          padding: EdgeInsetsGeometry.only(bottom: 10),
          child: Container(
            height: 70,
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: Expanded(
              child: Center(
                child: Container(
                  padding: EdgeInsets.all(4),
                  height: 45,
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Translations Tab
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            showDua = true;
                          });
                        },
                        child: Container(
                          width: 120,
                          height: 40,
                          decoration: BoxDecoration(
                            color: showDua
                                ? Theme.of(context).disabledColor
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(30),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            'Duaa',
                            style: NormalText(context).copyWith(
                              color: showDua ? Colors.black : Colors.grey,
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
                            showDua = false;
                          });
                        },
                        child: Container(
                          width: 140,
                          height: 40,
                          decoration: BoxDecoration(
                            color: !showDua
                                ? Theme.of(context).disabledColor
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(30),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            'Ruqia&Tilawates',
                            style: NormalText(context).copyWith(
                              color: !showDua ? Colors.black : Colors.grey,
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
          ),
        ),
        centerTitle: true,
        actions: [
          GestureDetector(
            onTap: () {
              Navigator.pop(context);
            },
            child: CircleAvatar(
              backgroundColor: Theme.of(context).cardColor,
              child: Icon(CupertinoIcons.ellipsis, size: 32),
            ),
          ),
          const SizedBox(width: 10),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (showDua) ...[
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                    decoration: BoxDecoration(
                      color: Theme.of(context).cardColor,
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: Row(
                      children: [
                        GestureDetector(
                          onTap: () {
                            Navigator.pop(context);
                          },
                          child: Icon(CupertinoIcons.search),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Surah',
                          style: NormalText(context).copyWith(
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                            color: Theme.of(context).dividerColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 30),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30),
                  child: Container(
                    padding: EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Theme.of(context).cardColor,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    width: double.infinity,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            CircleAvatar(
                              radius: 48,
                              backgroundImage: AssetImage(
                                'assets/images/logo.png',
                              ),
                            ),
                            const SizedBox(width: 14),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,

                              children: [
                                Text(
                                  'Duaa',
                                  style: NormalText(context).copyWith(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                Text(
                                  'Recorded 15 surah',
                                  style: NormalText(context).copyWith(
                                    color: Theme.of(context).dividerColor,
                                    fontSize: 18,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Row(
                                  children: [
                                    Container(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 10,
                                        vertical: 4,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Theme.of(context).primaryColor,

                                        borderRadius: BorderRadius.circular(30),
                                      ),
                                      child: Row(
                                        children: [
                                          Icon(
                                            CupertinoIcons.cloud_download,
                                            size: 22,
                                            color: Colors.white,
                                          ),
                                          const SizedBox(width: 8),
                                          Text(
                                            'ALL',
                                            style: NormalText(context).copyWith(
                                              color: Colors.white,
                                              fontSize: 16,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        ReadMoreText(
                          'Sheikh Yasser Bin Rashid Al Dosari is one of the Quran reciters in Saudi Arabia and one of Imams of Al- Masjid Al-haram (the Holy mosque of Mecca) since 1436/2005, this is a great position culminating his efforts at learning and reading Quran, his voice is beautiful and influential and his recitation is impeccable. Sheikh Yasser Al Dosari was born in Kherg governorate in Saudi Arabia and started to learn Quran at his Adolescence when his father promised to buy a computer for him as a prize for memorizing Juz\' Amma . His father encouraged him to complete memorizing Quran, so he made him join Quran memorization centers till he was 15, then he began his journey as imam in a small mosque then he was officially appointed as imam at one of Riyadh mosques when he was 18. He moved between other mosques until he became the Imam of Al-masjid Al-Haram (the holy mosque of Mecca) and it\'s the greatest position for any Quran reciter. Sheikh Yasser Al Dosari is also specialized at Fiqh and Islamic sharia provisions; he studied Fiqh in the Faculty of Sharia in Imam Mohamed Bin Saud University and then obtained a master\'s degree and PHD in comparative Fiqh. Sheikh Yasser has many Fiqh researches and studies related to judicial and economic affairs. Sheikh Yasser has a TV channel (Ayyat TV channel); he founded it in cooperation with Sheikh Nasser Al El-Qatami. He also appears at number of TV channels and radio stations and used to publish his articles in local and international newspapers and magazines',
                          style: NormalText(context).copyWith(
                            color: Colors.grey,
                            fontSize: 16,
                            height: 1,
                          ),
                          trimLines: 3,
                          trimCollapsedText: 'More',
                          trimExpandedText: 'Less',
                          trimMode: TrimMode.Line,
                          lessStyle: PrimaryText(context).copyWith(
                            color: Theme.of(context).primaryColor,
                            fontWeight: FontWeight.bold,
                          ),
                          moreStyle: PrimaryText(context).copyWith(
                            color: Theme.of(context).primaryColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 30,
                    vertical: 20,
                  ),
                  child: SizedBox(
                    height: 50, // Give enough height for 2 rows
                    child: GridView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: 2,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 16,
                        childAspectRatio: 3.8,
                      ),
                      itemBuilder: (context, index) {
                        return Container(
                          padding: EdgeInsets.symmetric(vertical: 0),
                          decoration: BoxDecoration(
                            color: Theme.of(context).cardColor,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                index == 0
                                    ? CupertinoIcons.play_arrow_solid
                                    : CupertinoIcons.shuffle,
                                size: 22,
                                color: Theme.of(context).primaryColor,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                index == 0 ? 'Play' : 'Shuffle',
                                style: PrimaryText(context).copyWith(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 18,
                                  color: Theme.of(context).primaryColor,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Container(
                    margin: EdgeInsets.symmetric(vertical: 16),
                    decoration: BoxDecoration(
                      color: Theme.of(context).cardColor,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: ListView.separated(
                      separatorBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.only(left: 32),
                          child: Divider(thickness: 0.4, height: 8),
                        );
                      },
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: 10,
                      itemBuilder: (context, index) {
                        return Column(
                          children: [
                            GestureDetector(
                              onTap: () {
                                // Navigator.push(
                                //   context,
                                //   MaterialPageRoute(
                                //     builder: (context) => SurahPage(
                                //       surahIndex: index,
                                //       name: widget.name,
                                //     ),
                                //   ),
                                // );
                              },
                              child: ListTile(
                                minTileHeight: 0,
                                minVerticalPadding: 0,
                                minLeadingWidth: 10,
                                horizontalTitleGap: 12,
                                contentPadding: EdgeInsets.symmetric(
                                  horizontal: 20,
                                  vertical: 14,
                                ),
                                leading: Text(
                                  '${index + 1}',
                                  style: NormalText(context).copyWith(
                                    fontWeight: FontWeight.w400,
                                    color: Colors.grey,
                                    fontSize: 12,
                                  ),
                                ),

                                title: SizedBox(
                                  width: 20,
                                  child: Text(
                                    'Reciter Name',
                                    style: NormalText(context).copyWith(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),

                                subtitle: Text(
                                  'اردو نام',
                                  style: NormalText(
                                    context,
                                  ).copyWith(fontSize: 16),
                                ),
                                trailing: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      CupertinoIcons.cloud_download,
                                      size: 24,
                                      color: Theme.of(context).primaryColor,
                                    ),
                                    const SizedBox(width: 12),
                                    Icon(
                                      CupertinoIcons.ellipsis,
                                      size: 24,
                                      color: Theme.of(context).primaryColor,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                ),
              ] else ...[
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                    decoration: BoxDecoration(
                      color: Theme.of(context).cardColor,
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: Row(
                      children: [
                        GestureDetector(
                          onTap: () {
                            Navigator.pop(context);
                          },
                          child: Icon(CupertinoIcons.search),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Surah',
                          style: NormalText(context).copyWith(
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                            color: Theme.of(context).dividerColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 30),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30),
                  child: Container(
                    padding: EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Theme.of(context).cardColor,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    width: double.infinity,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            CircleAvatar(
                              radius: 48,
                              backgroundImage: AssetImage(
                                'assets/images/logo.png',
                              ),
                            ),
                            const SizedBox(width: 14),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,

                              children: [
                                Text(
                                  'Tilawates & Ruqia',
                                  style: NormalText(context).copyWith(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                Text(
                                  'Recorded 15 surah',
                                  style: NormalText(context).copyWith(
                                    color: Theme.of(context).dividerColor,
                                    fontSize: 18,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Row(
                                  children: [
                                    Container(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 10,
                                        vertical: 4,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Theme.of(context).primaryColor,

                                        borderRadius: BorderRadius.circular(30),
                                      ),
                                      child: Row(
                                        children: [
                                          Icon(
                                            CupertinoIcons.cloud_download,
                                            size: 22,
                                            color: Colors.white,
                                          ),
                                          const SizedBox(width: 8),
                                          Text(
                                            'ALL',
                                            style: NormalText(context).copyWith(
                                              color: Colors.white,
                                              fontSize: 16,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        ReadMoreText(
                          'Sheikh Yasser Bin Rashid Al Dosari is one of the Quran reciters in Saudi Arabia and one of Imams of Al- Masjid Al-haram (the Holy mosque of Mecca) since 1436/2005, this is a great position culminating his efforts at learning and reading Quran, his voice is beautiful and influential and his recitation is impeccable. Sheikh Yasser Al Dosari was born in Kherg governorate in Saudi Arabia and started to learn Quran at his Adolescence when his father promised to buy a computer for him as a prize for memorizing Juz\' Amma . His father encouraged him to complete memorizing Quran, so he made him join Quran memorization centers till he was 15, then he began his journey as imam in a small mosque then he was officially appointed as imam at one of Riyadh mosques when he was 18. He moved between other mosques until he became the Imam of Al-masjid Al-Haram (the holy mosque of Mecca) and it\'s the greatest position for any Quran reciter. Sheikh Yasser Al Dosari is also specialized at Fiqh and Islamic sharia provisions; he studied Fiqh in the Faculty of Sharia in Imam Mohamed Bin Saud University and then obtained a master\'s degree and PHD in comparative Fiqh. Sheikh Yasser has many Fiqh researches and studies related to judicial and economic affairs. Sheikh Yasser has a TV channel (Ayyat TV channel); he founded it in cooperation with Sheikh Nasser Al El-Qatami. He also appears at number of TV channels and radio stations and used to publish his articles in local and international newspapers and magazines',
                          style: NormalText(context).copyWith(
                            color: Colors.grey,
                            fontSize: 16,
                            height: 1,
                          ),
                          trimLines: 3,
                          trimCollapsedText: 'More',
                          trimExpandedText: 'Less',
                          trimMode: TrimMode.Line,
                          lessStyle: PrimaryText(context).copyWith(
                            color: Theme.of(context).primaryColor,
                            fontWeight: FontWeight.bold,
                          ),
                          moreStyle: PrimaryText(context).copyWith(
                            color: Theme.of(context).primaryColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 30,
                    vertical: 20,
                  ),
                  child: SizedBox(
                    height: 50, // Give enough height for 2 rows
                    child: GridView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: 2,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 16,
                        childAspectRatio: 3.8,
                      ),
                      itemBuilder: (context, index) {
                        return Container(
                          padding: EdgeInsets.symmetric(vertical: 0),
                          decoration: BoxDecoration(
                            color: Theme.of(context).cardColor,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                index == 0
                                    ? CupertinoIcons.play_arrow_solid
                                    : CupertinoIcons.shuffle,
                                size: 22,
                                color: Theme.of(context).primaryColor,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                index == 0 ? 'Play' : 'Shuffle',
                                style: PrimaryText(context).copyWith(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 18,
                                  color: Theme.of(context).primaryColor,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Container(
                    margin: EdgeInsets.symmetric(vertical: 16),
                    decoration: BoxDecoration(
                      color: Theme.of(context).cardColor,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: ListView.separated(
                      separatorBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.only(left: 32),
                          child: Divider(thickness: 0.4, height: 8),
                        );
                      },
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: 10,
                      itemBuilder: (context, index) {
                        return Column(
                          children: [
                            GestureDetector(
                              onTap: () {
                                // Navigator.push(
                                //   context,
                                //   MaterialPageRoute(
                                //     builder: (context) => SurahPage(
                                //       surahIndex: index,
                                //       name: widget.name,
                                //     ),
                                //   ),
                                // );
                              },
                              child: ListTile(
                                minTileHeight: 0,
                                minVerticalPadding: 0,
                                minLeadingWidth: 10,
                                horizontalTitleGap: 12,
                                contentPadding: EdgeInsets.symmetric(
                                  horizontal: 20,
                                  vertical: 14,
                                ),
                                leading: Text(
                                  '${index + 1}',
                                  style: NormalText(context).copyWith(
                                    fontWeight: FontWeight.w400,
                                    color: Colors.grey,
                                    fontSize: 12,
                                  ),
                                ),

                                title: SizedBox(
                                  width: 20,
                                  child: Text(
                                    'Reciter Name',
                                    style: NormalText(context).copyWith(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),

                                subtitle: Text(
                                  'اردو نام',
                                  style: NormalText(
                                    context,
                                  ).copyWith(fontSize: 16),
                                ),
                                trailing: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      CupertinoIcons.cloud_download,
                                      size: 24,
                                      color: Theme.of(context).primaryColor,
                                    ),
                                    const SizedBox(width: 12),
                                    Icon(
                                      CupertinoIcons.ellipsis,
                                      size: 24,
                                      color: Theme.of(context).primaryColor,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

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
