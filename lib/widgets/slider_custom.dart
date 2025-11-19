import 'package:flutter/material.dart';

class SliderCustom extends StatelessWidget {
  final String title;
  final String sufijo;
  final double minValue;
  final double maxValue;
  final double value;
  final Color color;
  final Function(double) onchanged;

  const SliderCustom({
    super.key,
    required this.title,
    required this.sufijo,
    required this.minValue,
    required this.maxValue,
    required this.value,
    required this.color,
    required this.onchanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        RichText(
              text: TextSpan(
                text: title,
                style: TextStyle(color: Colors.black, fontSize: 28, fontWeight: FontWeight.bold),
                children: [
                  TextSpan(
                    text: sufijo,
                    style: TextStyle(fontSize: 15, color: Colors.black),
                  ),
                ],
              ),
            ),
        const SizedBox(height: 8),
        Slider(
          label: value.toString(),
          max: maxValue,
          min: minValue,
          value: value,
          activeColor: color,
          onChanged: onchanged,
        ),
      ],
    );
  }
}
