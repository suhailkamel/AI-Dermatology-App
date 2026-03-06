import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';


class Custombodytext extends StatelessWidget {
  final String text;
  const Custombodytext({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: TextAlign.center,
      style: Theme.of(context).textTheme.bodyLarge,
    );
  }
}
