import 'package:flutter/material.dart';

class BgContainer extends StatelessWidget {
  final Widget child;
  final String imageAsset;
  final double opacity;

  const BgContainer({
    super.key,
    required this.child,
    required this.imageAsset,
    this.opacity = 0.25,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: Image.asset(imageAsset, fit: BoxFit.cover),
        ),
        Positioned.fill(
          child: Container(color: Colors.black.withValues(alpha: opacity)),
        ),
        child,
      ],
    );
  }
}
