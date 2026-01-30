import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomLuckiestText extends StatelessWidget {
  const CustomLuckiestText({super.key, required this.text,  this.color, required this.size,  this.weight});
  final String text;
  final Color? color;
  final double size;
  final FontWeight? weight;
  @override
  Widget build(BuildContext context) {
    return Text( text,
      style: GoogleFonts.luckiestGuy(
        color:color ,
        fontSize: size,
        fontWeight: weight,
        ),
    );
  }
}
