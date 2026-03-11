import 'package:flutter/material.dart';
import 'package:pro/scroll_screen.dart';
import 'package:pro/utils/text.dart';

class Bookmarks extends StatelessWidget {
  const Bookmarks({super.key});

  @override
  Widget build(BuildContext context) {
    // final w = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(),
      body: ScrollScreen(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Bookmarks',
                style: NormalText(
                  context,
                ).copyWith(fontSize: 34, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 16),
              Text(
                'Audio',
                style: NormalText(
                  context,
                ).copyWith(fontSize: 26, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              Container(
                height: 200,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Theme.of(context).cardColor,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'No Surah',
                      style: NormalText(context).copyWith(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).dividerColor,
                      ),
                    ),
                    Text(
                      'Add Audio to Bookmark',
                      style: NormalText(context).copyWith(
                        fontSize: 20,
                        color: Theme.of(context).dividerColor,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 16),
              Text(
                'Reading',
                style: NormalText(
                  context,
                ).copyWith(fontSize: 26, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              Container(
                height: 200,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Theme.of(context).cardColor,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'No Bookmarks',
                      style: NormalText(context).copyWith(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).dividerColor,
                      ),
                    ),
                    Text(
                      'Add Text to Bookmark',
                      style: NormalText(context).copyWith(
                        fontSize: 20,
                        color: Theme.of(context).dividerColor,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
