import 'package:flutter/material.dart';
import 'package:pro/utils/icons.dart';
import 'package:pro/utils/text.dart';

class Card extends StatelessWidget {
  final IconData leading;
  final String title;

  const Card({super.key, required this.leading, required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: ListTile(
          horizontalTitleGap: 12,
          minVerticalPadding: 0,
          contentPadding: EdgeInsets.symmetric(horizontal: 12),
          minTileHeight: 0,
          minLeadingWidth: 0,
          leading: CircleAvatar(
            radius: 16,
            backgroundColor: Colors.orange,
            child: Icon12(color: Colors.white, icon: leading),
          ),
          title: Text(title, style: NormalText(context)),
          trailing: Icon10(
            icon: Icons.arrow_forward_ios,
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
      ),
    );
  }
}
