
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
    //checks the screen width to adjust the layout
    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = screenWidth >= 800;

    return Scaffold(
      backgroundColor: cream,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //Header
              Container(
                width: double.infinity,
                color: const Color.fromARGB(255, 37, 37, 37),
                padding: EdgeInsets.symmetric(
                  horizontal: isDesktop ? 60 : 24,
                  vertical: isDesktop ? 30 : 24,
                ),
                child: SizedBox(
                  width: double.infinity,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'AKARI',
                        style: TextStyle(
                          color: cream,
                          fontSize: isDesktop ? 38 : 30,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 4,
                        ),
                      ),
                      Text(
                        'HOTEL & RETREAT',
                        style: TextStyle(
                          color: beige,
                          fontSize: isDesktop ? 12 : 10,
                          letterSpacing: 3,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              //Main welcome image with text displayed over it
              Container(
                height: isDesktop ? 520 : 380,
                width: double.infinity,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(
                      'assets/images/hotels-with-history-japan_3.jpg',
                    ),
                    fit: BoxFit.cover,
                  ),
                ),

                //Dark gradient so the white text is easier to read
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: isDesktop ? 80 : 24,
                    vertical: isDesktop ? 55 : 30,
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
                  child: Align(
                    alignment: Alignment.bottomLeft,
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 1400),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'WELCOME TO AKARI!',
                            style: TextStyle(
                              color: cream,
                              fontSize: isDesktop ? 15 : 12,
                              letterSpacing: 2,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'An authentic place\nto unwind.',
                            style: TextStyle(
                              color: cream,
                              fontSize: isDesktop ? 54 : 36,
                              fontWeight: FontWeight.w600,
                              height: 1.2,
                            ),
                          ),
                          const SizedBox(height: 15),
                          ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 550),
                            child: Text(
                              'Step away from the everyday and enjoy a slower pace. Relax, explore and make yourself at home during your stay with us.',
                              style: TextStyle(
                                color: cream,
                                fontSize: isDesktop ? 16 : 14,
                                height: 1.6,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),

              SizedBox(height: isDesktop ? 65 : 35),

              //Rooms section
              Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1400),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: isDesktop ? 60 : 24,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'ROOMS & SUITES',
                          style: TextStyle(
                            color: warmBrown,
                            fontSize: isDesktop ? 28 : 22,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1,
                          ),
                        ),

                        SizedBox(height: isDesktop ? 25 : 18),

                        //Side by side on desktop, stacked on mobile
                        if (isDesktop)
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Expanded(
                                flex: 6,
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(16),
                                  child: Image.asset(
                                    'assets/images/enishi-akita-inu-kakunodate-3.jpg',
                                    height: 350,
                                    width: double.infinity,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 45),
                              const Expanded(
                                flex: 4,
                                child: Text(
                                  'Discover a peaceful space designed for rest and relaxation. Enjoy cosy interiors, comfortable beds and thoughtful touches that make every stay feel special. Whether you are visiting for a short break or a longer escape, find your perfect home away from home.',
                                  style: TextStyle(
                                    color: warmBrown,
                                    fontSize: 17,
                                    height: 1.8,
                                  ),
                                ),
                              ),
                            ],
                          )
                        else
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(16),
                                child: Image.asset(
                                  'assets/images/enishi-akita-inu-kakunodate-3.jpg',
                                  height: 220,
                                  width: double.infinity,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              const SizedBox(height: 18),
                              const Text(
                                'Discover a peaceful space designed for rest and relaxation. Enjoy cosy interiors, comfortable beds and thoughtful touches that make every stay feel special. Whether you are visiting for a short break or a longer escape, find your perfect home away from home.',
                                style: TextStyle(
                                  color: warmBrown,
                                  fontSize: 14,
                                  height: 1.5,
                                ),
                              ),
                            ],
                          ),
                      ],
                    ),
                  ),
                ),
              ),

              SizedBox(height: isDesktop ? 65 : 35),
            ],
          ),
        ),
      ),
    );
  }
}
