import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pro/utils/text.dart';

class AudioQuality extends ConsumerStatefulWidget {
  const AudioQuality({super.key});

  @override
  ConsumerState<AudioQuality> createState() => _AudioQualityState();
}

class _AudioQualityState extends ConsumerState<AudioQuality> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leadingWidth: 60,
        toolbarHeight: 40,
        leading: GestureDetector(
          onTap: () {
            Navigator.pop(context);
          },
          child: CircleAvatar(
            backgroundColor: Theme.of(context).cardColor,
            child: Padding(
              padding: const EdgeInsets.only(left: 6),
              child: Icon(
                Icons.arrow_back_ios,
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
          ),
        ),
        title: Text(
          'Audio Quality',
          style: NormalText(
            context,
          ).copyWith(fontSize: 20, fontWeight: FontWeight.w500),
        ),
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 20),
                  child: Text(
                    'Streaming',
                    style: NormalText(context).copyWith(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: Theme.of(context).dividerColor,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                GestureDetector(
                  // onTap: () {
                  //   Navigator.push(
                  //     context,
                  //     MaterialPageRoute(
                  //       builder: (context) => PdfScreen(
                  //         pdfUrl:
                  //             'https//softfingersofficial/pro/pdf/equran1.pdf',
                  //       ),
                  //     ),
                  //   );
                  // },
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: 20, horizontal: 4),
                    decoration: BoxDecoration(
                      color: Theme.of(context).cardColor,
                      borderRadius: BorderRadius.circular(26),
                    ),
                    width: double.infinity,
                    height: 135,
                    child: Column(
                      children: [
                        SizedBox(
                          height: 95,
                          child: ListView.separated(
                            separatorBuilder: (context, index) {
                              return Padding(
                                padding: const EdgeInsets.only(
                                  left: 16,
                                  right: 20,
                                ),
                                child: Divider(thickness: 0.8, height: 34),
                              );
                            },
                            physics: NeverScrollableScrollPhysics(),
                            itemCount: 2,
                            itemBuilder: (context, index) {
                              // List<IconData> icon = [];
                              // List<Color> color = [];
                              List<String> title = [
                                'Automatic (Recommended)',
                                'High',
                              ];

                              return Column(
                                children: [
                                  ListTile(
                                    contentPadding: EdgeInsets.symmetric(
                                      horizontal: 14,
                                    ),
                                    minTileHeight: 0,
                                    minVerticalPadding: 0,

                                    minLeadingWidth: 2,
                                    horizontalTitleGap: 12,

                                    title: Text(
                                      title[index],
                                      style: NormalText(context).copyWith(
                                        fontSize: 20,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    trailing: Icon(CupertinoIcons.forward),
                                  ),
                                ],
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
          const SizedBox(height: 4),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Text(
              'Automatic is equivalent to 6-4kbit/s and high is 197kbit5. If your Intcrnct •snit very fast, please keco automatic settings selected to get the best experience.',
              style: NormalText(
                context,
              ).copyWith(fontSize: 14, color: Theme.of(context).dividerColor),
            ),
          ),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 20),
                  child: Text(
                    'Downloading',
                    style: NormalText(context).copyWith(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: Theme.of(context).dividerColor,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                GestureDetector(
                  // onTap: () {
                  //   Navigator.push(
                  //     context,
                  //     MaterialPageRoute(
                  //       builder: (context) => PdfScreen(
                  //         pdfUrl:
                  //             'https//softfingersofficial/pro/pdf/equran1.pdf',
                  //       ),
                  //     ),
                  //   );
                  // },
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: 20, horizontal: 4),
                    decoration: BoxDecoration(
                      color: Theme.of(context).cardColor,
                      borderRadius: BorderRadius.circular(26),
                    ),
                    width: double.infinity,
                    height: 135,
                    child: Column(
                      children: [
                        SizedBox(
                          height: 95,
                          child: ListView.separated(
                            separatorBuilder: (context, index) {
                              return Padding(
                                padding: const EdgeInsets.only(
                                  left: 16,
                                  right: 20,
                                ),
                                child: Divider(thickness: 0.8, height: 34),
                              );
                            },
                            physics: NeverScrollableScrollPhysics(),
                            itemCount: 2,
                            itemBuilder: (context, index) {
                              // List<IconData> icon = [];
                              // List<Color> color = [];
                              List<String> title = [
                                'Normal (Recommended)',
                                'High',
                              ];

                              return Column(
                                children: [
                                  ListTile(
                                    contentPadding: EdgeInsets.symmetric(
                                      horizontal: 14,
                                    ),
                                    minTileHeight: 0,
                                    minVerticalPadding: 0,

                                    minLeadingWidth: 2,
                                    horizontalTitleGap: 12,

                                    title: Text(
                                      title[index],
                                      style: NormalText(context).copyWith(
                                        fontSize: 20,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    trailing: Icon(CupertinoIcons.forward),
                                  ),
                                ],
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
        ],
      ),
    );
  }
}
