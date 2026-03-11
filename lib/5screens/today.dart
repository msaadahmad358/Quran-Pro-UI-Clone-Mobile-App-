import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pro/scroll_screen.dart';
import 'package:pro/utils/text.dart';

class Today extends ConsumerStatefulWidget {
  const Today({super.key});

  @override
  ConsumerState<Today> createState() => _TodayState();
}

class _TodayState extends ConsumerState<Today> {
  List<String> dates = [
    '18 November',
    '18 November',
    '18 November',
    '18 November',
    '18 November',
  ];
  List<String> year = ['2025', '2025', '2025', '2025', '2025'];
  List<String> images = [
    'assets/images/thumb1.jpg',
    'assets/images/thumb2.jpg',
    'assets/images/thumb3.jpg',
    'assets/images/thumb4.jpg',
    'assets/images/thumb5.jpg',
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
              CupertinoIcons.restart,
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
              padding: const EdgeInsets.only(left: 12),
              child: Text(
                'Today',
                style: NormalText(
                  context,
                ).copyWith(fontSize: 36, fontWeight: FontWeight.bold),
              ),
            ),
            ListView.builder(
              itemCount: 5,
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 16),
                      Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: dates[index],
                              style: NormalText(context).copyWith(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            TextSpan(
                              text: ' ${year[index]}',
                              style: NormalText(context).copyWith(fontSize: 18),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 10),
                      Container(
                        height: 230,
                        width: double.infinity,
                        alignment: Alignment.center,
                        foregroundDecoration: BoxDecoration(),
                        decoration: BoxDecoration(
                          border: Border.all(width: 0.5, color: Colors.black),
                          borderRadius: BorderRadius.circular(16),
                          image: DecorationImage(
                            image: AssetImage(images[index]),
                            fit: BoxFit.cover,
                          ),
                        ),

                        child: CircleAvatar(
                          radius: 34,
                          backgroundColor: Colors.white,
                          child: Padding(
                            padding: const EdgeInsets.only(left: 4),
                            child: Icon(
                              CupertinoIcons.play_arrow_solid,
                              size: 36,
                              color: Theme.of(context).primaryColor,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
