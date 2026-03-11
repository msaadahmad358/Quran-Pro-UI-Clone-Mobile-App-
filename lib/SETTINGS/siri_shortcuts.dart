import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pro/utils/text.dart';

class SiriShortcuts extends ConsumerStatefulWidget {
  const SiriShortcuts({super.key});

  @override
  ConsumerState<SiriShortcuts> createState() => _SiriShortcutsState();
}

class _SiriShortcutsState extends ConsumerState<SiriShortcuts> {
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
          'Siri Shortcuts',
          style: NormalText(
            context,
          ).copyWith(fontSize: 20, fontWeight: FontWeight.w500),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 20),
              child: Text(
                'Available Shortcuts',
                style: NormalText(context).copyWith(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Theme.of(context).dividerColor,
                ),
              ),
            ),
            const SizedBox(height: 4),
            Expanded(
              child: GestureDetector(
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
                  padding: EdgeInsets.symmetric(vertical: 16, horizontal: 4),
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    borderRadius: BorderRadius.circular(26),
                  ),
                  width: double.infinity,
                  child: ListView.separated(
                    separatorBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.only(left: 16, right: 20),
                        child: Divider(thickness: 0.8, height: 34),
                      );
                    },
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: 16,
                    itemBuilder: (context, index) {
                      // List<IconData> icon = [];
                      // List<Color> color = [];
                      // List<String> title = ['Download Data', 'Delete Now'];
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
                              'Qari Names',
                              style: NormalText(context).copyWith(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            trailing: Icon(
                              CupertinoIcons.lock_fill,
                              size: 20,
                              color: Theme.of(context).primaryColor,
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
