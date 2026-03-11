import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pro/theme.dart';
import 'package:pro/utils/text.dart';

class AppearancePage extends ConsumerWidget {
  const AppearancePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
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
          'Appearance',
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
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                'Appearance',
                style: NormalText(context).copyWith(
                  fontSize: 18,
                  color: Theme.of(context).dividerColor,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const SizedBox(height: 4),
            GestureDetector(
              onTap: () {
                final notifier = ref.read(appThemeProvider.notifier);
                if (ref.read(appThemeProvider).mode == ThemeMode.light) {
                  notifier.setDark();
                } else {
                  notifier.setLight();
                }
              },
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 4),
                decoration: BoxDecoration(
                  color: Theme.of(context).cardColor,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.only(left: 16, right: 10),
                  title: Text(
                    'Auto',
                    style: NormalText(
                      context,
                    ).copyWith(fontSize: 20, fontWeight: FontWeight.w500),
                  ),
                  trailing: Consumer(
                    builder: (context, ref, _) {
                      final themeMode = ref.watch(appThemeProvider).mode;
                      final isLight = themeMode == ThemeMode.light;

                      return CupertinoSwitch(
                        value: isLight,
                        onChanged: (value) {
                          if (value) {
                            ref.read(appThemeProvider.notifier).setLight();
                          } else {
                            ref.read(appThemeProvider.notifier).setDark();
                          }
                        },
                        activeTrackColor: CupertinoColors.activeGreen,
                      );
                    },
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Container(
              padding: EdgeInsets.symmetric(vertical: 8),
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  GestureDetector(
                    onTap: () => ref.read(appThemeProvider.notifier).setLight(),
                    child: ListTile(
                      minVerticalPadding: 8,
                      minTileHeight: 0,
                      contentPadding: EdgeInsets.only(left: 16, right: 10),
                      title: Text(
                        'Light',
                        style: NormalText(
                          context,
                        ).copyWith(fontSize: 20, fontWeight: FontWeight.w500),
                      ),
                      // trailing: CupertinoSwitch(),
                    ),
                  ),
                  Divider(
                    thickness: 0.5,
                    color: Theme.of(context).dividerColor,
                  ),
                  GestureDetector(
                    onTap: () => ref.read(appThemeProvider.notifier).setDark(),
                    child: ListTile(
                      minVerticalPadding: 8,
                      minTileHeight: 0,
                      contentPadding: EdgeInsets.only(left: 16, right: 10),
                      title: Text(
                        'Dark',
                        style: NormalText(
                          context,
                        ).copyWith(fontSize: 20, fontWeight: FontWeight.w500),
                      ),
                      // trailing: CupertinoSwitch(),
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
