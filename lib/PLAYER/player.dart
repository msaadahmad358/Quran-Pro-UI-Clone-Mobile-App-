import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pro/PLAYER/all_reciters.dart';
import 'package:pro/PLAYER/dua_and_ruqia.dart';
import 'package:pro/PLAYER/most_popular_favorites..dart';
import 'package:pro/PLAYER/notifications.dart';
import 'package:pro/PLAYER/reciter.dart';
import 'package:pro/pending.dart';
import 'package:pro/scroll_screen.dart';
import 'package:pro/SETTINGS/settings.dart';
import 'package:pro/utils/qaris.dart';
import 'package:pro/utils/text.dart';

class Player extends ConsumerStatefulWidget {
  const Player({super.key});

  @override
  ConsumerState<Player> createState() => _PlayerState();
}

class _PlayerState extends ConsumerState<Player> {
  bool showReciter = false;
  String? selectedQariName;
  String? selectedQariImage;

  List<String> images = [
    'assets/images/qari1.jpg',
    'assets/images/qari2.jpg',
    'assets/images/qari3.webp',
    'assets/images/qari1.jpg',
  ];
  List<String> names = [
    'Ghassan Al Shorbagy',
    'Abdelaziz Sheim',
    'Mishary Rashid Alafsy',
    'Ghassan Al Shorbagy',
  ];
  @override
  Widget build(BuildContext context) {
    if (showReciter) {
      return Reciter(
        image: selectedQariImage!,
        name: selectedQariName!,
        onBack: () {
          setState(() {
            showReciter = false;
          });
        },
      );
    }

    return Scaffold(
      // player appbar
      appBar: AppBar(
        toolbarHeight: 40,
        leadingWidth: 90,
        leading: Container(
          margin: EdgeInsets.symmetric(horizontal: 10),
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            borderRadius: BorderRadius.circular(50),
          ),
          child: Center(
            child: Text(
              'Share',
              style: NormalText(
                context,
              ).copyWith(fontSize: 18, fontWeight: FontWeight.w500),
            ),
          ),
        ),
        actions: [
          Container(
            margin: EdgeInsets.symmetric(horizontal: 10),
            padding: EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
              borderRadius: BorderRadius.circular(50),
            ),
            child: Center(
              child: Text(
                'Upgrade',
                style: NormalText(
                  context,
                ).copyWith(fontSize: 18, fontWeight: FontWeight.w500),
              ),
            ),
          ),
          GestureDetector(
            onTap: () {
              showDialog(
                context: context,
                builder: (context) => Stack(
                  children: [
                    Positioned(
                      right: 25,
                      top: 5,
                      child: Container(
                        padding: EdgeInsets.symmetric(vertical: 6),
                        width: 190,
                        height: 80,
                        decoration: BoxDecoration(
                          color: Theme.of(context).cardColor,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              child: GestureDetector(
                                onTap: () {
                                  Navigator.pop(context);
                                  showModalBottomSheet(
                                    context: context,
                                    isScrollControlled: true,
                                    backgroundColor: Colors.transparent,
                                    builder: (context) {
                                      return FractionallySizedBox(
                                        heightFactor: 0.9,
                                        child: Notifications(),
                                      );
                                    },
                                  );
                                },
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'Notifications',
                                      style: NormalText(context).copyWith(
                                        color: Theme.of(
                                          context,
                                        ).colorScheme.onSurface,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    SizedBox(width: 40),

                                    Icon(
                                      CupertinoIcons.bell,
                                      size: 16,
                                      color: Theme.of(
                                        context,
                                      ).colorScheme.onSurface,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 0),
                              child: Divider(
                                thickness: 0.2,
                                height: 10,
                                color: Theme.of(context).colorScheme.onSurface,
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                              ),
                              child: GestureDetector(
                                onTap: () {
                                  Navigator.pop(context);
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => Settings(),
                                    ),
                                  );
                                },
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'Settings',
                                      style: NormalText(context).copyWith(
                                        color: Theme.of(
                                          context,
                                        ).colorScheme.onSurface,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    SizedBox(width: 40),

                                    Icon(
                                      CupertinoIcons.settings,
                                      size: 16,
                                      color: Theme.of(
                                        context,
                                      ).colorScheme.onSurface,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
            child: CircleAvatar(
              backgroundColor: Theme.of(context).cardColor,
              child: Icon(
                Icons.more_horiz,
                color: Theme.of(context).colorScheme.onSurface,
              ),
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
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              child: Text(
                'Player',
                style: NormalText(
                  context,
                ).copyWith(fontSize: 34, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              height: 150,
              child: ListView.separated(
                separatorBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    child: Divider(
                      thickness: 0.5,
                      height: 24,
                      color: Theme.of(context).dividerColor,
                    ),
                  );
                },
                physics: NeverScrollableScrollPhysics(),
                itemCount: 3,
                itemBuilder: (context, index) {
                  List<Widget> pages = [
                    Pending(),
                    DuaAndRuqia(),
                    MostPopularFavorites(),
                  ];
                  List<String> f3 = [
                    'Playlists',
                    'Duaa & Ruqia',
                    'Most Popular & Favorites',
                  ];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Column(
                      children: [
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => pages[index],
                              ),
                            );
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                f3[index],
                                style: PrimaryText(context).copyWith(
                                  color: Theme.of(context).primaryColor,
                                  fontSize: 20,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Icon(
                                CupertinoIcons.forward,
                                size: 20,
                                color: Theme.of(context).dividerColor,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 14),
            Padding(
              padding: const EdgeInsets.only(left: 12),
              child: Text(
                'Featured',
                style: NormalText(
                  context,
                ).copyWith(fontSize: 26, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 10),

            SizedBox(
              height: 330,
              child: Padding(
                padding: const EdgeInsets.only(left: 12),
                child: ListView.builder(
                  itemCount: 2,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    List<String> blur = [
                      'assets/images/blur1.jpg',
                      'assets/images/blur2.avif',
                    ];

                    return Padding(
                      padding: const EdgeInsets.only(right: 6),
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            showReciter = true;
                            selectedQariImage = images[index];
                            selectedQariName = names[index];
                          });
                        },
                        child: Container(
                          margin: EdgeInsets.only(right: 8),
                          padding: EdgeInsets.symmetric(horizontal: 18),
                          width: 290,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(24),
                            image: DecorationImage(
                              image: AssetImage(blur[index]),
                              fit: BoxFit.cover,
                            ),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              CircleAvatar(
                                radius: 85,
                                backgroundImage: AssetImage(images[index]),
                              ),
                              const SizedBox(height: 10),
                              Container(
                                margin: EdgeInsets.only(bottom: 16),
                                padding: EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 14,
                                ),
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: Theme.of(context).cardColor,
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Editor\'s Pick',
                                      style: NormalText(context).copyWith(
                                        color: Theme.of(context).dividerColor,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        SizedBox(
                                          width: 170,
                                          child: Text(
                                            names[index],
                                            style: NormalText(context).copyWith(
                                              fontSize: 24,
                                              fontWeight: FontWeight.bold,
                                              height: 1.2,
                                            ),
                                          ),
                                        ),
                                        CircleAvatar(
                                          radius: 24,
                                          backgroundColor: Theme.of(
                                            context,
                                          ).splashColor,
                                          child: Icon(
                                            CupertinoIcons.play_fill,
                                            color: Theme.of(
                                              context,
                                            ).colorScheme.onSurface,
                                            size: 24,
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
                      ),
                    );
                  },
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(10),
              child: Text(
                'Expertly curated playlists of the world\'s best voice of the moment',
                style: NormalText(
                  context,
                ).copyWith(color: Theme.of(context).dividerColor, fontSize: 16),
              ),
            ),

            SizedBox(height: 20),
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => AllReciters()),
                );
              },
              child: Container(
                color: Theme.of(context).brightness == Brightness.light
                    ? CupertinoColors.systemGrey5
                    : CupertinoColors.darkBackgroundGray,
                width: double.infinity,
                padding: EdgeInsets.only(left: 12, top: 12, bottom: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        GestureDetector(
                          onTap: () {
                            showModalBottomSheet(
                              context: context,
                              isScrollControlled: true,
                              builder: (context) {
                                return AllReciters();
                              },
                            );
                          },
                          child: Text(
                            'All Reciters',
                            style: NormalText(context).copyWith(
                              // color: theme.textColor,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(right: 10),
                          child: Text(
                            'See All',
                            style: PrimaryText(context).copyWith(
                              color: Theme.of(context).primaryColor,
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      height: 370,
                      child: GridView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: qariImages.length,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          childAspectRatio: 1.6,
                          crossAxisCount: 2,
                          crossAxisSpacing: 8,
                          mainAxisSpacing: 14,
                        ),
                        itemBuilder: (context, index) {
                          return GestureDetector(
                            onTap: () {
                              setState(() {
                                showReciter = true;
                                selectedQariImage = qariImages[index];
                                selectedQariName = qariNames[index];
                              });
                            },
                            child: Container(
                              // color: Colors.amber,
                              child: Column(
                                children: [
                                  CircleAvatar(
                                    radius: 60,
                                    backgroundImage: AssetImage(
                                      qariImages[index],
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    qariNames[index],
                                    textAlign: TextAlign.center,
                                    style: NormalText(context).copyWith(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                      height: 1.1,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
