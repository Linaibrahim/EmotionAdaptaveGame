import 'package:flutter/material.dart';
class PrimaryButton extends StatelessWidget {
  final String text; final Color color; final VoidCallback? onPressed;
  const PrimaryButton({super.key, required this.text, required this.color, required this.onPressed});
  @override
  Widget build(BuildContext context) => SizedBox(
    height: 48, width: double.infinity,
    child: FilledButton(style: FilledButton.styleFrom(backgroundColor: color), onPressed: onPressed, child: Text(text)),
  );
}
