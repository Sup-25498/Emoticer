import 'package:flutter/material.dart';

class ListTileHeading extends StatelessWidget {
  final Widget leading;
  final String text;
  final headingColor = Theme.of(context).colorScheme.primary;
  const ListTileHeading({
    super.key,
    required this.leading,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      iconColor: headingColor,
      leading: leading,
      title: Text(
        text,
        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              fontWeight: FontWeight.bold,
              color: headingColor,
            ),
      ),
    );
  }
}
