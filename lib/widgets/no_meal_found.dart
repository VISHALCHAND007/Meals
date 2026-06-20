import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class NoMealFound extends StatelessWidget {
  const NoMealFound({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: .center,
        children: [
          Image.asset(
            'assets/images/404-error.png',
            width: 200,
            color: Colors.white38,
          ),
          const SizedBox(height: 10),
          Text(
            'No meal found!',
            style: GoogleFonts.blackOpsOne().copyWith(
              color: Colors.white38,
              fontSize: 24,
            ),
            textAlign: .center,
          ),
        ],
      ),
    );
  }
}
