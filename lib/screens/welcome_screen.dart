import 'package:flutter/material.dart';
import 'car_rental_map_screen.dart';
import '../utils/responsive.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final rs = context.rs;
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(
                      height: constraints.maxHeight * 0.55,
                      child: Container(
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Color(0xFF1F1C2C), Color(0xFF928DAB)],
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                          ),
                        ),
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            Positioned(
                              top: rs.spacing(32),
                              right: rs.spacing(32),
                              child: Container(
                                width: rs.spacing(140),
                                height: rs.spacing(140),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.05),
                                  shape: BoxShape.circle,
                                ),
                              ),
                            ),
                            Positioned(
                              top: rs.spacing(120),
                              left: rs.spacing(24),
                              child: Container(
                                width: rs.spacing(70),
                                height: rs.spacing(70),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.08),
                                  borderRadius: BorderRadius.circular(16),
                                ),
                              ),
                            ),
                            Align(
                              alignment: Alignment.bottomLeft,
                              child: Padding(
                                padding: EdgeInsets.all(rs.spacing(24)),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'FlexPark',
                                      style: TextStyle(
                                        fontSize: rs.font(32),
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    SizedBox(height: rs.spacing(8)),
                                    const Text(
                                      'Cars · Parking · Freedom',
                                      style: TextStyle(color: Colors.white70),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: rs.spacing(32),
                        vertical: rs.vSpacing(32),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'List your Car.\nShare your parking\nspace.',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: rs.font(32),
                              fontWeight: FontWeight.bold,
                              height: 1.2,
                            ),
                          ),
                          SizedBox(height: rs.spacing(16)),
                          Text(
                            'Book curated cars nearby or monetise your unused parking spot with a few taps.',
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.8),
                              height: 1.4,
                            ),
                          ),
                          SizedBox(height: rs.vSpacing(32)),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: () {
                                Navigator.of(context).pushReplacement(
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        const CarRentalMapScreen(),
                                  ),
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.white,
                                foregroundColor: Colors.black,
                                padding: EdgeInsets.symmetric(
                                  vertical: rs.vSpacing(18),
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(
                                    rs.radius(30),
                                  ),
                                ),
                                elevation: 0,
                              ),
                              child: Text(
                                "Let's Go",
                                style: TextStyle(
                                  fontSize: rs.font(18),
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: rs.vSpacing(24)),
                          Center(
                            child: Container(
                              width: rs.spacing(120),
                              height: rs.spacing(4),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.3),
                                borderRadius: BorderRadius.circular(
                                  rs.radius(2),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
