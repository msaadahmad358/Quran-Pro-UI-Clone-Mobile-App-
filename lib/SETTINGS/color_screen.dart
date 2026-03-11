import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:pro/theme.dart';
import 'package:pro/utils/text.dart';

class ColorScreen extends ConsumerWidget {
  const ColorScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedColor = Theme.of(context).primaryColor;

    final List<Color> colorList = [
      CupertinoColors.systemTeal,
      Colors.pinkAccent,
      CupertinoColors.systemPink,
      CupertinoColors.systemBlue,
      CupertinoColors.systemPurple,
      CupertinoColors.systemMint,
      CupertinoColors.systemGrey,
      Colors.orange,
    ];

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 40,
        leadingWidth: 60,
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: CircleAvatar(
            backgroundColor: Theme.of(context).cardColor,
            child: Padding(
              padding: const EdgeInsets.only(left: 8),
              child: const Icon(Icons.arrow_back_ios),
            ),
          ),
        ),
        title: Text(
          'Appearance',
          style: NormalText(
            context,
          ).copyWith(fontSize: 20, fontWeight: FontWeight.w500),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            const SizedBox(height: 20),
            Container(
              height: 152,
              padding: EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(26),
              ),
              child: GridView.builder(
                shrinkWrap: true,
                itemCount: colorList.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 6,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  childAspectRatio: 1,
                ),
                itemBuilder: (context, index) {
                  final color = colorList[index];
                  final isSelected = color == selectedColor;

                  return GestureDetector(
                    onTap: () {
                      ref
                          .read(appThemeProvider.notifier)
                          .changePrimaryColor(color);
                    },
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        CircleAvatar(radius: 28, backgroundColor: color),
                        if (isSelected)
                          const Icon(
                            Icons.check,
                            color: Colors.white,
                            size: 20,
                          ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
