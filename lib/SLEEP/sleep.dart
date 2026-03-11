import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pro/SLEEP/sleep_audio.dart';
import 'package:pro/scroll_screen.dart';
import 'package:pro/utils/text.dart';

class Sleep extends ConsumerStatefulWidget {
  const Sleep({super.key});

  @override
  ConsumerState<Sleep> createState() => _SleepState();
}

class _SleepState extends ConsumerState<Sleep> {
  List<String> images = [
    'assets/images/frame1.jpg',
    'assets/images/frame2.jpg',
    'assets/images/frame3.jpg',
    'assets/images/frame4.jpg',
    'assets/images/frame5.webp',
  ];
  List<String> dates = [
    '18 MARCH',
    '04 JULY',
    '28 DECEMBER',
    '15 APRIL',
    '13 JUNE',
  ];
  List<String> title = [
    'The Peaceful Journey',
    'Moonlight over Dubai',
    'Kingdom of Light',
    'The Blue Diamond',
    'Magical City of Cairo',
  ];
  List<String> author = [
    'Ziad Mohamed',
    'Ziad Zidan',
    'Naveed Abbasi',
    'Salaar Bin Talha',
    'Zaraar Hashim',
  ];
  List<String> time = ['09:41', '12:20', '21:54', '17:58', '18:37'];
  List<String> p = [
    'PROPHET NAME',
    'PROPHET NAME',
    'PROPHET NAME',
    'PROPHET NAME',
    'PROPHET NAME',
  ];
  List<Color> colors = [
    const Color.fromARGB(255, 135, 108, 99),
    const Color.fromARGB(255, 85, 76, 100),
    const Color.fromARGB(255, 135, 108, 99),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 40,
        centerTitle: true,
        actions: [
          CircleAvatar(
            backgroundColor: Theme.of(context).cardColor,
            child: Icon(
              CupertinoIcons.share_solid,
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
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Text(
                'Sleep Stories',
                style: NormalText(
                  context,
                ).copyWith(fontSize: 34, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 4),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Text(
                'Featured',
                style: NormalText(
                  context,
                ).copyWith(fontSize: 26, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              height: 380,
              child: Padding(
                padding: const EdgeInsets.only(left: 12),
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: 3,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.only(right: 6),
                      child: GestureDetector(
                        onTap: () => showModalBottomSheet(
                          isScrollControlled: true,
                          context: context,
                          builder: (context) => SleepAudio(
                            imagePath: images[index],
                            titlePath: title[index],
                          ),
                        ),
                        child: Container(
                          margin: EdgeInsets.only(right: 8),
                          width: 290,
                          padding: EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: colors[index],
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.end,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(height: 8),
                                Center(
                                  child: SizedBox(
                                    height: 220,
                                    width: 220,
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(16),
                                      child: Image.asset(
                                        images[index],
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(height: 10),
                                Text(
                                  dates[index],
                                  style: NormalText(context).copyWith(
                                    fontSize: 12,
                                    color: Theme.of(context).canvasColor,
                                  ),
                                ),
                                SizedBox(height: 2),
                                Text(
                                  title[index],
                                  style: NormalText(context).copyWith(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w500,
                                    color: Theme.of(context).canvasColor,
                                  ),
                                ),
                                SizedBox(height: 1),
                                Text(
                                  author[index],
                                  style: NormalText(context).copyWith(
                                    color: Theme.of(context).disabledColor,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                SizedBox(height: 10),

                                Row(
                                  children: [
                                    Container(
                                      alignment: Alignment.center,
                                      padding: EdgeInsets.symmetric(
                                        vertical: 4,
                                        horizontal: 12,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Theme.of(context).cardColor,
                                        borderRadius: BorderRadius.circular(30),
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Icon(
                                            CupertinoIcons.lock_fill,
                                            color: colors[index],
                                            size: 16,
                                          ),
                                          const SizedBox(width: 2),
                                          Padding(
                                            padding: const EdgeInsets.only(
                                              top: 2,
                                            ),
                                            child: Container(
                                              height: 4,
                                              width: 24,
                                              decoration: BoxDecoration(
                                                color: colors[index]
                                                    .withOpacity(0.4),
                                                borderRadius:
                                                    BorderRadius.circular(30),
                                              ),
                                            ),
                                          ),
                                          const SizedBox(width: 4),

                                          Text(
                                            '${time[index]} ',
                                            style: NormalText(context).copyWith(
                                              fontWeight: FontWeight.w500,
                                              fontSize: 14,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
            // recently addded section
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              child: Text(
                'Recently Added',
                style: NormalText(
                  context,
                ).copyWith(fontSize: 26, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 4),
            SizedBox(
              height: 250,
              child: Padding(
                padding: const EdgeInsets.only(left: 12),
                child: ListView.builder(
                  itemCount: 3,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.only(right: 10),
                      child: SizedBox(
                        width: 190,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            GestureDetector(
                              onTap: () => showModalBottomSheet(
                                isScrollControlled: true,
                                context: context,
                                builder: (context) => SleepAudio(
                                  imagePath: images[index],
                                  titlePath: title[index],
                                ),
                              ),
                              child: Container(
                                height: 190,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(16),
                                  image: DecorationImage(
                                    image: AssetImage(images[index]),
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(12),
                                  child: Column(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.end,
                                        children: [
                                          CircleAvatar(
                                            backgroundColor: Theme.of(
                                              context,
                                            ).canvasColor,
                                            radius: 12,
                                            child: Icon(
                                              CupertinoIcons.lock_fill,
                                              color: Theme.of(
                                                context,
                                              ).primaryColor,
                                              size: 14,
                                            ),
                                          ),
                                        ],
                                      ),

                                      Row(
                                        children: [
                                          Container(
                                            alignment: Alignment.center,
                                            padding: EdgeInsets.symmetric(
                                              vertical: 4,
                                              horizontal: 10,
                                            ),
                                            decoration: BoxDecoration(
                                              color: Theme.of(
                                                context,
                                              ).canvasColor,
                                              borderRadius:
                                                  BorderRadius.circular(30),
                                            ),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.center,
                                              children: [
                                                Icon(
                                                  CupertinoIcons.play_fill,

                                                  size: 16,
                                                ),
                                                const SizedBox(width: 4),
                                                Text(
                                                  '${time[index]} ',
                                                  style: NormalText(context)
                                                      .copyWith(
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontSize: 14,
                                                      ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            Spacer(),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                SizedBox(
                                  width: 160,
                                  child: Text(
                                    title[index],
                                    style: NormalText(context).copyWith(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                CircleAvatar(
                                  radius: 10,
                                  backgroundColor: Theme.of(
                                    context,
                                  ).disabledColor,
                                  child: Icon(
                                    CupertinoIcons.ellipsis,
                                    size: 15,
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.onSurface,
                                  ),
                                ),
                              ],
                            ),
                            Text(
                              author[index],
                              style: NormalText(context).copyWith(
                                fontSize: 16,
                                color: Theme.of(context).dividerColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              child: Text(
                'Recently Added',
                style: NormalText(
                  context,
                ).copyWith(fontSize: 26, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 4),
            SizedBox(
              height: 250,
              child: Padding(
                padding: const EdgeInsets.only(left: 12),
                child: ListView.builder(
                  itemCount: 3,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.only(right: 10),
                      child: SizedBox(
                        width: 190,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            GestureDetector(
                              onTap: () => showModalBottomSheet(
                                isScrollControlled: true,
                                context: context,
                                builder: (context) => SleepAudio(
                                  imagePath: images[index],
                                  titlePath: title[index],
                                ),
                              ),
                              child: Container(
                                height: 190,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(16),
                                  image: DecorationImage(
                                    image: AssetImage(images[index]),
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(12),
                                  child: Column(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.end,
                                        children: [
                                          CircleAvatar(
                                            backgroundColor: Theme.of(
                                              context,
                                            ).canvasColor,
                                            radius: 12,
                                            child: Icon(
                                              CupertinoIcons.lock_fill,
                                              color: Theme.of(
                                                context,
                                              ).primaryColor,
                                              size: 14,
                                            ),
                                          ),
                                        ],
                                      ),

                                      Row(
                                        children: [
                                          Container(
                                            alignment: Alignment.center,
                                            padding: EdgeInsets.symmetric(
                                              vertical: 4,
                                              horizontal: 10,
                                            ),
                                            decoration: BoxDecoration(
                                              color: Theme.of(
                                                context,
                                              ).canvasColor,
                                              borderRadius:
                                                  BorderRadius.circular(30),
                                            ),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.center,
                                              children: [
                                                Icon(
                                                  CupertinoIcons.play_fill,

                                                  size: 16,
                                                ),
                                                const SizedBox(width: 4),
                                                Text(
                                                  '${time[index]} ',
                                                  style: NormalText(context)
                                                      .copyWith(
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontSize: 14,
                                                      ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            Spacer(),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                SizedBox(
                                  width: 160,
                                  child: Text(
                                    title[index],
                                    style: NormalText(context).copyWith(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                CircleAvatar(
                                  radius: 10,
                                  backgroundColor: Theme.of(
                                    context,
                                  ).disabledColor,
                                  child: Icon(
                                    CupertinoIcons.ellipsis,
                                    size: 15,
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.onSurface,
                                  ),
                                ),
                              ],
                            ),
                            Text(
                              author[index],
                              style: NormalText(context).copyWith(
                                fontSize: 16,
                                color: Theme.of(context).dividerColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
