import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pro/font_provider.dart';

import 'package:pro/utils/text.dart';

class FontScreen extends ConsumerStatefulWidget {
  final List<Widget>? pages;

  const FontScreen({super.key, this.pages});

  @override
  ConsumerState<FontScreen> createState() => _FontScreenState();
}

class _FontScreenState extends ConsumerState<FontScreen> {
  double sliderValue = 2;

  @override
  Widget build(BuildContext context) {
    final fontState = ref.watch(fontProvider);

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
          'Font',
          style: NormalText(
            context,
          ).copyWith(fontSize: 20, fontWeight: FontWeight.w500),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 30),
              // Padding(
              //   padding: const EdgeInsets.symmetric(horizontal: 12),
              //   child: Container(
              //     padding: EdgeInsets.symmetric(vertical: 8),
              //     decoration: BoxDecoration(
              //       color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
              //       borderRadius: BorderRadius.circular(8),
              //     ),
              //     child: ListView.separated(
              //       shrinkWrap: true,
              //       physics: NeverScrollableScrollPhysics(),
              //       itemCount: fontNames.length,
              //       itemBuilder: (context, index) {
              //         final font = fontNames[index];
              //         final isSelected = fontState.fontFamily == font;

              //         return ListTile(
              //           horizontalTitleGap: 12,
              //           minLeadingWidth: 0,
              //           contentPadding: EdgeInsets.symmetric(horizontal: 12),

              //           title: Text(font, style: Text12(context)),

              //           trailing: isSelected
              //               ? Icon(
              //                   Icons.check,
              //                   color: Theme.of(context).colorScheme.primary,
              //                 )
              //               : null,

              //           onTap: () {
              //             ref.read(fontProvider.notifier).changeFontFamily(font);
              //           },
              //         );
              //       },
              //       separatorBuilder: (context, index) {
              //         return Padding(
              //           padding: EdgeInsets.only(left: 41),
              //           child: Divider(
              //             thickness: 0.2,
              //             color: Colors.grey.shade600,
              //           ),
              //         );
              //       },
              //     ),
              //   ),
              // ),
              Padding(
                padding: const EdgeInsets.only(left: 20),
                child: Text(
                  'ARABIC TEXT FONT',
                  style: NormalText(context).copyWith(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Theme.of(context).dividerColor,
                  ),
                ),
              ),
              const SizedBox(height: 4),

              Container(
                height: 610,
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
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: fontNames.length,
                  itemBuilder: (context, index) {
                    final item = fontNames[index];
                    final isSelected = fontState.fontFamily == item;

                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => widget.pages![index],
                          ),
                        );
                      },
                      child: ListTile(
                        contentPadding: EdgeInsets.symmetric(horizontal: 16),
                        minTileHeight: 0,
                        minVerticalPadding: 0,

                        minLeadingWidth: 2,
                        horizontalTitleGap: 12,

                        title: Text(
                          fontNames[index],
                          style: NormalText(context).copyWith(fontSize: 18),
                        ),
                        trailing: isSelected
                            ? Icon(
                                CupertinoIcons.check_mark,
                                size: 20,
                                color: Theme.of(context).primaryColor,
                              )
                            : Icon(
                                CupertinoIcons.lock_fill,
                                size: 20,
                                color: Theme.of(context).primaryColor,
                              ),
                        onTap: () {
                          ref
                              .read(fontProvider.notifier)
                              .changeFontFamily(item);
                        },
                      ),
                    );
                  },
                ),
              ),
              // ListBox(
              //   itemsCount: fontNames.length,
              //   heading: 'ARABIC TEXT FONT',
              //   title: fontNames,
              //   selectedValue: fontState.fontFamily,
              //   onTap: (font) {
              //     ref.read(fontProvider.notifier).changeFontFamily(font);
              //   },
              //   trailing: CupertinoIcons.check_mark,
              //   isLeading: false,
              // ),
              const SizedBox(height: 24),
              Padding(
                padding: const EdgeInsets.only(left: 20),
                child: Text(
                  'FONT SIZE',
                  style: NormalText(context).copyWith(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Theme.of(context).dividerColor,
                  ),
                ),
              ),
              const SizedBox(height: 4),
              Container(
                padding: EdgeInsets.symmetric(vertical: 32, horizontal: 4),
                decoration: BoxDecoration(
                  color: Theme.of(context).cardColor,
                  borderRadius: BorderRadius.circular(26),
                ),
                width: double.infinity,
                child: SliderTheme(
                  data: SliderTheme.of(context).copyWith(
                    trackHeight: 1,
                    thumbShape: RoundSliderThumbShape(enabledThumbRadius: 8),
                    overlayShape: RoundSliderOverlayShape(overlayRadius: 12),
                  ),
                  child: Slider(
                    thumbColor: Theme.of(context).primaryColor,
                    inactiveColor: Theme.of(context).dividerColor,
                    activeColor: Theme.of(context).primaryColor,
                    value: sliderValue,
                    min: 0,
                    max: 4,
                    divisions: 4,
                    label: (sliderValue * 4).toString(),
                    onChanged: (value) {
                      setState(() {
                        sliderValue = value;
                      });
                      ref
                          .read(fontProvider.notifier)
                          .changeFontSize((value * 4) + 16); // optional mapping
                    },
                  ),
                ),
              ),

              SizedBox(height: 24),

              Padding(
                padding: const EdgeInsets.only(left: 20),
                child: Text(
                  'EXAMPLE',
                  style: NormalText(context).copyWith(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Theme.of(context).dividerColor,
                  ),
                ),
              ),
              const SizedBox(height: 4),
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Theme.of(context).cardColor,
                  borderRadius: BorderRadius.circular(26),
                ),
                width: double.infinity,
                child: Text(
                  'الَّذِیْنَ یَنْقُضُوْنَ عَهْدَ اللّٰهِ مِنْۢ بَعْدِ مِیْثَاقِهٖ۪-وَ یَقْطَعُوْنَ مَاۤ اَمَرَ اللّٰهُ بِهٖۤ اَنْ یُّوْصَلَ وَ یُفْسِدُوْنَ فِی الْاَرْضِؕ-اُولٰٓىٕكَ هُمُ الْخٰسِرُوْنَ',
                  style: TextStyle(
                    fontSize: fontState.fontSize,
                    fontFamily: fontState.fontFamily,
                    height: 2,
                  ),
                  textDirection: TextDirection.rtl,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<String> fontNames = [
    "Nabi",
    "Me Quran",
    "PDMS Saleem",
    "Al Qalam",
    "Scheherazade",
    "SF font",
    "Noto Naskh",
    "Noto Nastaliq",
    "Noto Kufi",
    "Droid Arabic",
  ];
}
