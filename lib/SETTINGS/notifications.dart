import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pro/utils/text.dart';

class NotificationsScreen extends ConsumerStatefulWidget {
  const NotificationsScreen({super.key});

  @override
  ConsumerState<NotificationsScreen> createState() =>
      _NotificationsScreenState();
}

class _NotificationsScreenState extends ConsumerState<NotificationsScreen> {
  bool isOn = true; // state me rakhna (Stateful / Riverpod)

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
          'Notifications',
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
            Container(
              padding: EdgeInsets.symmetric(vertical: 8),
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(24),
              ),
              child: ListTile(
                contentPadding: EdgeInsets.only(left: 16, right: 10),
                title: Text(
                  'Daily New Surah',
                  style: NormalText(
                    context,
                  ).copyWith(fontSize: 18, fontWeight: FontWeight.w500),
                ),
                trailing: CupertinoSwitch(
                  value: isOn,
                  onChanged: (value) {
                    setState(() {
                      isOn = value;
                    });
                  },
                  activeTrackColor: Theme.of(context).colorScheme.primary,
                ),
              ),
            ),
            const SizedBox(height: 4),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                'You will recieve a daily alert at 10:00 am',
                style: NormalText(
                  context,
                ).copyWith(fontSize: 14, color: Theme.of(context).dividerColor),
              ),
            ),
            const SizedBox(height: 20),
            Container(
              padding: EdgeInsets.symmetric(vertical: 8),
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(24),
              ),
              child: ListTile(
                contentPadding: EdgeInsets.only(left: 16, right: 10),
                title: Text(
                  'Surah Al-Kahf',
                  style: NormalText(
                    context,
                  ).copyWith(fontSize: 18, fontWeight: FontWeight.w500),
                ),
                trailing: CupertinoSwitch(
                  value: isOn,
                  onChanged: (value) {
                    setState(() {
                      isOn = value;
                    });
                  },
                  activeTrackColor: Theme.of(context).colorScheme.primary,
                ),
              ),
            ),
            const SizedBox(height: 4),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                'You will recieve an alert every Friday at 09:00 am',
                style: NormalText(
                  context,
                ).copyWith(fontSize: 14, color: Theme.of(context).dividerColor),
              ),
            ),
            const SizedBox(height: 20),
            Container(
              padding: EdgeInsets.symmetric(vertical: 8),
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(24),
              ),
              child: ListTile(
                contentPadding: EdgeInsets.only(left: 16, right: 10),
                title: Text(
                  'Promotional',
                  style: NormalText(
                    context,
                  ).copyWith(fontSize: 18, fontWeight: FontWeight.w500),
                ),
                trailing: CupertinoSwitch(
                  value: isOn,
                  onChanged: (value) {
                    setState(() {
                      isOn = value;
                    });
                  },
                  activeTrackColor: Theme.of(context).colorScheme.primary,
                ),
              ),
            ),
            const SizedBox(height: 4),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                'We might send you news about our new apps and updates',
                style: NormalText(
                  context,
                ).copyWith(fontSize: 14, color: Theme.of(context).dividerColor),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
