import 'package:flutter/material.dart';

class QuantityStepper extends StatelessWidget {
  final int value;
  final ValueChanged<int> onChanged;
  final int min;
  final int max;
  final double height;

  const QuantityStepper({
    super.key,
    required this.value,
    required this.onChanged,
    this.min = 1,
    this.max = 9999,
    this.height = 40,
  });

  void _decrement() {
    if (value <= min) return;
    onChanged(value - 1);
  }

  void _increment() {
    if (value >= max) return;
    onChanged(value + 1);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SizedBox(
      height: height,
      child: Row(
        children: [
          _SquareButton(icon: Icons.remove_rounded, onTap: _decrement),
          Expanded(
            child: Container(
              alignment: Alignment.center,
              decoration: BoxDecoration(
                border: Border.symmetric(
                  horizontal: BorderSide(color: theme.dividerColor),
                ),
              ),
              child: Text(
                value.toString(),
                style: theme.textTheme.titleMedium,
              ),
            ),
          ),
          _SquareButton(icon: Icons.add_rounded, onTap: _increment),
        ],
      ),
    );
  }
}

class _SquareButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _SquareButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return InkWell(
      onTap: onTap,
      child: Container(
        width: 48,
        height: double.infinity,
        decoration: BoxDecoration(
          border: Border.all(color: theme.dividerColor),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Icon(icon, size: 20),
      ),
    );
  }
}
