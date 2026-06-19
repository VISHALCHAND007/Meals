import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class NoMealFound extends StatelessWidget {
  const NoMealFound({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const .symmetric(horizontal: 20),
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
            'No meal found for the selected category',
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
