import 'package:flutter/material.dart';

class RichtextCustom extends StatelessWidget {
  final String title;
  final String sufijo;

  const RichtextCustom({
    super.key,
    required this.title,
    required this.sufijo
    });

  @override
  Widget build(BuildContext context) {
    return RichText(
              text: TextSpan(
                text: title,
                style: TextStyle(color: Colors.cyan, fontSize: 30),
                children: [
                  TextSpan(
                    text: sufijo,
                    style: TextStyle(fontSize: 10, color: Colors.red),
                  ),
                ],
              ),
            );
  }
}