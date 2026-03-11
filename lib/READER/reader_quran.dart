import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pro/READER/list_data.dart';
import 'package:pro/QURAN/translations.dart';
import 'package:pro/utils/text.dart';

class ReaderQuran extends ConsumerStatefulWidget {
  final int startPage;
  final String? surahNameEng;
  final String? surahNameAr;

  const ReaderQuran({
    super.key,
    required this.startPage,
    this.surahNameEng,
    this.surahNameAr,
  });

  @override
  ConsumerState<ReaderQuran> createState() => _ReaderQuranState();
}

class _ReaderQuranState extends ConsumerState<ReaderQuran> {
  int currentPage = 1;
  int currentJuz = 1;
  int currentHizb = 1;
  String currentSurahEng = '';
  String currentSurahAr = '';

  late final PageController _controller;

  @override
  void initState() {
    super.initState();
    currentPage = widget.startPage;
    currentJuz = calculateJuz(currentPage);
    currentHizb = calculateHizb(currentPage);
    _updateSurahName(currentPage);

    _controller = PageController(initialPage: widget.startPage - 1);

    _controller.addListener(() {
      int page = _controller.page!.round() + 1;
      if (page != currentPage) {
        setState(() {
          currentPage = page;
          currentJuz = calculateJuz(page);
          currentHizb = calculateHizb(page);
          _updateSurahName(page);
        });
      }
    });
  }

  int calculateJuz(int page) {
    for (int i = juzPageList.length - 1; i >= 0; i--) {
      if (page >= juzPageList[i]) return i + 1;
    }
    return 1;
  }

  int calculateHizb(int page) {
    // Each Hizb is approximately 10 pages in standard Madani Mushaf
    return ((page - 1) / 10).ceil() + 1;
  }

  void _updateSurahName(int page) {
    // Find which surah the current page belongs to
    int surahIndex = 0;
    for (int i = surahPageList.length - 1; i >= 0; i--) {
      if (page >= surahPageList[i]) {
        surahIndex = i;
        break;
      }
    }

    setState(() {
      // Use the correct variable names from list_data.dart
      currentSurahEng = namesEng[surahIndex];
      currentSurahAr = namesAr[surahIndex];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 60,
        leadingWidth: 100,
        leading: Padding(
          padding: const EdgeInsets.only(left: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: CircleAvatar(
                    backgroundColor: Theme.of(context).cardColor,
                    child: Icon(
                      Icons.keyboard_arrow_down,
                      size: 32,
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: CircleAvatar(
                    backgroundColor: Theme.of(context).cardColor,
                    child: Icon(
                      CupertinoIcons.bookmark,
                      size: 26,
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Show dynamic surah name based on current page
            Text(
              currentSurahEng.isNotEmpty
                  ? currentSurahEng
                  : (widget.surahNameEng ?? 'Quran'),
              style: NormalText(
                context,
              ).copyWith(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 2),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Page $currentPage',
                  style: NormalText(context).copyWith(
                    fontSize: 14,
                    color: Theme.of(context).dividerColor,
                  ),
                ),
                SizedBox(width: 8),
                Container(
                  width: 4,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Theme.of(context).dividerColor,
                    shape: BoxShape.circle,
                  ),
                ),
                SizedBox(width: 8),
                Text(
                  'Juz $currentJuz',
                  style: NormalText(context).copyWith(
                    fontSize: 14,
                    color: Theme.of(context).dividerColor,
                  ),
                ),
              ],
            ),
          ],
        ),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Container(
              height: 50,
              padding: EdgeInsets.only(left: 8, right: 12),
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => showModalBottomSheet(
                      isScrollControlled: true,
                      context: context,
                      builder: (context) => Translations(indexSelected: 0),
                    ),
                    child: CircleAvatar(
                      radius: 16,
                      child: Icon(Icons.language, size: 12),
                    ),
                  ),
                  const SizedBox(width: 14),
                  GestureDetector(
                    onTap: () => showModalBottomSheet(
                      isScrollControlled: true,
                      context: context,
                      builder: (context) => Translations(indexSelected: 1),
                    ),
                    child: Icon(
                      Icons.more_horiz,
                      size: 28,
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 10),
        ],
      ),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: PageView.builder(
          controller: _controller,
          itemCount: 604,
          itemBuilder: (context, index) {
            final page = (index + 1).toString().padLeft(3, '0');
            final url =
                'https://softfingersofficial.site/pro/quran_pages/page$page.png';
            return Image.network(
              url,
              fit: BoxFit.contain,
              color: Theme.of(context).colorScheme.onSurface,
            );
          },
        ),
      ),
    );
  }
}
