import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pro/SETTINGS/appearance.dart';
import 'package:pro/SETTINGS/audio_quality.dart';
import 'package:pro/SETTINGS/color_screen.dart';
import 'package:pro/SETTINGS/credits.dart';
import 'package:pro/SETTINGS/features.dart';
import 'package:pro/SETTINGS/font_screen.dart';
import 'package:pro/SETTINGS/notifications.dart';
import 'package:pro/SETTINGS/app_icon.dart';
import 'package:pro/SETTINGS/siri_shortcuts.dart';
import 'package:pro/pending.dart';
import 'package:pro/scroll_screen.dart';
import 'package:pro/theme.dart';
import 'package:pro/utils/text.dart';

class Settings extends ConsumerStatefulWidget {
  const Settings({super.key});

  @override
  ConsumerState<Settings> createState() => _SettingsState();
}

class _SettingsState extends ConsumerState<Settings> {
  List<Color> color = [Colors.pink, Colors.blue];

  List<IconData> icon = [Icons.star, CupertinoIcons.settings];

  List<String> heading = ['Premium', 'Update'];

  List<String> subheading = ['Purchased', '5.1.26'];

  List<String> desc = [
    'Active - Expires on 20 Dec 2025',
    'Keep your app always up to date',
  ];

  List<String> text1 = ['Appearance', 'Color', 'App Icon', 'Notifications'];

  List<IconData> icon1 = [
    Icons.light,
    Icons.colorize,
    CupertinoIcons.app_badge,
    Icons.notifications,
  ];

  List<Color> color1 = [
    Colors.pink,
    Colors.purple,
    Colors.lightGreenAccent,
    Colors.blueAccent,
  ];

  // Advanced Section Data
  List<String> text2 = [
    'Audio Quality',
    'Font',
    'Translation Manager',
    'Download Manager',
    'Siri Shortcuts',
    'Language',
    'Clear Cache',
    'Pair TV App',
  ];

  List<IconData> icon2 = [
    CupertinoIcons.headphones,
    Icons.font_download_outlined,
    Icons.text_rotate_vertical_rounded,
    Icons.download,
    Icons.blur_on_outlined,
    Icons.language,
    CupertinoIcons.hammer_fill,
    CupertinoIcons.tv,
  ];

  List<Color> color2 = [
    Colors.pink,
    Colors.purpleAccent,
    Colors.blue,
    Colors.blueAccent,
    CupertinoColors.systemBlue,
    Colors.grey,
    Colors.blue,
    Colors.black,
  ];

  // Support Section Data
  List<String> text3 = [
    'Support',
    'Rate Us',
    'Social Media',
    'Our apps',
    'Privacy Policy',
    'Terms of Service',
    'Credits',
  ];

  List<IconData> icon3 = [
    CupertinoIcons.heart_fill,
    Icons.star,
    CupertinoIcons.share,
    Icons.list,
    Icons.lock_sharp,
    Icons.groups,
    CupertinoIcons.home,
  ];

  List<Color> color3 = [
    Colors.green,
    Colors.blue,
    Colors.yellow,
    Colors.blue,
    CupertinoColors.activeGreen,
    Colors.deepPurpleAccent,
    Colors.pink,
  ];

