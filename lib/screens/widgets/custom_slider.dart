import 'package:flutter/material.dart';

class CustomSlider extends StatelessWidget {
  final String label;
  final double value;
  final double min;
  final double max;
  final int divisions;
  final bool showPercentage;
  final void Function(double) onChanged;

  const CustomSlider({
    Key? key,
    required this.label,
    required this.value,
    required this.min,
    required this.max,
    required this.divisions,
    this.showPercentage = false,
    required this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '$label: ${showPercentage ? '${value.round()}%' : value.toStringAsFixed(1)}',
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
        ),
        Slider(
          value: value,
          min: min,
          max: max,
          divisions: divisions,
          activeColor: Colors.blue,
          inactiveColor: Colors.grey.shade300,
          label:
              showPercentage ? '${value.round()}%' : value.toStringAsFixed(1),
          onChanged: onChanged,
        ),
      ],
    );
  }
}
