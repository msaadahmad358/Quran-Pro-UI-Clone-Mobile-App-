import 'package:flutter/material.dart';

TextStyle NormalText(BuildContext context) {
  return TextStyle(
    fontFamily: 'SF Pro',
    color: Theme.of(context).colorScheme.brightness == Brightness.light
        ? Colors.black
        : Colors.white,
  );
}

TextStyle PrimaryText(BuildContext context) {
  return TextStyle(
    fontFamily: 'SF Pro',
    color: Theme.of(context).colorScheme.primary,
  );
}
