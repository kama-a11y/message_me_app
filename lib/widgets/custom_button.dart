import 'package:flutter/material.dart';
import 'package:message_me/widgets/custom_luckiest_text.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({super.key, required this.text, required this.color, required this.ontap});
  final String text;
  final Color color;
  final Function() ontap;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ontap,
      child: Container(
        width: double.infinity,
        height: 70,
        child: Center(
          child: CustomLuckiestText(text: text, size: 24, color: Colors.white),
        ),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(16),
        ),
      ),
    );
  }
}
