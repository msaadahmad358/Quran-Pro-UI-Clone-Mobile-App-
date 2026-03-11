import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pro/utils/text.dart';

class DownloadManager extends ConsumerStatefulWidget {
  const DownloadManager({super.key});

  @override
  ConsumerState<DownloadManager> createState() => _DownloadManagerState();
}

class _DownloadManagerState extends ConsumerState<DownloadManager> {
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
              child: Icon(Icons.arrow_back_ios),
            ),
          ),
        ),
        title: Text(
          'Download Manager',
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
                    'Download Manager',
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
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(26),
                    ),
                    width: double.infinity,
                    height: 130,
                    child: Column(
                      children: [
                        SizedBox(
                          height: 90,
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
                                'Download Data',
                                'Delete Now',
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
              'Once confirmed, we will clean all the downloaded data such as downloaded surahs and audio cache.',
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
                    'Delete by Reciters',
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
                    padding: EdgeInsets.symmetric(vertical: 40),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(26),
                    ),
                    width: double.infinity,
                    child: Center(
                      child: Text(
                        'No downloads',
                        style: NormalText(
                          context,
                        ).copyWith(fontSize: 20, fontWeight: FontWeight.w500),
                      ),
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
              'Here you can remove downloaded surahs by reciter to leave only the ones you listen to regularly.',
              style: NormalText(
                context,
              ).copyWith(fontSize: 14, color: Theme.of(context).dividerColor),
            ),
          ),
        ],
      ),
    );
  }
}
