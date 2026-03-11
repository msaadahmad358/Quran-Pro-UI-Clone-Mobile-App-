import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pro/utils/text.dart';

class Notifications extends ConsumerStatefulWidget {
  const Notifications({super.key});

  @override
  ConsumerState<Notifications> createState() => _NotificationsState();
}

class _NotificationsState extends ConsumerState<Notifications> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          /// 🔹 HEADER
          Container(
            height: 70,
            padding: const EdgeInsets.symmetric(horizontal: 10),
            decoration: BoxDecoration(
              color: Theme.of(context).disabledColor,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
            child: Row(
              children: [
                /// Center Title
                Expanded(
                  child: Center(
                    child: Text(
                      'Notifications',
                      style: NormalText(
                        context,
                      ).copyWith(fontWeight: FontWeight.bold, fontSize: 20),
                    ),
                  ),
                ),

                /// Close Button
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: CircleAvatar(
                    backgroundColor: Theme.of(context).cardColor,
                    child: Icon(
                      Icons.close,
                      size: 28,
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                  ),
                ),
              ],
            ),
          ),

          /// 🔹 LIST SECTION
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(22),
                  bottomRight: Radius.circular(22),
                ),
              ),
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(vertical: 10),
                itemCount: 10,

                separatorBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    child: Divider(
                      thickness: 0.5,
                      color: Theme.of(context).dividerColor,
                    ),
                  );
                },
                itemBuilder: (context, index) {
                  return ListTile(
                    titleAlignment: ListTileTitleAlignment.top,

                    contentPadding: const EdgeInsets.symmetric(horizontal: 12),

                    /// Avatar (Top aligned feel)
                    leading: Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: CircleAvatar(
                        radius: 32,
                        backgroundImage: const AssetImage(
                          'assets/images/logo.png',
                        ),
                      ),
                    ),

                    /// Title
                    title: Text(
                      'New Playlist',
                      style: NormalText(
                        context,
                      ).copyWith(fontWeight: FontWeight.bold, fontSize: 20),
                    ),

                    /// Subtitle
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 4),
                        Text(
                          'We have added a new playlist duaa completing the Quran. Go check it out now.',
                          style: NormalText(context).copyWith(
                            fontSize: 15,
                            color: Theme.of(context).dividerColor,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '06-May-2021',
                          style: NormalText(context).copyWith(
                            fontSize: 13,
                            color: Theme.of(context).dividerColor,
                          ),
                        ),
                      ],
                    ),

                    /// Trailing Icon (Perfect Center)
                    trailing: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.arrow_forward_ios,
                          size: 16,
                          color: Theme.of(context).dividerColor,
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
