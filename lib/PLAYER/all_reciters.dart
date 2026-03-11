import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pro/PLAYER/player.dart';
import 'package:pro/PLAYER/reciter.dart';
import 'package:pro/bottom_navigation.dart';
import 'package:pro/utils/qaris.dart';
import 'package:pro/utils/text.dart';

class AllReciters extends ConsumerStatefulWidget {
  const AllReciters({super.key});

  @override
  ConsumerState<AllReciters> createState() => _AllRecitersState();
}

class _AllRecitersState extends ConsumerState<AllReciters> {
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
        title: Text(
          'All Reciters',
          style: NormalText(
            context,
          ).copyWith(fontSize: 20, fontWeight: FontWeight.w500),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            Container(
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
                    'Reciter Name',
                    style: NormalText(context).copyWith(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: Theme.of(context).dividerColor,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),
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
          ],
        ),
      ),
    );
  }
}
