import 'package:awra_agent/constants/app_styles.dart';
import 'package:flutter/material.dart';

class IconButtonTonal extends StatelessWidget {
  const IconButtonTonal({
    this.tooltip,
    required this.onPressed,
    this.icon,
    required this.padding,
    super.key,
  });

  final VoidCallback? onPressed;
  final IconData? icon;
  final String? tooltip;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding,
      child: IconButton.filled(
        style: IconButton.styleFrom(
          hoverColor: Theme.of(context).colorScheme.primary.withAlpha(210),
          // focusColor: Theme.of(context).colorScheme.secondary,
          backgroundColor: Theme.of(context).colorScheme.primary.withAlpha(192),
        ),
        padding: AppInsets.smallAll,
        iconSize: 20,
        tooltip: tooltip,
        onPressed: onPressed,
        icon: Icon(icon, color: Colors.white),
      ),
    );
  }
}
