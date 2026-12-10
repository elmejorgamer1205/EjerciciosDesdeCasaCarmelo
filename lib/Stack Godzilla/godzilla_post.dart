import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class GodzillaPost extends StatelessWidget {
  const GodzillaPost({super.key});

  static const double _desingWidth = 1024;
  static const double _desingHeight = 655;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FittedBox(
        fit: .contain,
        child: SizedBox(
          height: _desingHeight,
          width: _desingWidth,
          child: Stack(
            children: [
              Image.asset(
                "assets/images/png/godzilla/Godzilla.png",
                width: _desingWidth,
                height: _desingHeight,
                fit: BoxFit.cover,
              ),
              Positioned(
                left: 60,
                top: 210,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "GODZILLA II",
                      style: GoogleFonts.notoSerif(
                        fontSize: 62,
                        fontWeight: FontWeight.bold,
                        color: const Color.fromRGBO(14, 219, 238, 1),
                      ),
                    ),
                    Text(
                      "THE KING OF MONSTERS",
                      style: GoogleFonts.roboto(
                        fontSize: 34,
                        fontWeight: FontWeight.w200,
                        letterSpacing: 1.5,
                        color: const Color.fromRGBO(245, 245, 245, 1),
                      ),
                    ),
                    const SizedBox(height: 18),
                    SizedBox(
                      width: 430,
                      child: Text(
                        "The Legendary Titan Godzilla Returns To Face His Greatest "
                        "Challenge Yet - Three Ancient Super-Species Known As The Titans, "
                        "Awakened and Vying For Dominance. Only Godzilla can stand "
                        "Against Them, But To Restore Order And Save Humanity. He May "
                        "Need The Help Of Other Legendary Creatures, Like Mythical "
                        "Mothra And The Fiery Rodan. Prepare For A Spectacular Clash Of "
                        "Titans As The Fate Of The World Hangs In The Balance.",
                        style: GoogleFonts.roboto(
                          fontSize: 12.5,
                          height: 1.35,
                          color: const Color.fromRGBO(245, 245, 245, 0.85),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
