
import 'package:material_ui/material_ui.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  //Colours used throughout the home page
  static const Color mossGreen = Color(0xFF5D7243);
  static const Color warmBrown = Color(0xFF704936);
  static const Color beige = Color(0xFFE8DCC7);
  static const Color cream = Color(0xFFF5EFE4);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cream,
      body: SafeArea(
        //allows the page to scroll if the screen is too small
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //Header
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                color: const Color.fromARGB(255, 37, 37, 37),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'AKARI',
                      style: TextStyle(
                        color: cream,
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 4,
                      ),
                    ),
                    const Text(
                      'HOTEL & RETREAT',
                      style: TextStyle(
                        color: beige,
                        fontSize: 10,
                        letterSpacing: 3,
                      ),
                    ),
                  ],
                ),
              ),

              //Main welcome image with text displayed over it
              Container(
                height: 380,
                width: double.infinity,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(
                      'assets/images/hotels-with-history-japan_3.jpg',
                    ),
                    fit: BoxFit.cover,
                  ),
                ),

                // dark gradient so the white text is easier to read
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 30,
                  ),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.black.withValues(alpha: 0.15),
                        Colors.black.withValues(alpha: 0.7),
                      ],
                    ),
                  ),
                  child: const Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'WELCOME TO AKARI!',
                        style: TextStyle(
                          color: cream,
                          fontSize: 12,
                          letterSpacing: 2,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        'An authentic place\nto unwind.',
                        style: TextStyle(
                          color: cream,
                          fontSize: 36,
                          fontWeight: FontWeight.w600,
                          height: 1.2,
                        ),
                      ),
                      SizedBox(height: 12),
                      Text(
                        'Step away from the everyday and enjoy a slower pace. Relax, explore and make yourself at home during your stay with us.',
                        style: TextStyle(
                          color: cream,
                          fontSize: 14,
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 35),

              // Rooms section
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: Text(
                  'ROOMS & SUITES',
                  style: TextStyle(
                    color: warmBrown,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                  ),
                ),
              ),
              const SizedBox(height: 18),

              //Image showing the hotel's rooms
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.asset(
                    'assets/images/enishi-akita-inu-kakunodate-3.jpg',
                    height: 220,
                    width: double.infinity,
                    fit: BoxFit.cover, 
                  ),
                ),
              ),

              const SizedBox(height: 18),

              // short description of the rooms and what guests can expect
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: Text(
                  'Discover a peaceful space designed for rest and relaxation. Enjoy cosy interiors, comfortable beds and thoughtful touches that make every stay feel special. Whether you are visiting for a short break or a longer escape, find your perfect home away from home.',
                  style: TextStyle(
                    color: warmBrown,
                    fontSize: 14,
                    height: 1.5,
                  ),
                ),
              ),
              const SizedBox(height: 35),
            ],
          ),
        ),
      ),
    );
  }
}
