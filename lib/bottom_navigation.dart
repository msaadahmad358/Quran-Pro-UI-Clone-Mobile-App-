import 'dart:ui';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:pro/5screens/bookmarks.dart';
import 'package:pro/PLAYER/player.dart';
import 'package:pro/READER/reader.dart';
import 'package:pro/SLEEP/sleep.dart';
import 'package:pro/5screens/today.dart';

class BottomNavigation extends StatefulWidget {
  const BottomNavigation({super.key});

  @override
  State<BottomNavigation> createState() => _BottomNavigationState();
}

class _BottomNavigationState extends State<BottomNavigation> {
  int selectedIndex = 0;

  final List<String> labels = [
    'Player',
    'Sleep',
    'Today',
    'Reader',
    'Bookmarks',
  ];

  final List<IconData> icons = [
    CupertinoIcons.headphones,
    CupertinoIcons.moon_stars_fill,
    CupertinoIcons.calendar_today,
    CupertinoIcons.book_fill,
    CupertinoIcons.bookmark_fill,
  ];

  final List<Widget> screens = [
    Player(),
    Sleep(),
    Today(),
    Reader(),
    Bookmarks(),
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: Stack(
        children: [
          IndexedStack(index: selectedIndex, children: screens),

          /// 🔥 FLOATING GLASS BAR
          Positioned(
            left: 14,
            right: 14,
            bottom: 14,
            child: SafeArea(
              top: false,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(60),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 25, sigmaY: 25),
                  child: Container(
                    height: 60,
                    decoration: BoxDecoration(
                      color: isDark
                          ? Colors.black.withOpacity(0.45)
                          : Colors.white.withOpacity(0.55),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: List.generate(labels.length, (index) {
                        final isSelected = selectedIndex == index;

                        return Expanded(
                          child: GestureDetector(
                            behavior: HitTestBehavior.opaque,
                            onTap: () {
                              setState(() {
                                selectedIndex = index;
                              });
                            },
                            child: Container(
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 250),
                                curve: Curves.easeOut,
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? (isDark
                                            ? Colors.white.withOpacity(0.18)
                                            : Colors.white.withOpacity(0.75))
                                      : Colors.transparent,
                                  borderRadius: BorderRadius.circular(40),
                                  boxShadow: isSelected
                                      ? [
                                          BoxShadow(
                                            color: Colors.black.withOpacity(
                                              0.08,
                                            ),
                                            blurRadius: 10,
                                            offset: const Offset(0, 4),
                                          ),
                                        ]
                                      : [],
                                ),

                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      icons[index],
                                      size: 24,
                                      color: isSelected
                                          ? Theme.of(
                                              context,
                                            ).colorScheme.primary
                                          : (isDark
                                                ? Colors.grey.shade300
                                                : CupertinoColors
                                                      .darkBackgroundGray),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      labels[index],
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: isSelected
                                            ? FontWeight.w600
                                            : FontWeight.w400,
                                        color: isSelected
                                            ? Theme.of(
                                                context,
                                              ).colorScheme.primary
                                            : (isDark
                                                  ? Colors.grey.shade300
                                                  : CupertinoColors
                                                        .darkBackgroundGray),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );
                      }),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
