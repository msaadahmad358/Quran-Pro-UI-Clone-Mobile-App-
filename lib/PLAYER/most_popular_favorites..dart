import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pro/PLAYER/player.dart';
import 'package:pro/PLAYER/reciter.dart';
import 'package:pro/bottom_navigation.dart';
import 'package:pro/utils/qaris.dart';
import 'package:pro/utils/text.dart';

class MostPopularFavorites extends ConsumerStatefulWidget {
  const MostPopularFavorites({super.key});

  @override
  ConsumerState<MostPopularFavorites> createState() =>
      _MostPopularFavoritesState();
}

class _MostPopularFavoritesState extends ConsumerState<MostPopularFavorites> {
  int indexSelected = 0;
  int? lastSelectedTranslation; // track last selected from downloaded
  bool showAsTextTranslation = false; // existing

  double sliderValue = 2;
  bool popular = true;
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
                            popular = true;
                          });
                        },
                        child: Container(
                          width: 120,
                          height: 40,
                          decoration: BoxDecoration(
                            color: popular
                                ? Theme.of(context).disabledColor
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(30),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            'Most Popular',
                            style: NormalText(context).copyWith(
                              color: popular ? Colors.black : Colors.grey,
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
                            popular = false;
                          });
                        },
                        child: Container(
                          width: 90,
                          height: 40,
                          decoration: BoxDecoration(
                            color: !popular
                                ? Theme.of(context).disabledColor
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(30),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            'Favorites',
                            style: NormalText(context).copyWith(
                              color: !popular ? Colors.black : Colors.grey,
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
        actions: [const SizedBox(width: 50)],
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (popular) ...[
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: GridView.builder(
                    scrollDirection: Axis.vertical,
                    itemCount: qariImages.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      crossAxisSpacing: 4,
                      mainAxisSpacing: 4,
                      mainAxisExtent: 190,
                    ),
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => Reciter(
                                onBack: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => Player(),
                                    ),
                                  );
                                },
                                image: qariImages[index],
                                name: qariNames[index],
                              ),
                            ),
                          );
                        },
                        child: Container(
                          child: Column(
                            children: [
                              CircleAvatar(
                                radius: 62,
                                backgroundImage: AssetImage(qariImages[index]),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                qariNames[index],
                                textAlign: TextAlign.center,
                                style: NormalText(context).copyWith(
                                  fontSize: 16,
                                  height: 1.1,
                                  fontWeight: FontWeight.w500,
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
            ] else ...[
              Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Favorite List Empty',
                      style: NormalText(context).copyWith(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).dividerColor,
                      ),
                    ),
                    Text(
                      'Need to login to manage favorites',
                      style: NormalText(context).copyWith(
                        fontSize: 18,
                        color: Theme.of(context).dividerColor,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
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
