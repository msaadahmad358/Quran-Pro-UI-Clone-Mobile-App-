import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pro/READER/list_data.dart';
import 'package:pro/READER/reader_quran.dart';

import 'package:pro/scroll_screen.dart';

import 'package:pro/utils/text.dart';

class ReaderJuzList extends ConsumerStatefulWidget {
  const ReaderJuzList({super.key});

  @override
  ConsumerState<ReaderJuzList> createState() => _ReaderJuzListState();
}

class _ReaderJuzListState extends ConsumerState<ReaderJuzList> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 40,
        leading: GestureDetector(
          onTap: () {
            Navigator.pop(context);
          },
          child: CircleAvatar(
            backgroundColor: Theme.of(context).cardColor,
            child: Icon(
              Icons.close,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
        ),
      ),
      body: ScrollScreen(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  Container(
                    padding: EdgeInsets.only(top: 12, bottom: 20),
                    decoration: BoxDecoration(
                      color: Theme.of(context).cardColor,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    width: double.infinity,
                    height: MediaQuery.of(context).size.height * 0.9,
                    child: ListView.separated(
                      separatorBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.only(left: 28),
                          child: Divider(thickness: 0.4, height: 26),
                        );
                      },
                      itemCount: juzNames.length,
                      itemBuilder: (context, index) {
                        return Column(
                          children: [
                            GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => ReaderQuran(
                                      startPage: juzPageList[index],
                                    ),
                                  ),
                                );
                              },
                              child: ListTile(
                                contentPadding: EdgeInsets.symmetric(
                                  horizontal: 14,
                                ),
                                minTileHeight: 0,
                                minVerticalPadding: 0,
                                leading: Text(
                                  '${index + 1}',
                                  style: NormalText(context).copyWith(
                                    color: Theme.of(context).dividerColor,
                                  ),
                                ),
                                minLeadingWidth: 2,
                                horizontalTitleGap: 12,
                                title: Row(
                                  children: [
                                    Text(
                                      juzNames[index],
                                      style: NormalText(context).copyWith(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(width: 2),
                                    Text(
                                      juzNamesAr[index],
                                      style: NormalText(
                                        context,
                                      ).copyWith(fontWeight: FontWeight.bold),
                                    ),
                                  ],
                                ),
                                subtitle: Text(
                                  '${juzAyahRange[index]}, ${juzSurahRange[index]}',
                                  style: NormalText(context).copyWith(
                                    color: Theme.of(context).dividerColor,
                                  ),
                                ),
                                trailing: Text(
                                  '${juzPageList[index]}',
                                  style: NormalText(context).copyWith(
                                    color: Theme.of(context).dividerColor,
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