  @override
  Widget build(BuildContext context) {
    final theme = ref.watch(appThemeProvider);

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        toolbarHeight: 40,
        actions: [
          GestureDetector(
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
          SizedBox(width: 16),
        ],
      ),
      body: ScrollScreen(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Text(
                'Settings',
                style: NormalText(
                  context,
                ).copyWith(fontSize: 36, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Pending()),
                  );
                },
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    borderRadius: BorderRadius.circular(26),
                  ),
                  child: ListTile(
                    minLeadingWidth: 0,
                    horizontalTitleGap: 8,
                    contentPadding: EdgeInsets.all(0),
                    leading: CircleAvatar(
                      backgroundColor: Theme.of(context).splashColor,
                      radius: 38,
                      child: Icon(
                        CupertinoIcons.person_fill,
                        size: 42,
                        color: Theme.of(context).cardColor,
                      ),
                    ),
                    title: Text(
                      'SignIn',
                      style: PrimaryText(context).copyWith(
                        color: theme.primaryColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 26,
                      ),
                    ),
                    subtitle: Text(
                      'It allows you to store bookmarks, playlists, and favorites',
                      style: NormalText(context).copyWith(
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                        color: Theme.of(context).dividerColor,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: 2,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 1.5,
                  crossAxisSpacing: 4,
                ),
                itemBuilder: (context, index) {
                  List<Widget> screens = [Pending(), Pending()];
                  List<Color> color = [Colors.pink, Colors.blue];
                  List<IconData> icon = [
                    CupertinoIcons.star_fill,
                    CupertinoIcons.settings,
                  ];
                  List<String> title = ['Premium', 'Update'];
                  List<String> title1 = ['Upgrade Now', '5.1.26'];
                  List<String> description = [
                    'Not active - Lifetime',
                    'Keep your app always up to date',
                  ];
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => screens[index]),
                      );
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: Theme.of(context).cardColor,
                        borderRadius: index == 0
                            ? const BorderRadius.only(
                                topLeft: Radius.circular(20),
                                bottomLeft: Radius.circular(20),
                                topRight: Radius.circular(10),
                                bottomRight: Radius.circular(10),
                              )
                            : const BorderRadius.only(
                                topLeft: Radius.circular(10),
                                bottomLeft: Radius.circular(10),
                                topRight: Radius.circular(20),
                                bottomRight: Radius.circular(20),
                              ),
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 10,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              CircleAvatar(
                                radius: 19,
                                backgroundColor: color[index],
                                child: Icon(
                                  icon[index],
                                  color: Colors.white,
                                  size: 20,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                title[index],
                                style: NormalText(context).copyWith(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 20,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            title1[index],
                            style: NormalText(context).copyWith(
                              fontWeight: FontWeight.bold,
                              fontSize: 20,
                            ),
                          ),
                          const SizedBox(height: 13),
                          Text(
                            description[index],
                            style: NormalText(context).copyWith(
                              color: Theme.of(context).dividerColor,
                              fontSize: index == 0 ? 14 : 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 24),

            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Features()),
                );
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: ListTile(
                    minLeadingWidth: 0,
                    horizontalTitleGap: 14,
                    contentPadding: EdgeInsets.all(0),
                    leading: CircleAvatar(
                      backgroundColor: CupertinoColors.destructiveRed,
                      radius: 16,
                      child: Icon(
                        CupertinoIcons.add_circled_solid,
                        color: Theme.of(context).cardColor,
                        size: 20,
                      ),
                    ),
                    title: Text(
                      'Membership Benefits',
                      style: NormalText(context).copyWith(fontSize: 18),
                    ),
                    trailing: Icon(
                      CupertinoIcons.forward,
                      color: Theme.of(context).dividerColor,
                    ),
                  ),
                ),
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
                      'Appearance',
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
                      padding: EdgeInsets.symmetric(
                        vertical: 20,
                        horizontal: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Theme.of(context).cardColor,
                        borderRadius: BorderRadius.circular(24),
                      ),
                      width: double.infinity,
                      height: 260,
                      child: Column(
                        children: [
                          SizedBox(
                            height: 220,
                            child: ListView.separated(
                              separatorBuilder: (context, index) {
                                return Padding(
                                  padding: const EdgeInsets.only(
                                    left: 56,
                                    right: 20,
                                  ),
                                  child: Divider(thickness: 0.8, height: 36),
                                );
                              },
                              physics: NeverScrollableScrollPhysics(),
                              itemCount: 4,
                              itemBuilder: (context, index) {
                                List<Widget> screens = [
                                  AppearancePage(),
                                  ColorScreen(),
                                  AppIcon(),
                                  NotificationsScreen(),
                                ];
                                List<IconData> icon = [
                                  CupertinoIcons.lightbulb,
                                  Icons.colorize_sharp,
                                  CupertinoIcons.cube_box,
                                  CupertinoIcons.bell_fill,
                                ];
                                List<Color> color = [
                                  CupertinoColors.systemPink,
                                  CupertinoColors.systemPurple,
                                  CupertinoColors.activeGreen,
                                  CupertinoColors.activeBlue,
                                ];
                                List<String> title = [
                                  'Appearance',
                                  'Color',
                                  'App Icon',
                                  'Notifications',
                                ];

                                return Column(
                                  children: [
                                    GestureDetector(
                                      onTap: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) =>
                                                screens[index],
                                          ),
                                        );
                                      },
                                      child: ListTile(
                                        contentPadding: EdgeInsets.symmetric(
                                          horizontal: 14,
                                        ),
                                        minTileHeight: 0,
                                        minVerticalPadding: 0,
                                        leading: CircleAvatar(
                                          radius: 16,
                                          backgroundColor: color[index],
                                          child: Icon(
                                            icon[index],
                                            color: Theme.of(context).cardColor,
                                          ),
                                        ),
                                        minLeadingWidth: 2,
                                        horizontalTitleGap: 12,

                                        title: Text(
                                          title[index],
                                          style: NormalText(context).copyWith(
                                            fontSize: 18,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                        trailing: Icon(
                                          CupertinoIcons.forward,
                                          color: Theme.of(context).dividerColor,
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
                  ),
                ],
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
                      'Advanced',
                      style: NormalText(context).copyWith(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: Theme.of(context).dividerColor,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: EdgeInsets.symmetric(vertical: 20, horizontal: 4),
                    decoration: BoxDecoration(
                      color: Theme.of(context).cardColor,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    width: double.infinity,
                    height: 510,
                    child: Column(
                      children: [
                        SizedBox(
                          height: 470,
                          child: ListView.separated(
                            separatorBuilder: (context, index) {
                              return Padding(
                                padding: const EdgeInsets.only(
                                  left: 56,
                                  right: 20,
                                ),
                                child: Divider(thickness: 0.8, height: 36),
                              );
                            },
                            physics: NeverScrollableScrollPhysics(),
                            itemCount: 8,
                            itemBuilder: (context, index) {
                              List<Widget> screens = [
                                AudioQuality(),
                                FontScreen(),
                                Pending(),
                                Pending(),
                                SiriShortcuts(),
                                Pending(),
                                Pending(),
                                PairTvAlertPage(),
                              ];
                              List<IconData> icon = [
                                CupertinoIcons.headphones,
                                CupertinoIcons.text_cursor,
                                CupertinoIcons.text_badge_checkmark,
                                CupertinoIcons.share_solid,
                                CupertinoIcons.cube_box_fill,
                                CupertinoIcons.globe,
                                CupertinoIcons.hammer_fill,
                                CupertinoIcons.tv_fill,
                              ];
                              List<Color> color = [
                                CupertinoColors.systemPink,
                                CupertinoColors.systemPurple,
                                CupertinoColors.activeBlue,
                                CupertinoColors.systemBlue,
                                CupertinoColors.placeholderText,
                                const Color.fromARGB(255, 50, 50, 50),
                                CupertinoColors.activeBlue,
                                CupertinoColors.darkBackgroundGray,
                              ];
                              List<String> title = [
                                'Audio Quality',
                                'Font',
                                'Translation Manager',
                                'Download Manager',
                                'Siri Shortcuts',
                                'Language',
                                'Clear Cache',
                                'Pair TV App',
                              ];

                              return Column(
                                children: [
                                  ListTile(
                                    onTap: () {
                                      if (index == 7) {
                                        // Call alert instead of pushing screen
                                        PairTvAlertPage.show(context);
                                      } else {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) =>
                                                screens[index],
                                          ),
                                        );
                                      }
                                    },
                                    contentPadding: EdgeInsets.symmetric(
                                      horizontal: 14,
                                    ),
                                    minTileHeight: 0,
                                    minVerticalPadding: 0,
                                    leading: CircleAvatar(
                                      radius: 16,
                                      backgroundColor: color[index],
                                      child: Icon(
                                        icon[index],
                                        color: Theme.of(context).cardColor,
                                      ),
                                    ),
                                    minLeadingWidth: 2,
                                    horizontalTitleGap: 12,

                                    title: Text(
                                      title[index],
                                      style: NormalText(context).copyWith(
                                        fontSize: 18,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    trailing: Icon(
                                      CupertinoIcons.forward,
                                      color: Theme.of(context).dividerColor,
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
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 20),
                    child: Text(
                      'Support',
                      style: NormalText(context).copyWith(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: Theme.of(context).dividerColor,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: EdgeInsets.symmetric(vertical: 20, horizontal: 4),
                    decoration: BoxDecoration(
                      color: Theme.of(context).cardColor,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    width: double.infinity,
                    height: 450,
                    child: Column(
                      children: [
                        SizedBox(
                          height: 410,
                          child: ListView.separated(
                            separatorBuilder: (context, index) {
                              return Padding(
                                padding: const EdgeInsets.only(
                                  left: 56,
                                  right: 20,
                                ),
                                child: Divider(thickness: 0.8, height: 36),
                              );
                            },
                            physics: NeverScrollableScrollPhysics(),
                            itemCount: 7,
                            itemBuilder: (context, index) {
                              List<Widget> screens = [
                                Pending(),
                                Pending(),
                                SocialAlertPage(),
                                Pending(),
                                Pending(),
                                Pending(),
                                Credits(),
                              ];
                              List<IconData> icon = [
                                CupertinoIcons.heart_fill,
                                CupertinoIcons.star_fill,
                                CupertinoIcons.share_solid,
                                CupertinoIcons.list_bullet,
                                CupertinoIcons.lock_rotation,
                                CupertinoIcons.group_solid,
                                CupertinoIcons.home,
                              ];
                              List<Color> color = [
                                CupertinoColors.activeGreen,
                                CupertinoColors.activeBlue,
                                CupertinoColors.systemYellow,
                                CupertinoColors.systemBlue,
                                CupertinoColors.systemGreen,
                                CupertinoColors.systemIndigo,
                                CupertinoColors.systemPink,
                              ];
                              List<String> title = [
                                'Support',
                                'Rate Us',
                                'Social Media',
                                'Our apps',
                                'Privacy Policy',
                                'Terms of Service',
                                'Credits',
                              ];

                              return Column(
                                children: [
                                  ListTile(
                                    onTap: () {
                                      if (index == 2) {
                                        // Call alert instead of pushing screen
                                        SocialAlertPage.show(context);
                                      } else {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) =>
                                                screens[index],
                                          ),
                                        );
                                      }
                                    },
                                    contentPadding: EdgeInsets.symmetric(
                                      horizontal: 14,
                                    ),
                                    minTileHeight: 0,
                                    minVerticalPadding: 0,
                                    leading: CircleAvatar(
                                      radius: 16,
                                      backgroundColor: color[index],
                                      child: Icon(
                                        icon[index],
                                        color: Theme.of(context).cardColor,
                                      ),
                                    ),
                                    minLeadingWidth: 2,
                                    horizontalTitleGap: 12,

                                    title: Text(
                                      title[index],
                                      style: NormalText(context).copyWith(
                                        fontSize: 18,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    trailing: Icon(
                                      CupertinoIcons.forward,
                                      color: Theme.of(context).dividerColor,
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
          ],
        ),
      ),
    );
  }
}

class SocialAlertPage extends StatelessWidget {
  const SocialAlertPage({Key? key}) : super(key: key);
  static Future<void> show(BuildContext context) {
    return showDialog(
      context: context,
      builder: (context) => const SocialAlertPage(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<String> options = ['Twitter', 'Facebook', 'Instagram', 'Cancel'];
    final double screenWidth = MediaQuery.of(context).size.width;

    return AlertDialog(
      contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 0),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(40)),
      backgroundColor: Theme.of(context).cardColor,
      title: Text(
        'Choose',
        textAlign: TextAlign.center,
        style: NormalText(context).copyWith(fontSize: 20),
      ),
      content: SizedBox(
        width: screenWidth * 0.9, // 90% of screen width
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: options.map((option) {
            return GestureDetector(
              onTap: () {
                Navigator.pop(context); // Close alert
                if (option != 'Cancel') {
                  print('Selected: $option'); // Your custom action
                }
              },
              child: Container(
                margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 20),
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: Theme.of(context).disabledColor,
                  borderRadius: BorderRadius.circular(30),
                ),
                alignment: Alignment.center,
                child: Text(
                  option,
                  style: NormalText(context).copyWith(fontSize: 20),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}

class PairTvAlertPage extends StatelessWidget {
  const PairTvAlertPage({Key? key}) : super(key: key);
  static Future<void> show(BuildContext context) {
    return showDialog(
      context: context,
      builder: (context) => const SocialAlertPage(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<String> options = ['Cancel', 'Sign In'];
    final double screenWidth = MediaQuery.of(context).size.width;

    return AlertDialog(
      contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 0),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(40)),
      backgroundColor: Theme.of(context).cardColor,
      title: Text(
        'Registered users only',
        textAlign: TextAlign.center,
        style: NormalText(context).copyWith(fontSize: 20),
      ),
      content: SizedBox(
        width: screenWidth * 0.9, // 90% of screen width
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: options.map((option) {
            return GestureDetector(
              onTap: () {
                Navigator.pop(context); // Close alert
                if (option != 'Cancel') {
                  print('Selected: $option'); // Your custom action
                }
              },
              child: Container(
                margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 20),
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: Theme.of(context).disabledColor,
                  borderRadius: BorderRadius.circular(30),
                ),
                alignment: Alignment.center,
                child: Text(
                  option,
                  style: NormalText(context).copyWith(fontSize: 20),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
