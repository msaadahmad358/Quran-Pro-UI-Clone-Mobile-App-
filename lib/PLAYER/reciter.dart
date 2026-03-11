import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:pro/bottom_navigation.dart';
import 'package:pro/provider/quran_provider.dart';
import 'package:pro/scroll_screen.dart';
import 'package:pro/PLAYER/surah_page.dart';
import 'package:pro/utils/surah.dart';
import 'package:pro/utils/text.dart';
import 'package:readmore/readmore.dart';

class Reciter extends ConsumerStatefulWidget {
  final String image;
  final String name;
  final VoidCallback onBack;
  const Reciter({
    super.key,
    required this.image,
    required this.name,
    required this.onBack,
  });

  @override
  ConsumerState<Reciter> createState() => _ReciterState();
}

class _ReciterState extends ConsumerState<Reciter> {
  @override
  Widget build(BuildContext context) {
    final quran = ref.watch(quranProvider);
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 50,
        leadingWidth: 70,
        leading: GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => BottomNavigation()),
            );
          },
          child: CircleAvatar(
            backgroundColor: Theme.of(context).cardColor,
            child: Padding(
              padding: const EdgeInsets.only(left: 8.0),
              child: Icon(
                Icons.arrow_back_ios,
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
          ),
        ),
        title: Text(
          widget.name,
          style: NormalText(
            context,
          ).copyWith(fontSize: 20, fontWeight: FontWeight.w500),
        ),
      ),
      body: quran.when(
        error: (err, _) => Center(child: Text('error')),
        loading: () => Center(
          child: CircularProgressIndicator(
            color: Theme.of(context).primaryColor,
          ),
        ),
        data: (surahs) {
          return ScrollScreen(
            child: Column(
              children: [
                const SizedBox(height: 30),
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
                              backgroundImage: AssetImage(widget.image),
                            ),
                            const SizedBox(width: 14),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,

                              children: [
                                Text(
                                  widget.name,
                                  style: NormalText(context).copyWith(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                Text(
                                  'Recorded 114 surah',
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

                                    Icon(
                                      CupertinoIcons.film,
                                      size: 22,
                                      color: Colors.grey,
                                    ),
                                    const SizedBox(width: 4),

                                    Text(
                                      'Audio Sync',
                                      style: NormalText(context)
                                          .copyWith(color: Colors.grey)
                                          .copyWith(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w500,
                                          ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        ReadMoreText(
                          'Sheikh Yasser Bin Rashid Al Dosari is one of the Quran reciters in Saudi Arabia and one of Imams of Al- Masjid Al-haram (the Holy mosque of Mecca) since 1436/2005, this is a great position culminating his efforts at learning and reading Quran, his voice is beautiful and influential and his recitation is impeccable. Sheikh Yasser Al Dosari was born in Kherg governorate in Saudi Arabia and started to learn Quran at his Adolescence when his father promised to buy a computer for him as a prize for memorizing Juz\' Amma . His father encouraged him to complete memorizing Quran, so he made him join Quran memorization centers till he was 15, then he began his journey as imam in a small mosque then he was officially appointed as imam at one of Riyadh mosques when he was 18. He moved between other mosques until he became the Imam of Al-masjid Al-Haram (the holy mosque of Mecca) and it\'s the greatest position for any Quran reciter. Sheikh Yasser Al Dosari is also specialized at Fiqh and Islamic sharia provisions; he studied Fiqh in the Faculty of Sharia in Imam Mohamed Bin Saud University and then obtained a master\'s degree and PHD in comparative Fiqh. Sheikh Yasser has many Fiqh researches and studies related to judicial and economic affairs. Sheikh Yasser has a TV channel (Ayyat TV channel); he founded it in cooperation with Sheikh Nasser Al El-Qatami. He also appears at number of TV channels and radio stations and used to publish his articles in local and international newspapers and magazines',
                          style: NormalText(
                            context,
                          ).copyWith(color: Colors.grey, fontSize: 16),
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
                      itemCount: 114,
                      itemBuilder: (context, index) {
                        final surah = surahs[index];
                        return Column(
                          children: [
                            GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => SurahPage(
                                      surahIndex: index,
                                      name: widget.name,
                                    ),
                                  ),
                                );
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
                                    'Surah ${surah.surah_name_en} (${surahNameEng[index]})',
                                    style: NormalText(context).copyWith(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),

                                subtitle: Text(
                                  surah.surah_name_ur,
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
            ),
          );
        },
      ),
    );
  }
}
