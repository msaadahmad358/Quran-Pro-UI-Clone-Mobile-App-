import 'package:flutter/material.dart';

class ScrollScreen extends StatelessWidget {
  final Widget child;
  const ScrollScreen({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return SafeArea(child: SingleChildScrollView(child: child));
  }
}
