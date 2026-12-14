// ignore: deprecated_member_use
import 'package:flutter/material.dart';

class AssetIcon extends StatelessWidget {
  const AssetIcon(this.name, {super.key, this.size = 28, this.semanticLabel});

  final String name;
  final double size;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) => Image.asset(
    'assets/icons/clean/$name.png',
    width: size,
    height: size,
    fit: BoxFit.contain,
    semanticLabel: semanticLabel,
    errorBuilder: (_, _, _) => Icon(Icons.bakery_dining, size: size),
  );
}

class BakeryBackButton extends StatelessWidget {
  const BakeryBackButton({super.key});

  @override
  Widget build(BuildContext context) => IconButton(
    tooltip: 'Back',
    onPressed: () => Navigator.maybePop(context),
    icon: const AssetIcon('back', size: 30, semanticLabel: 'Back'),
  );
}
