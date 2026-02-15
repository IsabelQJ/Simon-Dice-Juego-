import 'package:flutter/material.dart';

class SimonButton extends StatelessWidget {
  final int index;
  final Color colorBase;
  final Color colorBright;
  final bool isGlowing;
  final VoidCallback onTap;

  const SimonButton({
    super.key,
    required this.index,
    required this.colorBase,
    required this.colorBright,
    required this.isGlowing,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    BorderRadius geometry;
    switch (index) {
      case 0:
        geometry = const BorderRadius.only(topLeft: Radius.circular(150));
        break;
      case 1:
        geometry = const BorderRadius.only(topRight: Radius.circular(150));
        break;
      case 2:
        geometry = const BorderRadius.only(bottomLeft: Radius.circular(150));
        break;
      case 3:
        geometry = const BorderRadius.only(bottomRight: Radius.circular(150));
        break;
      default:
        geometry = BorderRadius.zero;
    }

    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          margin: const EdgeInsets.all(5),
          decoration: BoxDecoration(
            color: isGlowing ? colorBright : colorBase,
            borderRadius: geometry,
          ),
        ),
      ),
    );
  }
}
