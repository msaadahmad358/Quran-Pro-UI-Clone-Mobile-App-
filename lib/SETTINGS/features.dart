import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:pro/utils/text.dart';

class Features extends ConsumerStatefulWidget {
  const Features({super.key});

  @override
  ConsumerState<Features> createState() => _FeaturesState();
}

class _FeaturesState extends ConsumerState<Features> {
  @override
  Widget build(BuildContext context) {
    List<String> title = [
      'HiFi Quality',
      'Audio Sync',
      'Cross devices',
      'Apple Watch',
      'Offline downloading',
      'Ads-Free',
      'CarPlay',
      'Appearance',
    ];
    List<String> subtitle = [
      'Enjoy unlimited high audio quality for downloading and streaming to over 8000 surates',
      'The Quran verses are synchronized wih the audio in a magic way. Available for some reciters only',
      'Listen to your favorite reciter across multiple devices with one subscription (Apple Watch, Apple TV, CarPlay and Android)',
      'Enjoy the best experience offered by the Apple watch of listening to the Quran without any needs of the iPhone (*data plan is needed)',
      'All the reciter\'s playlist can be downloaded with one click to a mobile phone, tablet for offline listening.',
      'Commecials do not interrupt premium account listeners',
      'Get ready to access all your favorites reciters and your playlists right from your car\'s dashboard',
      'Change font, text size Quran reader background',
    ];
    List<IconData> icon = [
      CupertinoIcons.headphones,
      CupertinoIcons.film_fill,
      CupertinoIcons.device_desktop,
      Icons.watch,
      Icons.download_for_offline_outlined,
      Icons.speaker,
      CupertinoIcons.play_arrow_solid,
      CupertinoIcons.lightbulb_fill,
    ];
    List<Color> color = [
      Colors.greenAccent,
      Colors.pink,
      Colors.pink,
      Colors.black,
      Colors.purpleAccent,
      Colors.deepPurpleAccent,
      Colors.green,
      Colors.deepPurple,
    ];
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
              child: Icon(Icons.arrow_back_ios),
            ),
          ),
        ),
        title: Text(
          'Features',
          style: NormalText(
            context,
          ).copyWith(fontSize: 20, fontWeight: FontWeight.w500),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        child: ListView.builder(
          itemCount: 8,
          itemBuilder: (context, index) {
            return ListTile(
              contentPadding: EdgeInsets.symmetric(horizontal: 36),
              titleAlignment: ListTileTitleAlignment.top,
              minTileHeight: 0,
              minVerticalPadding: 10,
              leading: Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Icon(icon[index], color: color[index], size: 40),
              ),
              title: Text(
                title[index],
                style: NormalText(
                  context,
                ).copyWith(fontWeight: FontWeight.bold, fontSize: 22),
              ),
              subtitle: Text(
                subtitle[index],
                style: NormalText(context).copyWith(fontSize: 16),
              ),
            );
          },
        ),
      ),
    );
  }
}
