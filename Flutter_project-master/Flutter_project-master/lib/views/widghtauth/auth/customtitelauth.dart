import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Customtitelauth extends StatelessWidget {
  final String text;

  const Customtitelauth({super.key, required this.text, });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: TextAlign.center,
      style: Theme.of(context).textTheme.displayMedium,
    );
  }
}
