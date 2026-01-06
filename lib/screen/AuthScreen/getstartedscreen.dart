import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class GetStartedScreen extends StatefulWidget {
  const GetStartedScreen({super.key});

  @override
  State<GetStartedScreen> createState() => _GetstartedscreenState();
}

class _GetstartedscreenState extends State<GetStartedScreen> {
  bool _didPrecache = false;

  static const _icons = [
    'assets/google.png',
    'assets/communication.png',
    'assets/apple.png',
  ];

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_didPrecache) {
      for (final path in _icons) {
        precacheImage(AssetImage(path), context);
      }
      _didPrecache = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // SizedBox(height: 110.h),
                SizedBox(height: 110.h.clamp(60, 140)),

                Text(
                  'Eventup',
                  style: GoogleFonts.merriweather(
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF7F51D4),
                  ),
                ),

                // SizedBox(height: 80.h)
                SizedBox(height: 80),

                Text(
                  "Let's Get Started",
                  style: GoogleFonts.merriweather(
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                    fontSize: 22,
                  ),
                ),

                SizedBox(height: 15.h),

                Text(
                  "Sign up or log in to see what's happening near you.",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.merriweather(
                    color: Colors.grey.shade500,
                    fontSize: 15,
                  ),
                ),

                SizedBox(height: 55.h),

                SizedBox(
                  width: 500,
                  height: 60,
                  child: ElevatedButton(
                    onPressed: () => {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF6656C0),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                    ),
                    child: Text(
                      'Get Started',
                      style: GoogleFonts.merriweather(
                        color: Colors.white,
                        fontSize: 18,
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 30.h),

                Row(
                  children: [
                    const Expanded(child: Divider(thickness: 1)),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8),
                      child: Text(
                        'Or sign in with',
                        style: GoogleFonts.merriweather(
                          color: Colors.grey.shade500,
                          fontSize: 14,
                        ),
                      ),
                    ),
                    const Expanded(child: Divider(thickness: 1)),
                  ],
                ),

                SizedBox(height: 50.h),

                /// Social Icons
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _SocialIcon(assetPath: 'assets/google.png', size: 15),
                    SizedBox(width: 20),
                    _SocialIcon(
                      assetPath: 'assets/communication.png',
                      size: 20,
                    ),
                    SizedBox(width: 20),
                    _SocialIcon(assetPath: 'assets/apple.png', size: 18),
                  ],
                ),

                SizedBox(height: 110.h),

                /// Signup link
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Don't have an account?",
                      style: GoogleFonts.merriweather(
                        fontSize: 15,
                        color: Colors.black,
                      ),
                    ),
                    TextButton(
                      onPressed: () {},
                      child: Text(
                        "Sign Up",
                        style: GoogleFonts.merriweather(
                          fontSize: 15,
                          color: const Color(0xFF6656C0),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SocialIcon extends StatelessWidget {
  final String assetPath;
  final double size;

  const _SocialIcon({required this.assetPath, required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(2),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(width: 1, color: Colors.grey.shade300),
      ),
      child: CircleAvatar(
        radius: 25,
        backgroundColor: Colors.grey.shade100,
        child: ClipOval(
          child: Image.asset(
            assetPath,
            width: size,
            height: size,
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }
}
