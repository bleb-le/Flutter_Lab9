import 'package:flutter/material.dart';

class SlotRow extends StatelessWidget {
  final String slot1;
  final String slot2;
  final String slot3;
  final bool isSpinning;

  const SlotRow({
    super.key,
    required this.slot1,
    required this.slot2,
    required this.slot3,
    required this.isSpinning,
  });

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      fit: BoxFit.scaleDown,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Opacity(
            opacity: isSpinning ? 0.5 : 1.0,
            child: Image.asset(
              slot1,
              width: 100,
              height: 100,
            ),
          ),
          const SizedBox(width: 16),
          Opacity(
            opacity: isSpinning ? 0.5 : 1.0,
            child: Image.asset(
              slot2,
              width: 100,
              height: 100,
            ),
          ),
          const SizedBox(width: 16),
          Opacity(
            opacity: isSpinning ? 0.5 : 1.0,
            child: Image.asset(
              slot3,
              width: 100,
              height: 100,
            ),
          ),
        ],
      ),
    );
  }
}
