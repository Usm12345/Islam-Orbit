import 'package:flutter/material.dart';
import 'dart:async';
import 'package:google_fonts/google_fonts.dart';
import 'surah_detail_page.dart';
import 'sahih_bukhari_page.dart';
import 'sahih_muslim_page.dart';
import 'sunan_nisai_page.dart';
import 'abu_dawood_page.dart';
import 'tirmidhi_page.dart';
import 'ibn_majah_page.dart';
import 'chat_screen.dart';
import 'auth_service.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:geolocator/geolocator.dart';
import 'package:intl/intl.dart';
import 'dart:math' as math;
import 'package:flutter_compass/flutter_compass.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'admin_panel.dart';
import 'package:audioplayers/audioplayers.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 5), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => IntroScreen1()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    // Get screen size
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Container(
        width: screenWidth,
        height: screenHeight,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment(0.50, -0.00),
            end: Alignment(0.50, 1.00),
            colors: [Color(0xFFC86C99), Color(0xFFF8C6CA)],
          ),
        ),
        child: Stack(
          children: [
            // App Title
            Positioned(
              left: screenWidth * 0.15, // Centered horizontally
              top: screenHeight * 0.4, // 40% from the top
              child: SizedBox(
                width: screenWidth * 0.7,
                child: const Text(
                  'ISLAM ORBIT',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 32,
                    fontFamily: 'Lexend',
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ),

            // Logo
            Positioned(
              left: screenWidth * 0.35,
              top: screenHeight * 0.15,
              child: Container(
                width: screenWidth * 0.3,
                height: screenHeight * 0.15,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage("assets/logo (3).png"),
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),

            // "Next" Button
            Positioned(
              left: screenWidth * 0.3,
              top: screenHeight * 0.65,
              child: Container(
                width: screenWidth * 0.4,
                height: screenHeight * 0.06,
                decoration: ShapeDecoration(
                  color: Colors.transparent,
                  shape: RoundedRectangleBorder(
                    side: const BorderSide(width: 2, color: Colors.white),
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: const Center(
                  child: Text(
                    'Next',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 27,
                      fontFamily: 'League Spartan',
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ),
            ),

            // Background Image at the Bottom
            Positioned(
              left: 0,
              bottom: 0,
              child: Container(
                width: screenWidth,
                height: screenHeight * 0.35,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage("assets/mosque (1).png"),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),

            // Stars at the Top
            Positioned(
              left: 0,
              top: -20,
              child: Container(
                width: screenWidth,
                height: screenHeight * 0.2,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage("assets/Stars.png"),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class IntroScreen1 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final Size screenSize = MediaQuery.of(context).size;
    final double screenWidth = screenSize.width;
    final double screenHeight = screenSize.height;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Stack(
          children: [
            // Quran Background
            Positioned(
              left: screenWidth * 0.15,
              top: screenHeight * 0.15,
              child: Container(
                width: screenWidth * 0.7,
                height: screenHeight * 0.3,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage("assets/qur_back.png"),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            // Quran Image
            Positioned(
              left: screenWidth * 0.27,
              top: screenHeight * 0.22,
              child: Container(
                width: screenWidth * 0.45,
                height: screenHeight * 0.15,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage("assets/quran.png"),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            // Welcome Text
            Positioned(
              left: screenWidth * 0.1,
              top: screenHeight * 0.55,
              child: SizedBox(
                width: screenWidth * 0.8,
                child: Text(
                  'Welcome to Our App',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Color(0xFFFF0F84),
                    fontSize: screenWidth * 0.06,
                    fontFamily: 'League Spartan',
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ),
            // Subtitle
            Positioned(
              left: screenWidth * 0.1,
              top: screenHeight * 0.62,
              child: SizedBox(
                width: screenWidth * 0.8,
                child: Text(
                  'Your Companion for Guidance from the Quran and Sunnah',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Color(0xFFFF0F84),
                    fontSize: screenWidth * 0.04,
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ),
            // Indicator Dots
            Positioned(
              top: screenHeight * 0.72,
              left: screenWidth * 0.4,
              child: Row(
                children: [
                  _buildIndicatorDot(active: true),
                  SizedBox(width: screenWidth * 0.02),
                  _buildIndicatorDot(active: false),
                  SizedBox(width: screenWidth * 0.02),
                  _buildIndicatorDot(active: false),
                  SizedBox(width: screenWidth * 0.02),
                  _buildIndicatorDot(active: false),
                ],
              ),
            ),
            // Next Button (Navigates to IntroScreen2)
            Positioned(
              bottom: screenHeight * 0.1,
              left: screenWidth * 0.2,
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => IntroScreen2()),
                  );
                },
                child: Container(
                  width: screenWidth * 0.6,
                  height: screenHeight * 0.05,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(21),
                    border: Border.all(color: Color(0xFFFF0F84), width: 1),
                  ),
                  child: Center(
                    child: Text(
                      'Next',
                      style: TextStyle(
                        color: Color(0xFFFF0F84),
                        fontSize: screenWidth * 0.06,
                        fontFamily: 'League Spartan',
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            // Skip Button
            Positioned(
              top: screenHeight * 0.02,
              right: screenWidth * 0.05,
              child: GestureDetector(
                onTap: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => Loginscreen()),
                  );
                },
                child: Text(
                  'Skip',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: screenWidth * 0.04,
                    fontFamily: 'League Spartan',
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIndicatorDot({required bool active}) {
    return Container(
      width: 12,
      height: 12,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: active ? Color(0xFFFF0F84) : Color(0xFF969393),
      ),
    );
  }
}
class IntroScreen2 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final Size screenSize = MediaQuery.of(context).size;
    final double screenWidth = screenSize.width;
    final double screenHeight = screenSize.height;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Stack(
          children: [
            // Quran Background Image
            Positioned(
              left: screenWidth * 0.1,
              top: screenHeight * 0.2,
              child: Container(
                width: screenWidth * 0.8,
                height: screenHeight * 0.3,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage("assets/surahsindex.png"),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),

            // Welcome Text
            Positioned(
              left: screenWidth * 0.1,
              top: screenHeight * 0.55,
              child: SizedBox(
                width: screenWidth * 0.8,
                child: Text(
                  'Surah / Parah Index',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Color(0xFFFF0F84),
                    fontSize: screenWidth * 0.08,
                    fontFamily: 'League Spartan',
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ),

            // Subtitle
            Positioned(
              left: screenWidth * 0.1,
              top: screenHeight * 0.62,
              child: SizedBox(
                width: screenWidth * 0.8,
                child: Text(
                  '"Explore the Quran with Ease: Find Surahs and Parahs at Your Fingertips"',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Color(0xFFFF0F84),
                    fontSize: screenWidth * 0.04,
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ),

            // Indicator Dots
            Positioned(
              top: screenHeight * 0.72,
              left: screenWidth * 0.4,
              child: Row(
                children: [
                  _buildIndicatorDot(active: false),
                  SizedBox(width: screenWidth * 0.02),
                  _buildIndicatorDot(active: true),
                  SizedBox(width: screenWidth * 0.02),
                  _buildIndicatorDot(active: false),
                  SizedBox(width: screenWidth * 0.02),
                  _buildIndicatorDot(active: false),
                ],
              ),
            ),

            // Next Button
            Positioned(
              bottom: screenHeight * 0.1,
              left: screenWidth * 0.2,
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => IntroScreen3()),
                  );
                },
                child: Container(
                  width: screenWidth * 0.6,
                  height: screenHeight * 0.05,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(21),
                    border: Border.all(color: Color(0xFFFF0F84), width: 1),
                  ),
                  child: Center(
                    child: Text(
                      'Next',
                      style: TextStyle(
                        color: Color(0xFFFF0F84),
                        fontSize: screenWidth * 0.06,
                        fontFamily: 'League Spartan',
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                ),
              ),
            ),

            // Skip Button
            Positioned(
              top: screenHeight * 0.02,
              right: screenWidth * 0.05,
              child: GestureDetector(
                onTap: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => Loginscreen()),
                  );
                },
                child: Text(
                  'Skip',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: screenWidth * 0.04,
                    fontFamily: 'League Spartan',
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIndicatorDot({required bool active}) {
    return Container(
      width: 12,
      height: 12,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: active ? Color(0xFFFF0F84) : Color(0xFF969393),
      ),
    );
  }
}
class IntroScreen3 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final Size screenSize = MediaQuery.of(context).size;
    final double screenWidth = screenSize.width;
    final double screenHeight = screenSize.height;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Stack(
          children: [
            // Quran Background Image
            Positioned(
              left: screenWidth * 0.1,
              top: screenHeight * 0.1,
              child: Container(
                width: screenWidth * 0.8,
                height: screenHeight * 0.4,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage("assets/pink.png"),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),

            // Welcome Text
            Positioned(
              left: screenWidth * 0.1,
              top: screenHeight * 0.55,
              child: SizedBox(
                width: screenWidth * 0.8,
                child: Text(
                  'Audio Recitation',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Color(0xFFFF0F84),
                    fontSize: screenWidth * 0.08,
                    fontFamily: 'League Spartan',
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ),

            // Subtitle
            Positioned(
              left: screenWidth * 0.1,
              top: screenHeight * 0.62,
              child: SizedBox(
                width: screenWidth * 0.8,
                child: Text(
                  '"Listen to the Divine Words: High-Quality Audio Recitations by Renowned Qaris"',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Color(0xFFFF0F84),
                    fontSize: screenWidth * 0.04,
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ),

            // Indicator Dots
            Positioned(
              top: screenHeight * 0.72,
              left: screenWidth * 0.4,
              child: Row(
                children: [
                  _buildIndicatorDot(active: false),
                  SizedBox(width: screenWidth * 0.02),
                  _buildIndicatorDot(active: false),
                  SizedBox(width: screenWidth * 0.02),
                  _buildIndicatorDot(active: true),
                  SizedBox(width: screenWidth * 0.02),
                  _buildIndicatorDot(active: false),
                ],
              ),
            ),

            // Next Button
            Positioned(
              bottom: screenHeight * 0.1,
              left: screenWidth * 0.2,
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => IntroScreen4()),
                  );
                },
                child: Container(
                  width: screenWidth * 0.6,
                  height: screenHeight * 0.05,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(21),
                    border: Border.all(color: Color(0xFFFF0F84), width: 1),
                  ),
                  child: Center(
                    child: Text(
                      'Next',
                      style: TextStyle(
                        color: Color(0xFFFF0F84),
                        fontSize: screenWidth * 0.06,
                        fontFamily: 'League Spartan',
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                ),
              ),
            ),

            // Skip Button
            Positioned(
              top: screenHeight * 0.02,
              right: screenWidth * 0.05,
              child: GestureDetector(
                onTap: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => Loginscreen()),
                  );
                },
                child: Text(
                  'Skip',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: screenWidth * 0.04,
                    fontFamily: 'League Spartan',
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIndicatorDot({required bool active}) {
    return Container(
      width: 12,
      height: 12,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: active ? Color(0xFFFF0F84) : Color(0xFF969393),
      ),
    );
  }
}
class IntroScreen4 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final Size screenSize = MediaQuery.of(context).size;
    final double screenWidth = screenSize.width;
    final double screenHeight = screenSize.height;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Stack(
          children: [
            // Quran Background Image
            Positioned(
              left: screenWidth * 0.1,
              top: screenHeight * 0.1,
              child: Container(
                width: screenWidth * 0.8,
                height: screenHeight * 0.4,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage("assets/4pgg.png"),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),

            // Welcome Text
            Positioned(
              left: screenWidth * 0.1,
              top: screenHeight * 0.55,
              child: SizedBox(
                width: screenWidth * 0.8,
                child: Text(
                  'Prayer Timings',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Color(0xFFFF0F84),
                    fontSize: screenWidth * 0.08,
                    fontFamily: 'League Spartan',
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ),

            // Subtitle
            Positioned(
              left: screenWidth * 0.1,
              top: screenHeight * 0.62,
              child: SizedBox(
                width: screenWidth * 0.8,
                child: Text(
                  '"Stay Connected to Your Salah: Accurate Prayer Timings Tailored to Your Location"',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Color(0xFFFF0F84),
                    fontSize: screenWidth * 0.04,
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ),

            // Indicator Dots
            Positioned(
              top: screenHeight * 0.72,
              left: screenWidth * 0.4,
              child: Row(
                children: [
                  _buildIndicatorDot(active: false),
                  SizedBox(width: screenWidth * 0.02),
                  _buildIndicatorDot(active: false),
                  SizedBox(width: screenWidth * 0.02),
                  _buildIndicatorDot(active: false),
                  SizedBox(width: screenWidth * 0.02),
                  _buildIndicatorDot(active: true),
                ],
              ),
            ),

            // Next Button
            Positioned(
              bottom: screenHeight * 0.1,
              left: screenWidth * 0.2,
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Loginscreen()),
                  );
                },
                child: Container(
                  width: screenWidth * 0.6,
                  height: screenHeight * 0.05,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(21),
                    border: Border.all(color: Color(0xFFFF0F84), width: 1),
                  ),
                  child: Center(
                    child: Text(
                      'Next',
                      style: TextStyle(
                        color: Color(0xFFFF0F84),
                        fontSize: screenWidth * 0.06,
                        fontFamily: 'League Spartan',
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                ),
              ),
            ),

            // Skip Button
            Positioned(
              top: screenHeight * 0.02,
              right: screenWidth * 0.05,
              child: GestureDetector(
                onTap: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => Loginscreen()),
                  );
                },
                child: Text(
                  'Skip',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: screenWidth * 0.04,
                    fontFamily: 'League Spartan',
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIndicatorDot({required bool active}) {
    return Container(
      width: 12,
      height: 12,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: active ? Color(0xFFFF0F84) : Color(0xFF969393),
      ),
    );
  }
}

class Loginscreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<Loginscreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.pink.shade300,
      ),
    );
  }

  Future<void> loginWithEmail() async {
    final email = "${emailController.text.trim()}@example.com";
    final password = passwordController.text.trim();

    if (emailController.text.isEmpty || password.isEmpty) {
      _showMessage("Please fill all fields.");
      return;
    }

    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      _showMessage("Login successful!");

      if (email == "admin@example.com" && password == "admin") {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => AdminPanel()),
        );
      }else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => MainScreen()),
        );
      }
    } on FirebaseAuthException catch (e) {
      String error = "Login failed.";
      if (e.code == 'user-not-found') {
        error = "User not found.";
      } else if (e.code == 'wrong-password') {
        error = "Incorrect password.";
      }
      _showMessage(error);
    } catch (e) {
      _showMessage("An unexpected error occurred.");
    }
  }

  Future<void> signInWithGoogle() async {
    try {
      final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();
      if (googleUser == null) {
        _showMessage('Google sign-in was cancelled.');
        return;
      }

      final GoogleSignInAuthentication googleAuth = await googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      await FirebaseAuth.instance.signInWithCredential(credential);

      final user = FirebaseAuth.instance.currentUser;

      // Save user data to Firestore
      await FirebaseFirestore.instance.collection('users').doc(user!.email).set({
        'email': user.email,
        'displayName': user.displayName,
        'photoURL': user.photoURL,
        'createdAt': Timestamp.now(),
        'method': 'google',
      });

      _showMessage("Signed in with Google!");

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => MainScreen()),
      );
    } catch (e) {
      _showMessage("Google sign-in failed.");
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Container(
        width: screenWidth,
        height: screenHeight,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment(0.5, 0),
            end: Alignment(0.5, 1.0),
            colors: [Color(0xFFC86C99), Color(0xFFF8C6CA)],
          ),
        ),
        child: Stack(
          children: [
            // Logo
            Positioned(
              left: screenWidth * 0.05,
              top: screenHeight * 0.02,
              child: Container(
                width: screenWidth * 0.2,
                height: screenHeight * 0.1,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage("assets/logo (3).png"),
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),

            // Welcome Text
            Positioned(
              left: screenWidth * 0.15,
              top: screenHeight * 0.2,
              child: SizedBox(
                width: screenWidth * 0.7,
                child: const Text(
                  'Welcome Back',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 36,
                    fontFamily: 'Lexend',
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ),

            // Username Field
            Positioned(
              left: screenWidth * 0.1,
              top: screenHeight * 0.35,
              child: SizedBox(
                width: screenWidth * 0.8,
                child: TextField(
                  controller: emailController,
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: 'Enter your Username',
                    hintStyle: const TextStyle(color: Colors.white),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Colors.white, width: 2),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Colors.white, width: 2),
                    ),
                  ),
                ),
              ),
            ),

            // Password Field
            Positioned(
              left: screenWidth * 0.1,
              top: screenHeight * 0.43,
              child: SizedBox(
                width: screenWidth * 0.8,
                child: TextField(
                  controller: passwordController,
                  obscureText: true,
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: 'Enter your Password',
                    hintStyle: const TextStyle(color: Colors.white),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Colors.white, width: 2),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Colors.white, width: 2),
                    ),
                  ),
                ),
              ),
            ),

            // Login Button
            Positioned(
              left: screenWidth * 0.3,
              top: screenHeight * 0.54,
              child: GestureDetector(
                onTap: loginWithEmail,
                child: Container(
                  width: screenWidth * 0.4,
                  height: screenHeight * 0.06,
                  decoration: ShapeDecoration(
                    color: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: const Center(
                    child: Text(
                      'Login',
                      style: TextStyle(
                        color: Color(0xFFC86C99),
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ),

            // Or Text
            Positioned(
              left: screenWidth * 0.47,
              top: screenHeight * 0.62,
              child: const Text(
                'Or',
                style: TextStyle(color: Colors.white, fontSize: 18),
              ),
            ),

            // Google Sign-In Button
            Positioned(
              left: screenWidth * 0.2,
              top: screenHeight * 0.67,
              child: GestureDetector(
                onTap: signInWithGoogle,
                child: Container(
                  width: screenWidth * 0.6,
                  height: screenHeight * 0.06,
                  decoration: ShapeDecoration(
                    color: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(width: 10),
                      Text(
                        'Sign in with Google',
                        style: TextStyle(
                          color: Color(0xFFC86C99),
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Background Image
            Positioned(
              left: 0,
              bottom: 0,
              child: Container(
                width: screenWidth,
                height: screenHeight * 0.35,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage("assets/mosque (1).png"),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),

            // Stars
            Positioned(
              left: 0,
              top: -20,
              child: Container(
                width: screenWidth,
                height: screenHeight * 0.2,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage("assets/Stars.png"),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),

            // Register Redirect
            Positioned(
              left: screenWidth * 0.25,
              bottom: screenHeight * 0.03,
              child: Row(
                children: [
                  const Text(
                    "Don't have an account? ",
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => RegisterScreen()),
                      );
                    },
                    child: const Text(
                      "Register",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        decoration: TextDecoration.underline,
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
  }
}

class RegisterScreen extends StatefulWidget {
  @override
  _RegisterScreenState createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();

  void _registerUser() async {
    String username = _usernameController.text.trim();
    String password = _passwordController.text;
    String confirmPassword = _confirmPasswordController.text;

    if (username.isEmpty || password.isEmpty || confirmPassword.isEmpty) {
      _showMessage("Please fill all fields.");
    } else if (password != confirmPassword) {
      _showMessage("Passwords do not match.");
    } else {
      try {
        // Use email instead of just username for Firebase Auth
        final email = "$username@example.com"; // Firebase needs an email
        await FirebaseAuth.instance.createUserWithEmailAndPassword(
          email: email,
          password: password,
        );
        // Save to Firestore before navigating
        await FirebaseFirestore.instance.collection('users').doc(email).set({
          'email': email,
          'password': password,
          'createdAt': Timestamp.now(),
          'method': 'manual',
        });
        _showMessage("Registration successful!");
        Future.delayed(Duration(seconds: 1), () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => Loginscreen()),
          );
        });
        await FirebaseFirestore.instance.collection('users').doc(email).set({
          'email': email,
          'password': password,
          'createdAt': Timestamp.now(),
        });
      } on FirebaseAuthException catch (e) {
        String error = "Registration failed.";
        if (e.code == 'email-already-in-use') {
          error = "Username already exists.";
        } else if (e.code == 'weak-password') {
          error = "Password should be at least 6 characters.";
        }
        _showMessage(error);
      } catch (e) {
        _showMessage("An error occurred.");
      }
    }
  }
  Future<void> _signInWithGoogle() async {
    try {
      final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();
      if (googleUser == null) {
        _showMessage('Google sign-in was cancelled.');
        return;
      }

      final GoogleSignInAuthentication googleAuth = await googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      await FirebaseAuth.instance.signInWithCredential(credential);

      _showMessage("Signed in with Google!");
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => Loginscreen()), // Or HomeScreen
      );
    } on FirebaseAuthException catch (e) {
      _showMessage("Google sign-in failed: ${e.message}");
    } catch (e) {
      _showMessage("An error occurred during Google sign-in.");
    }
    final user = FirebaseAuth.instance.currentUser;

    if (user != null) {
      await FirebaseFirestore.instance.collection('users').doc(user.email).set({
        'email': user.email,
        'displayName': user.displayName,
        'photoURL': user.photoURL,
        'createdAt': Timestamp.now(),
        'method': 'google',
      });
    }
  }
  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(message),
      backgroundColor: Colors.pink.shade300,
    ));
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Container(
        width: screenWidth,
        height: screenHeight,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment(0.50, -0.00),
            end: Alignment(0.50, 1.00),
            colors: [Color(0xFFC86C99), Color(0xFFF8C6CA)],
          ),
        ),
        child: Stack(
          children: [
            // Logo
            Positioned(
              left: screenWidth * 0.05,
              top: screenHeight * 0.02,
              child: Container(
                width: screenWidth * 0.2,
                height: screenHeight * 0.1,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage("assets/logo (3).png"),
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),

            // Title
            Positioned(
              left: screenWidth * 0.15,
              top: screenHeight * 0.2,
              child: SizedBox(
                width: screenWidth * 0.7,
                child: const Text(
                  'Join Us Today',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 36,
                    fontFamily: 'Lexend',
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ),

            // Username Field
            Positioned(
              left: screenWidth * 0.1,
              top: screenHeight * 0.35,
              child: SizedBox(
                width: screenWidth * 0.8,
                child: TextField(
                  controller: _usernameController,
                  style: TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: 'Enter your Username',
                    hintStyle: TextStyle(color: Colors.white),
                    enabledBorder: _border(),
                    focusedBorder: _border(),
                  ),
                ),
              ),
            ),

            // Password Field
            Positioned(
              left: screenWidth * 0.1,
              top: screenHeight * 0.43,
              child: SizedBox(
                width: screenWidth * 0.8,
                child: TextField(
                  controller: _passwordController,
                  obscureText: true,
                  style: TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: 'Enter your Password',
                    hintStyle: TextStyle(color: Colors.white),
                    enabledBorder: _border(),
                    focusedBorder: _border(),
                  ),
                ),
              ),
            ),

            // Confirm Password Field
            Positioned(
              left: screenWidth * 0.1,
              top: screenHeight * 0.51,
              child: SizedBox(
                width: screenWidth * 0.8,
                child: TextField(
                  controller: _confirmPasswordController,
                  obscureText: true,
                  style: TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: 'Confirm your Password',
                    hintStyle: TextStyle(color: Colors.white),
                    enabledBorder: _border(),
                    focusedBorder: _border(),
                  ),
                ),
              ),
            ),

            // Register Button
            Positioned(
              left: screenWidth * 0.3,
              top: screenHeight * 0.60,
              child: GestureDetector(
                onTap: _registerUser,
                child: Container(
                  width: screenWidth * 0.4,
                  height: screenHeight * 0.06,
                  decoration: _buttonStyle(),
                  child: const Center(
                    child: Text(
                      'Register',
                      style: TextStyle(
                        color: Color(0xFFC86C99),
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ),

            // OR text
            Positioned(
              left: screenWidth * 0.47,
              top: screenHeight * 0.68,
              child: const Text('Or', style: TextStyle(color: Colors.white, fontSize: 18)),
            ),

            // Google Sign-In Button
            Positioned(
              left: screenWidth * 0.2,
              top: screenHeight * 0.72,
              child: GestureDetector(
                onTap: _signInWithGoogle,
                child: Container(
                  width: screenWidth * 0.6,
                  height: screenHeight * 0.06,
                  decoration: _buttonStyle(),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(width: 10),
                      Text(
                        'Sign in with Google',
                        style: TextStyle(
                          color: Color(0xFFC86C99),
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Bottom Image
            Positioned(
              left: 0,
              bottom: 0,
              child: Container(
                width: screenWidth,
                height: screenHeight * 0.35,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage("assets/mosque (1).png"),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),

            // Stars
            Positioned(
              left: 0,
              top: -20,
              child: Container(
                width: screenWidth,
                height: screenHeight * 0.2,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage("assets/Stars.png"),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),

            // Already have account?
            Positioned(
              left: screenWidth * 0.25,
              bottom: screenHeight * 0.05,
              child: Row(
                children: [
                  const Text(
                    "Already have an account? ",
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => Loginscreen()),
                      );
                    },
                    child: const Text(
                      "Login",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        decoration: TextDecoration.underline,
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
  }

  OutlineInputBorder _border() => OutlineInputBorder(
    borderRadius: BorderRadius.circular(12),
    borderSide: BorderSide(color: Colors.white, width: 2),
  );

  ShapeDecoration _buttonStyle() => ShapeDecoration(
    color: Colors.white,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
  );
}

class MainScreen extends StatefulWidget {
  @override
  _MainScreenState createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> with SingleTickerProviderStateMixin {
  final user = FirebaseAuth.instance.currentUser;
  String hijriDate = "Loading...";
  String gregorianDate = "Loading...";
  String upcomingPrayer = "Maghrib"; // You can make this smarter
  String prayerTime = "Loading...";
  double birdX = 0.2; // Initial X position of the lead bird
  double birdY = 0.1; // Initial Y position of the lead bird

  int _selectedIndex = 0; // <-- Add this line
  bool isSidebarOpen = false;
  late AnimationController _controller;
  late Animation<Offset> _slideAnimation;
  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: Duration(milliseconds: 300));
    _slideAnimation = Tween<Offset>(begin: Offset(-1.0, 0), end: Offset(0, 0)).animate(_controller);
    startBirdAnimation();
    getLocationAndFetchData();
  }
  Future<void> getLocationAndFetchData() async {
    bool serviceEnabled;
    LocationPermission permission;

    // Check location services
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      setState(() {
        hijriDate = "Location disabled";
        return;
      });
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        setState(() {
          hijriDate = "Permission denied";
          return;
        });
      }
    }

    if (permission == LocationPermission.deniedForever) {
      setState(() {
        hijriDate = "Permission denied forever";
        return;
      });
    }

    final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);

    fetchDateAndPrayerTime(position.latitude, position.longitude);
  }

  Future<void> fetchDateAndPrayerTime(double lat, double lon) async {
    final now = DateTime.now();
    final url =
        'https://api.aladhan.com/v1/timings/${now.millisecondsSinceEpoch ~/ 1000}?latitude=$lat&longitude=$lon&method=2';

    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final timings = data['data']['timings'];
        final date = data['data']['date'];

        final prayerOrder = [
          'Fajr',
          'Dhuhr',
          'Asr',
          'Maghrib',
          'Isha',
        ];

        DateTime? nextPrayerTime;
        String? nextPrayerName;

        for (var prayer in prayerOrder) {
          final timeStr = timings[prayer]; // e.g. "18:23"
          final parsedTime = DateFormat("HH:mm").parse(timeStr, true);
          final todayTime = DateTime(now.year, now.month, now.day, parsedTime.hour, parsedTime.minute);

          if (todayTime.isAfter(now)) {
            nextPrayerTime = todayTime;
            nextPrayerName = prayer;
            break;
          }
        }

        // If all passed, set tomorrow's Fajr
        if (nextPrayerTime == null) {
          nextPrayerName = 'Fajr';
          final timeStr = timings['Fajr'];
          final parsedTime = DateFormat("HH:mm").parse(timeStr, true);
          nextPrayerTime = DateTime(now.year, now.month, now.day + 1, parsedTime.hour, parsedTime.minute);
        }

        setState(() {
          hijriDate = "${date['hijri']['day']} ${date['hijri']['month']['en']}";
          gregorianDate = "${date['gregorian']['weekday']['en']}, ${date['gregorian']['date']}";
          upcomingPrayer = nextPrayerName!;
          prayerTime = DateFormat.jm().format(nextPrayerTime!);
        });
      } else {
        setState(() {
          hijriDate = "Error";
          gregorianDate = "Error";
          upcomingPrayer = "N/A";
          prayerTime = "N/A";
        });
      }
    } catch (e) {
      setState(() {
        hijriDate = "Error";
        gregorianDate = "Error";
        upcomingPrayer = "Error";
        prayerTime = "Error";
      });
    }
  }

  void startBirdAnimation() {
    Timer.periodic(Duration(milliseconds: 150), (timer) {
      setState(() {
        birdX += 0.02; // Move birds to the right
        birdY += (birdX % 0.05) * 0.02; // Slight up & down motion

        if (birdX > 1.1) {
          birdX = -0.1; // Reset to left once out of screen
        }
      });
    });
  }
  void _onItemTapped(int index) { // <-- Add this
    setState(() {
      _selectedIndex = index;
    });
  }
  void toggleSidebar() {
    setState(() {
      isSidebarOpen = !isSidebarOpen;
      isSidebarOpen ? _controller.forward() : _controller.reverse();
    });
  }
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.white,

      body: Stack(
        children: [ SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Bar with Background and Icons
            Stack(
              children: [
                Container(
                  height: screenHeight * 0.3,
                  width: screenWidth * 1.1,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.pink.shade300, Colors.pink.shade100],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                    image: DecorationImage(
                      image: AssetImage("assets/mosque (1).png"), // Adjust Image Path
                      fit: BoxFit.cover,
                      opacity: 0.3,
                    ),
                  ),
                ),

                // Birds in V-Formation
                AnimatedPositioned(
                  duration: Duration(milliseconds: 100),
                  left: birdX * screenWidth,
                  top: birdY * screenHeight,
                  child: Icon(Icons.arrow_drop_up, color: Colors.black, size: 14), // Lead Bird
                ),

                AnimatedPositioned(
                  duration: Duration(milliseconds: 110),
                  left: (birdX - 0.05) * screenWidth,
                  top: (birdY + 0.03) * screenHeight,
                  child: Icon(Icons.arrow_drop_up, color: Colors.black, size: 12), // Left Wing 1
                ),

                AnimatedPositioned(
                  duration: Duration(milliseconds: 110),
                  left: (birdX + 0.05) * screenWidth,
                  top: (birdY + 0.03) * screenHeight,
                  child: Icon(Icons.arrow_drop_up, color: Colors.black, size: 12), // Right Wing 1
                ),

                AnimatedPositioned(
                  duration: Duration(milliseconds: 120),
                  left: (birdX - 0.1) * screenWidth,
                  top: (birdY + 0.06) * screenHeight,
                  child: Icon(Icons.arrow_drop_up, color: Colors.black, size: 10), // Left Wing 2
                ),

                AnimatedPositioned(
                  duration: Duration(milliseconds: 120),
                  left: (birdX + 0.1) * screenWidth,
                  top: (birdY + 0.06) * screenHeight,
                  child: Icon(Icons.arrow_drop_up, color: Colors.black, size: 10), // Right Wing 2
                ),

                // UI Elements
                Positioned(
                  top: 40,
                  left: 15,
                  child: GestureDetector(
                    onTap: toggleSidebar,
                    child: Icon(Icons.menu, color: Colors.black, size: 28),
                  ),
                ),

                Positioned(
                  top: 40,
                  right: 15,
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => QiblaDirectionPage()),
                      );
                    },
                    child: Icon(Icons.explore, color: Colors.black, size: 28), // Qibla-like compass icon
                  ),
                ),
                Positioned(
                  top: 80,
                  left: 20,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(hijriDate, style: GoogleFonts.poppins(fontSize: 16, color: Colors.black)),
                      Text(gregorianDate, style: GoogleFonts.poppins(fontSize: 14, color: Colors.black54)),
                    ],
                  ),
                ),
                Positioned(
                  top: 80,
                  right: 20,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text("Upcoming", style: GoogleFonts.poppins(fontSize: 14, color: Colors.black54)),
                      Text(upcomingPrayer, style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black)),
                      Text(prayerTime, style: GoogleFonts.poppins(fontSize: 14, color: Colors.black54)),
                    ],
                  ),
                ),
              ],
            ),

            // Search Bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Search any topic....',
                  prefixIcon: Icon(Icons.search, color: Colors.black54),
                  suffixIcon: Icon(Icons.mic, color: Colors.black54),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide(color: Colors.black26),
                  ),
                ),
              ),
            ),

            // Namaz Tracker Section
            // Namaz Tracker Section
            NamazTracker(upcomingPrayer: upcomingPrayer),

            // Daily Tasks Section
            AmazingFactsSlider(),

            // ⭐ Add this new 5 icons section here
            IslamicEssentials(),


            // Categories Section
            CategoriesSection(),
          ],

        ),
      ),
      // Slide-in Sidebar

          SlideTransition(
            position: _slideAnimation,
            child: Container(
              width: screenWidth * 0.7,
              height: screenHeight,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color(0xFFFAD0C4), // Light pink
                    Color(0xFFFF9A9E), // Medium pink
                    Color(0xFFFF00C3), // Vibrant pink
                  ],
                ),
              ),
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 40),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Align(
                    alignment: Alignment.topRight,
                    child: IconButton(
                      icon: Icon(Icons.arrow_back_ios_new, color: Colors.white),
                      onPressed: () {
                        setState(() {
                          isSidebarOpen = false;
                          _controller.reverse();
                        });
                      },
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Welcome,',
                    style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 4),
                  Text(
                    user?.email?.split('@')[0] ?? 'User',
                    style: TextStyle(color: Colors.white70, fontSize: 18),
                  ),
                  Spacer(),
                  ListTile(
                    onTap: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => LogoutScreen()),
                      );
                    },
                    leading: Icon(Icons.logout, color: Colors.white),
                    title: Text('Logout', style: TextStyle(color: Colors.white)),
                  ),
                  SizedBox(height: 20),
                ],
              ),
            ),
          ),
      ]
      ),


      bottomNavigationBar: BottomNavBar(selectedIndex: 0),
    );

  }
}

class LogoutScreen extends StatefulWidget {
  @override
  _LogoutScreenState createState() => _LogoutScreenState();
}

class _LogoutScreenState extends State<LogoutScreen> {
  @override
  void initState() {
    super.initState();
    _logoutUser();
  }

  Future<void> _logoutUser() async {
    await FirebaseAuth.instance.signOut();
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => Loginscreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: CircularProgressIndicator(), // optional: shows while logging out
      ),
    );
  }
}
class IslamicEssentials extends StatefulWidget {
  @override
  _IslamicEssentialsState createState() => _IslamicEssentialsState();
}

class _IslamicEssentialsState extends State<IslamicEssentials> {
  int selectedIndex = 0; // default to QuranVerse
  Timer? _timer;

  final List<Map<String, dynamic>> essentials = [
    {'icon': Icons.menu_book_rounded, 'label': 'Quran Verse'},
    {'icon': Icons.book_rounded, 'label': 'Daily Hadith'},
    {'icon': Icons.calendar_today_rounded, 'label': 'Islamic Dates'},
    {'icon': Icons.pan_tool_rounded, 'label': 'Daily Dua'},
    {'icon': Icons.fingerprint_rounded, 'label': 'Daily Dhikr'},
  ];

  @override
  void initState() {
    super.initState();
    _startSlideshow();
  }

  void _startSlideshow() {
    _timer = Timer.periodic(Duration(seconds: 5), (timer) {
      setState(() {
        selectedIndex = (selectedIndex + 1) % essentials.length;
      });
    });
  }

  void _onIconTap(int index) {
    setState(() {
      selectedIndex = index;
    });
    _restartSlideshow();
  }

  void _restartSlideshow() {
    _timer?.cancel();
    _startSlideshow();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Buttons
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
          child: Container(
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: List.generate(essentials.length, (index) {
                return GestureDetector(
                  onTap: () => _onIconTap(index),
                  child: Column(
                    children: [
                      CircleAvatar(
                        backgroundColor: selectedIndex == index
                            ? Colors.purple.shade300
                            : Colors.purple.shade100,
                        child: Icon(
                          essentials[index]['icon'],
                          color: Colors.purple.shade700,
                          size: 28,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        essentials[index]['label'],
                        textAlign: TextAlign.center,
                        style: GoogleFonts.poppins(fontSize: 10),
                      ),
                    ],
                  ),
                );
              }),
            ),
          ),
        ),

        // Popup content
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
          child: _buildPopupWidget(selectedIndex),
        ),
      ],
    );
  }

  Widget _buildPopupWidget(int index) {
    switch (index) {
      case 0:
        return QuranVerse();
      case 1:
        return DailyHadith();
      case 2:
        return IslamicDates();
      case 3:
        return DailyDua();
      case 4:
        return DailyDhikr();
      default:
        return SizedBox.shrink();
    }
  }
}
// Namaz Tracker Widget
class NamazTracker extends StatelessWidget {
  final String upcomingPrayer;

  NamazTracker({required this.upcomingPrayer});

  @override
  Widget build(BuildContext context) {
    Map<String, bool> prayerStatus = {
      'Fajr': false,
      'Dhuhr': false,
      'Asr': false,
      'Maghrib': false,
      'Isha': false,
    };

    // Mark upcoming prayer as true
    if (prayerStatus.containsKey(upcomingPrayer)) {
      prayerStatus[upcomingPrayer] = true;
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      child: Container(
        padding: EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Namaz Tracker", style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                TrackerItem("Fajr", prayerStatus['Fajr']!),
                TrackerItem("Dhuhr", prayerStatus['Dhuhr']!),
                TrackerItem("Asr", prayerStatus['Asr']!),
                TrackerItem("Maghrib", prayerStatus['Maghrib']!),
                TrackerItem("Isha", prayerStatus['Isha']!),
              ],
            ),
          ],
        ),
      ),
    );
  }
}



// Individual Namaz Tracker Icon
class TrackerItem extends StatelessWidget {
  final String name;
  final bool isChecked;
  TrackerItem(this.name, this.isChecked);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(Icons.check_circle, color: isChecked ? Colors.purple : Colors.grey, size: 28),
        Text(name, style: GoogleFonts.poppins(fontSize: 14)),
      ],
    );
  }
}



class AmazingFactsSlider extends StatefulWidget {
  @override
  _AmazingFactsSliderState createState() => _AmazingFactsSliderState();
}

class _AmazingFactsSliderState extends State<AmazingFactsSlider> {
  final PageController _pageController = PageController(viewportFraction: 0.88);
  int _currentPage = 0;

  final List<String> facts = [
    "Islam is the second-largest religion in the world.",
    "The Quran has remained unchanged for over 1400 years.",
    "Prophet Muhammad (PBUH) was known as Al-Amin (The Trustworthy).",
    "Zamzam water has been flowing for thousands of years.",
    "The first university was founded by a Muslim woman in Morocco.",
    "The Quran mentions 25 Prophets by name.",
    "Muslims pray five times a day facing the Kaaba.",
    "Arabic is the language of the Quran.",
    "The crescent moon is a symbol often associated with Islam.",
    "Fasting during Ramadan is one of the Five Pillars of Islam."
  ];

  @override
  void initState() {
    super.initState();
    autoSlide();
  }

  void autoSlide() {
    Future.delayed(Duration(seconds: 5), () {
      if (_pageController.hasClients) {
        _currentPage = (_currentPage + 1) % facts.length;
        _pageController.animateToPage(
          _currentPage,
          duration: Duration(milliseconds: 500),
          curve: Curves.easeInOut,
        );
        autoSlide();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Header
        Container(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          margin: EdgeInsets.only(top: 20),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.pink.shade400, Colors.pink.shade200],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ),
            borderRadius: BorderRadius.circular(12),
            boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 6)],
          ),
          child: Row(
            children: [
              Icon(Icons.auto_awesome, color: Colors.white),
              SizedBox(width: 8),
              Text(
                "Amazing Facts About Islam",
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ),

        SizedBox(height: 15),

        // Slider
        Container(
          height: 130,
          child: PageView.builder(
            controller: _pageController,
            itemCount: facts.length,
            itemBuilder: (context, index) {
              return AnimatedContainer(
                duration: Duration(milliseconds: 400),
                margin: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.95),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.pink.shade100.withOpacity(0.5),
                      blurRadius: 10,
                      offset: Offset(2, 4),
                    ),
                  ],
                ),
                child: Center(
                  child: Text(
                    facts[index],
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: Colors.black87,
                      height: 1.4,
                    ),
                  ),
                ),
              );
            },
          ),
        ),

        // Dot Indicators
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(facts.length, (index) {
            return Container(
              margin: EdgeInsets.symmetric(horizontal: 3, vertical: 4),
              width: _currentPage == index ? 10 : 6,
              height: 6,
              decoration: BoxDecoration(
                color: _currentPage == index ? Colors.pink.shade400 : Colors.pink.shade100,
                borderRadius: BorderRadius.circular(12),
              ),
            );
          }),
        ),
      ],
    );
  }
}


// Quran Verse Section
class QuranVerse extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity, // FULL WIDTH
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.purple.shade50,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Quran Verse",
            style: GoogleFonts.poppins(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.purple.shade800,
            ),
          ),
          SizedBox(height: 8),
          Text(
            "Surah Al-Baqarah (2:30)",
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.purple.shade700,
            ),
          ),
          SizedBox(height: 8),
          Text(
            "'And [mention, O Muhammad], when your Lord said to the angels, \"Indeed, I will make upon the earth a successive authority.\"'",
            style: GoogleFonts.poppins(
              fontSize: 15,
              color: Colors.purple.shade600,
            ),
          ),
        ],
      ),
    );
  }
}
class DailyHadith extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.green.shade50,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Daily Hadith",
            style: GoogleFonts.poppins(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.green.shade800,
            ),
          ),
          SizedBox(height: 8),
          Text(
            "Sahih Bukhari",
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.green.shade700,
            ),
          ),
          SizedBox(height: 8),
          Text(
            '"The best among you are those who learn the Qur\'an and teach it."',
            style: GoogleFonts.poppins(
              fontSize: 15,
              color: Colors.green.shade600,
            ),
          ),

        ],
      ),
    );
  }
}
class IslamicDates extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Islamic Date",
            style: GoogleFonts.poppins(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.blue.shade800,
            ),
          ),
          SizedBox(height: 8),
          Text(
            "15 Ramadan 1446 AH",
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.blue.shade700,
            ),
          ),
          SizedBox(height: 8),
          Text(
            "Today is a blessed day of Ramadan, a time for reflection and worship.",
            style: GoogleFonts.poppins(
              fontSize: 15,
              color: Colors.blue.shade600,
            ),
          ),
        ],
      ),
    );
  }
}
class DailyDua extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.orange.shade50,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Daily Dua",
            style: GoogleFonts.poppins(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.orange.shade800,
            ),
          ),
          SizedBox(height: 8),
          Text(
            "Dua for Forgiveness",
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.orange.shade700,
            ),
          ),
          SizedBox(height: 8),
          Text(
            "\"O Allah, You are forgiving and love forgiveness, so forgive me.\"",
            style: GoogleFonts.poppins(
              fontSize: 15,
              color: Colors.orange.shade600,
            ),
          ),
        ],
      ),
    );
  }
}
class DailyDhikr extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.teal.shade50,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Daily Dhikr",
            style: GoogleFonts.poppins(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.teal.shade800,
            ),
          ),
          SizedBox(height: 8),
          Text(
            "SubhanAllah",
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.teal.shade700,
            ),
          ),
          SizedBox(height: 8),
          Text(
            "Glory be to Allah.",
            style: GoogleFonts.poppins(
              fontSize: 15,
              color: Colors.teal.shade600,
            ),
          ),
        ],
      ),
    );
  }
}


// Categories Grid
class CategoriesSection extends StatelessWidget {
  final List<String> categories = [
    "Ibadah", "Quran", "Hadith", "Allah's Names", "History of Islam", "AI Assistant", "Donate Us", "Islam Buddy"
  ];

  final List<String> categoryImages = [
    'assets/ibadah.png',
    'assets/quran_category.png',
    'assets/Hadith_category.png',
    'assets/names_category.png',
    'assets/history_category.png',
    'assets/ai_category.png',
    'assets/Donate.png',
    'assets/game_category.png',
  ];

  final List<Widget> pageRoutes = [
    IbadahPage(),
    QuranPage(),
    HadithPage(),
    AllahNamesPage(),
    HistoryPage(),
    ChatScreen(),
    DonatePage(),
    IslamBuddyPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(15),
      child: GridView.builder(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        itemCount: categories.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 15,
          mainAxisSpacing: 15,
          childAspectRatio: 1,
        ),
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => pageRoutes[index]),
              );
            },
            child: CategoryItem(
              title: categories[index],
              imagePath: categoryImages[index],
            ),
          );
        },
      ),
    );
  }
}


class CategoryItem extends StatelessWidget {
  final String title;
  final String imagePath;

  const CategoryItem({
    required this.title,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
            offset: Offset(2, 4), // Shadow position (lower right)
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            imagePath,
            height: 50,
            width: 50,
            fit: BoxFit.contain,
          ),
          SizedBox(height: 10),
          Text(
            title,
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}


class IbadahPage extends StatefulWidget {
  @override
  _IbadahPageState createState() => _IbadahPageState();
}

class _IbadahPageState extends State<IbadahPage> with SingleTickerProviderStateMixin {
  final user = FirebaseAuth.instance.currentUser;
  bool isSidebarOpen = false;
  late AnimationController _controller;
  late Animation<Offset> _slideAnimation;

  String hijriDate = "Loading...";
  String gregorianDate = "Loading...";
  String upcomingPrayer = "Maghrib"; // You can make this smarter
  String prayerTime = "Loading...";
  double birdX = 0.2; // Initial X position of the lead bird
  double birdY = 0.1; // Initial Y position of the lead bird

  int _selectedIndex = 0; // <-- Add this line

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: Duration(milliseconds: 300));
    _slideAnimation = Tween<Offset>(begin: Offset(-1.0, 0), end: Offset(0, 0)).animate(_controller);
    startBirdAnimation();
    getLocationAndFetchData();
  }
  Future<void> getLocationAndFetchData() async {
    bool serviceEnabled;
    LocationPermission permission;

    // Check location services
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      setState(() {
        hijriDate = "Location disabled";
        return;
      });
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        setState(() {
          hijriDate = "Permission denied";
          return;
        });
      }
    }

    if (permission == LocationPermission.deniedForever) {
      setState(() {
        hijriDate = "Permission denied forever";
        return;
      });
    }

    final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);

    fetchDateAndPrayerTime(position.latitude, position.longitude);
  }

  Future<void> fetchDateAndPrayerTime(double lat, double lon) async {
    final now = DateTime.now();
    final url =
        'https://api.aladhan.com/v1/timings/${now.millisecondsSinceEpoch ~/ 1000}?latitude=$lat&longitude=$lon&method=2';

    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final timings = data['data']['timings'];
        final date = data['data']['date'];

        final prayerOrder = [
          'Fajr',
          'Dhuhr',
          'Asr',
          'Maghrib',
          'Isha',
        ];

        DateTime? nextPrayerTime;
        String? nextPrayerName;

        for (var prayer in prayerOrder) {
          final timeStr = timings[prayer]; // e.g. "18:23"
          final parsedTime = DateFormat("HH:mm").parse(timeStr, true);
          final todayTime = DateTime(now.year, now.month, now.day, parsedTime.hour, parsedTime.minute);

          if (todayTime.isAfter(now)) {
            nextPrayerTime = todayTime;
            nextPrayerName = prayer;
            break;
          }
        }

        // If all passed, set tomorrow's Fajr
        if (nextPrayerTime == null) {
          nextPrayerName = 'Fajr';
          final timeStr = timings['Fajr'];
          final parsedTime = DateFormat("HH:mm").parse(timeStr, true);
          nextPrayerTime = DateTime(now.year, now.month, now.day + 1, parsedTime.hour, parsedTime.minute);
        }

        setState(() {
          hijriDate = "${date['hijri']['day']} ${date['hijri']['month']['en']}";
          gregorianDate = "${date['gregorian']['weekday']['en']}, ${date['gregorian']['date']}";
          upcomingPrayer = nextPrayerName!;
          prayerTime = DateFormat.jm().format(nextPrayerTime!);
        });
      } else {
        setState(() {
          hijriDate = "Error";
          gregorianDate = "Error";
          upcomingPrayer = "N/A";
          prayerTime = "N/A";
        });
      }
    } catch (e) {
      setState(() {
        hijriDate = "Error";
        gregorianDate = "Error";
        upcomingPrayer = "Error";
        prayerTime = "Error";
      });
    }
  }

  void startBirdAnimation() {
    Timer.periodic(Duration(milliseconds: 150), (timer) {
      setState(() {
        birdX += 0.02;
        birdY += (birdX % 0.05) * 0.02;

        if (birdX > 1.1) {
          birdX = -0.1;
        }
      });
    });
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }
  void toggleSidebar() {
    setState(() {
      isSidebarOpen = !isSidebarOpen;
      isSidebarOpen ? _controller.forward() : _controller.reverse();
    });
  }
  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [ SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Container(
                  height: screenHeight * 0.3,
                  width: screenWidth * 1.1,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.pink.shade300, Colors.pink.shade100],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                    image: DecorationImage(
                      image: AssetImage("assets/mosque (1).png"),
                      fit: BoxFit.cover,
                      opacity: 0.3,
                    ),
                  ),
                ),
                AnimatedPositioned(
                  duration: Duration(milliseconds: 100),
                  left: birdX * screenWidth,
                  top: birdY * screenHeight,
                  child: Icon(Icons.arrow_drop_up, color: Colors.black, size: 14),
                ),
                AnimatedPositioned(
                  duration: Duration(milliseconds: 110),
                  left: (birdX - 0.05) * screenWidth,
                  top: (birdY + 0.03) * screenHeight,
                  child: Icon(Icons.arrow_drop_up, color: Colors.black, size: 12),
                ),
                AnimatedPositioned(
                  duration: Duration(milliseconds: 110),
                  left: (birdX + 0.05) * screenWidth,
                  top: (birdY + 0.03) * screenHeight,
                  child: Icon(Icons.arrow_drop_up, color: Colors.black, size: 12),
                ),
                AnimatedPositioned(
                  duration: Duration(milliseconds: 120),
                  left: (birdX - 0.1) * screenWidth,
                  top: (birdY + 0.06) * screenHeight,
                  child: Icon(Icons.arrow_drop_up, color: Colors.black, size: 10),
                ),
                AnimatedPositioned(
                  duration: Duration(milliseconds: 120),
                  left: (birdX + 0.1) * screenWidth,
                  top: (birdY + 0.06) * screenHeight,
                  child: Icon(Icons.arrow_drop_up, color: Colors.black, size: 10),
                ),
                Positioned(
                  top: 40,
                  left: 15,
                  child: GestureDetector(
                    onTap: toggleSidebar,
                    child: Icon(Icons.menu, color: Colors.black, size: 28),
                  ),
                ),
                Positioned(
                  top: 40,
                  right: 15,
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => QiblaDirectionPage()),
                      );
                    },
                    child: Icon(Icons.explore, color: Colors.black, size: 28), // Qibla-like compass icon
                  ),
                ),
                Positioned(
                  top: 80,
                  left: 20,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(hijriDate, style: GoogleFonts.poppins(fontSize: 16, color: Colors.black)),
                      Text(gregorianDate, style: GoogleFonts.poppins(fontSize: 14, color: Colors.black54)),
                    ],
                  ),
                ),
                Positioned(
                  top: 80,
                  right: 20,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text("Upcoming", style: GoogleFonts.poppins(fontSize: 14, color: Colors.black54)),
                      Text(upcomingPrayer, style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black)),
                      Text(prayerTime, style: GoogleFonts.poppins(fontSize: 14, color: Colors.black54)),
                    ],
                  ),
                ),

              ],
            ),

            // Search Bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Search any topic....',
                  prefixIcon: Icon(Icons.search, color: Colors.black54),
                  suffixIcon: Icon(Icons.mic, color: Colors.black54),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide(color: Colors.black26),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 10.0),
              child: Center(
                child: Text(
                  "Learn About Ibadaat In Islam",
                  style: GoogleFonts.poppins(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),

// Grid Buttons
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: GridView.count(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                crossAxisCount: 3,
                crossAxisSpacing: 12,
                mainAxisSpacing: 20,
                children: List.generate(6, (index) {
                  final titles = ["Salah", "Roza", "Zakaat", "Umrah", "Hajj", "Janazah"];
                  final images = [
                    "assets/Namaz.png",
                    "assets/Roza.png",
                    "assets/Zakaat.png",
                    "assets/Umrah.png",
                    "assets/Hajj.png",
                    "assets/Namaz_Janazah.png"
                  ];

                  return GestureDetector(
                    onTap: () {
                      switch (index) {
                        case 0:
                          Navigator.push(context, MaterialPageRoute(builder: (context) => SalahPage()));
                          break;
                        case 1:
                          Navigator.push(context, MaterialPageRoute(builder: (context) => RozaPage()));
                          break;
                        case 2:
                          Navigator.push(context, MaterialPageRoute(builder: (context) => ZakaatPage()));
                          break;
                        case 3:
                          Navigator.push(context, MaterialPageRoute(builder: (context) => UmrahPage()));
                          break;
                        case 4:
                          Navigator.push(context, MaterialPageRoute(builder: (context) => HajjPage()));
                          break;
                        case 5:
                          Navigator.push(context, MaterialPageRoute(builder: (context) => JanazahPage()));
                          break;
                      }
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black26,
                            blurRadius: 6,
                            offset: Offset(2, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            images[index],
                            height: 70,
                            width: 70,
                          ),
                          SizedBox(height: 8),
                          Text(
                            titles[index],
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: Colors.black87,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ),
            ),

          ],
        ),
      ),
          SlideTransition(
            position: _slideAnimation,
            child: Container(
              width: screenWidth * 0.7,
              height: screenHeight,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color(0xFFFAD0C4), // Light pink
                    Color(0xFFFF9A9E), // Medium pink
                    Color(0xFFFF00C3), // Vibrant pink
                  ],
                ),
              ),
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 40),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Align(
                    alignment: Alignment.topRight,
                    child: IconButton(
                      icon: Icon(Icons.arrow_back_ios_new, color: Colors.white),
                      onPressed: () {
                        setState(() {
                          isSidebarOpen = false;
                          _controller.reverse();
                        });
                      },
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Welcome,',
                    style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 4),
                  Text(
                    user?.email?.split('@')[0] ?? 'User',
                    style: TextStyle(color: Colors.white70, fontSize: 18),
                  ),
                  Spacer(),
                  ListTile(
                    onTap: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => LogoutScreen()),
                      );
                    },
                    leading: Icon(Icons.logout, color: Colors.white),
                    title: Text('Logout', style: TextStyle(color: Colors.white)),
                  ),
                  SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),

    bottomNavigationBar: BottomNavBar(selectedIndex: 0),
    );
  }
}

class SalahPage extends StatefulWidget {
  @override
  _SalahPageState createState() => _SalahPageState();
}

class _SalahPageState extends State<SalahPage> {
  late YoutubePlayerController _controller;
  bool videoWatched = false;
  bool submitted = false;
  int score = 0;
  List<int> selectedAnswers = [-1, -1, -1]; // Three questions
  final List<int> correctAnswers = [2, 0, 1]; // Correct indexes for each question

  @override
  void initState() {
    super.initState();
    _controller = YoutubePlayerController(
      initialVideoId: 'zalLv2NY98k',
      flags: YoutubePlayerFlags(
        autoPlay: false,
        mute: false,
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (submitted) {
      int stars = score == 3
          ? 3
          : score == 2
          ? 2
          : 1;

      return Scaffold(
        appBar: AppBar(title: Text("Ibaadat (Namaz)")),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(3, (index) {
                  return Icon(
                    Icons.star,
                    size: 40,
                    color: index < stars ? Colors.amber : Colors.grey.shade300,
                  );
                }),
              ),
              SizedBox(height: 20),
              Image.asset("assets/cartoon_prayer.png", height: 120),
              SizedBox(height: 20),
              Text("You Have Scored:",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
              Text("$score out of 3 STARS",
                  style: TextStyle(fontSize: 18, color: Colors.orange)),
              SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.pink),
                onPressed: () {
                  setState(() {
                    submitted = false;
                    score = 0;
                    selectedAnswers = [-1, -1, -1];
                  });
                },
                child: Text(
                  "Try Again",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text("Ibaadat (Namaz)")),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.pink, width: 3),
                borderRadius: BorderRadius.circular(20),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: YoutubePlayer(
                  controller: _controller,
                  showVideoProgressIndicator: true,
                  progressIndicatorColor: Colors.pink,
                ),
              ),
            ),
            SizedBox(height: 20),
            Text("Have you watched the video?"),
            ElevatedButton(
              onPressed: () => setState(() => videoWatched = true),
              child: Text("Yes"),
            ),
            SizedBox(height: 30),
            if (videoWatched) ...[
              Text("Assessments", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              SizedBox(height: 10),
              _buildQuestion(
                0,
                "How many times is Salah (prayer) obligatory in a day?",
                ["2", "4", "5", "6"],
              ),
              _buildQuestion(
                1,
                "What is the name of the prayer offered at sunset?",
                ["Maghrib", "Isha", "Asr", "Fajr"],
              ),
              _buildQuestion(
                2,
                "What must Muslims face when offering Salah?",
                ["The sun", "The Imam", "The Kaaba", "Any direction"],
              ),
              SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.pink),
                onPressed: () {
                  int correct = 0;
                  for (int i = 0; i < correctAnswers.length; i++) {
                    if (selectedAnswers[i] == correctAnswers[i]) correct++;
                  }

                  setState(() {
                    score = correct;
                    submitted = true;
                  });
                },
                child: Text(
                  "Submit Results",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              )
            ]
          ],
        ),
      ),
    );
  }

  Widget _buildQuestion(int index, String question, List<String> options) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 16),
        Text(question, style: TextStyle(fontWeight: FontWeight.bold)),
        ...List.generate(options.length, (i) {
          return RadioListTile(
            title: Text(options[i]),
            value: i,
            groupValue: selectedAnswers[index],
            onChanged: (val) {
              setState(() {
                selectedAnswers[index] = val!;
              });
            },
          );
        })
      ],
    );
  }
}


class ZakaatPage extends StatefulWidget {
  @override
  _ZakaatPageState createState() => _ZakaatPageState();
}

class _ZakaatPageState extends State<ZakaatPage> {
  late YoutubePlayerController _controller;
  bool videoWatched = false;
  bool submitted = false;
  int score = 0;

  List<int> selectedAnswers = [-1, -1, -1]; // for 3 questions
  final List<int> correctAnswers = [1, 2, 2]; // Assume correct options

  @override
  void initState() {
    super.initState();
    _controller = YoutubePlayerController(
      initialVideoId: '-gnKsPyp8TQ',
      flags: YoutubePlayerFlags(
        autoPlay: false,
        mute: false,
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    if (submitted) {
      int stars = score == 3
          ? 3
          : score == 2
          ? 2
          : 1;

      return Scaffold(
        appBar: AppBar(title: Text("Ibaadat ( Zakaat )")),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(3, (index) {
                  return Icon(
                    Icons.star,
                    size: 40,
                    color: index < stars ? Colors.amber : Colors.grey.shade300,
                  );
                }),
              ),
              SizedBox(height: 20),
              Image.asset("assets/cartoon_prayer.png", height: 120),
              SizedBox(height: 20),
              Text("You Have Scored :",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
              Text("$score out of 3 STARS",
                  style: TextStyle(fontSize: 18, color: Colors.orange)),
              SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.pink),
                onPressed: () {
                  setState(() {
                    submitted = false;
                    score = 0;
                    selectedAnswers = [-1, -1, -1];
                  });
                },
                child: Text(
                  "Try Again",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text("Ibaadat ( Zakaat )")),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.pink, width: 3),
                borderRadius: BorderRadius.circular(20),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: YoutubePlayer(
                  controller: _controller,
                  showVideoProgressIndicator: true,
                  progressIndicatorColor: Colors.pink,
                ),
              ),
            ),
            SizedBox(height: 20),
            Text("Have you watched the video?"),
            ElevatedButton(
              onPressed: () => setState(() => videoWatched = true),
              child: Text("Yes"),
            ),
            SizedBox(height: 30),
            if (videoWatched) ...[
              Text("Assessments", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              SizedBox(height: 10),
              _buildQuestion(
                0,
                "What is the minimum amount of wealth (Nisab) on which Zakaat becomes obligatory?",
                ["50 grams of gold", "87.48 grams of gold", "100 grams of gold", "120 grams of silver"],
              ),
              _buildQuestion(
                1,
                "How much percentage of wealth must a Muslim give as Zakaat annually?",
                ["1.5%", "2.0%", "2.5%", "3.0%"],
              ),
              _buildQuestion(
                2,
                "Which of the following is *not* eligible to receive Zakaat?",
                ["A poor person", "A traveler in need", "One's own parents", "A new Muslim"],
              ),
              SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.pink),
                onPressed: () {
                  int correct = 0;
                  for (int i = 0; i < correctAnswers.length; i++) {
                    if (selectedAnswers[i] == correctAnswers[i]) correct++;
                  }
                  setState(() {
                    score = correct;
                    submitted = true;
                  });
                },
                child: Text("Submit Results" , style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
                ),
              )
            ]
          ],
        ),
      ),
    );
  }

  Widget _buildQuestion(int index, String question, List<String> options) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 16),
        Text(question),
        ...List.generate(options.length, (i) {
          return RadioListTile(
            title: Text(options[i]),
            value: i,
            groupValue: selectedAnswers[index],
            onChanged: (val) {
              setState(() {
                selectedAnswers[index] = val!;
              });
            },
          );
        })
      ],
    );
  }
}


class RozaPage extends StatefulWidget {
  @override
  _RozaPageState createState() => _RozaPageState();
}

class _RozaPageState extends State<RozaPage> {
  late YoutubePlayerController _controller;
  bool videoWatched = false;
  bool submitted = false;
  int score = 0;

  List<int> selectedAnswers = [-1, -1, -1];
  final List<int> correctAnswers = [1, 2, 2];  // Assume correct options

  @override
  void initState() {
    super.initState();
    _controller = YoutubePlayerController(
      initialVideoId: '2co2y1uwFwc',
      flags: YoutubePlayerFlags(
        autoPlay: false,
        mute: false,
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    if (submitted) {
      int stars = score == 3
          ? 3
          : score == 2
          ? 2
          : 1;

      return Scaffold(
        appBar: AppBar(title: Text("Ibaadat ( Roza )")),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(3, (index) {
                  return Icon(
                    Icons.star,
                    size: 40,
                    color: index < stars ? Colors.amber : Colors.grey.shade300,
                  );
                }),
              ),
              SizedBox(height: 20),
              Image.asset("assets/cartoon_prayer.png", height: 120),
              SizedBox(height: 20),
              Text("You Have Scored :",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
              Text("$score out of 3 STARS",
                  style: TextStyle(fontSize: 18, color: Colors.orange)),
              SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.pink),
                onPressed: () {
                  setState(() {
                    submitted = false;
                    score = 0;
                    selectedAnswers = [-1, -1, -1];
                  });
                },
                child: Text(
                  "Try Again",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text("Ibaadat ( Roza )")),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.pink, width: 3),
                borderRadius: BorderRadius.circular(20),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: YoutubePlayer(
                  controller: _controller,
                  showVideoProgressIndicator: true,
                  progressIndicatorColor: Colors.pink,
                ),
              ),
            ),
            SizedBox(height: 20),
            Text("Have you watched the video?"),
            ElevatedButton(
              onPressed: () => setState(() => videoWatched = true),
              child: Text("Yes"),
            ),
            SizedBox(height: 30),
            if (videoWatched) ...[
              Text("Assessments", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              SizedBox(height: 10),
              _buildQuestion(
                0,
                "What is the name of the pre-dawn meal before fasting begins?",
                ["Iftar", "Suhoor", "Taraweeh", "Zakaat"],
              ),
              _buildQuestion(
                1,
                "Which month of the Islamic calendar is fasting (Roza) observed in?",
                ["Rajab", "Safar", "Ramadan", "Muharram"],
              ),
              _buildQuestion(
                2,
                "Which of the following actions invalidates a fast?",
                ["Performing Wudu", "Sleeping during the day", "Eating intentionally", "Offering Salah"],
              ),
              SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.pink),
                onPressed: () {
                  int correct = 0;
                  for (int i = 0; i < correctAnswers.length; i++) {
                    if (selectedAnswers[i] == correctAnswers[i]) correct++;
                  }
                  setState(() {
                    score = correct;
                    submitted = true;
                  });
                },
                child: Text("Submit Results" , style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
                ),
              )
            ]
          ],
        ),
      ),
    );
  }

  Widget _buildQuestion(int index, String question, List<String> options) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 16),
        Text(question),
        ...List.generate(options.length, (i) {
          return RadioListTile(
            title: Text(options[i]),
            value: i,
            groupValue: selectedAnswers[index],
            onChanged: (val) {
              setState(() {
                selectedAnswers[index] = val!;
              });
            },
          );
        })
      ],
    );
  }
}

class UmrahPage extends StatefulWidget {
  @override
  _UmrahPageState createState() => _UmrahPageState();
}

class _UmrahPageState extends State<UmrahPage> {
  late YoutubePlayerController _controller;
  bool videoWatched = false;
  bool submitted = false;
  int score = 0;

  List<int> selectedAnswers = [-1, -1, -1];
  final List<int> correctAnswers = [2, 1, 1]; // Assume correct options

  @override
  void initState() {
    super.initState();
    _controller = YoutubePlayerController(
      initialVideoId: 'qZ9n4V9lZkE',
      flags: YoutubePlayerFlags(
        autoPlay: false,
        mute: false,
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    if (submitted) {
      int stars = score == 3
          ? 3
          : score == 2
          ? 2
          : 1;

      return Scaffold(
        appBar: AppBar(title: Text("Ibaadat (Umrah)")),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(3, (index) {
                  return Icon(
                    Icons.star,
                    size: 40,
                    color: index < stars ? Colors.amber : Colors.grey.shade300,
                  );
                }),
              ),
              SizedBox(height: 20),
              Image.asset("assets/cartoon_prayer.png", height: 120),
              SizedBox(height: 20),
              Text("You Have Scored :",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
              Text("$score out of 3 STARS",
                  style: TextStyle(fontSize: 18, color: Colors.orange)),
              SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.pink),
                onPressed: () {
                  setState(() {
                    submitted = false;
                    score = 0;
                    selectedAnswers = [-1, -1, -1];
                  });
                },
                child: Text(
                  "Try Again",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text("Ibaadat ( Umrah )")),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.pink, width: 3),
                borderRadius: BorderRadius.circular(20),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: YoutubePlayer(
                  controller: _controller,
                  showVideoProgressIndicator: true,
                  progressIndicatorColor: Colors.pink,
                ),
              ),
            ),
            SizedBox(height: 20),
            Text("Have you watched the video?"),
            ElevatedButton(
              onPressed: () => setState(() => videoWatched = true),
              child: Text("Yes"),
            ),
            SizedBox(height: 30),
            if (videoWatched) ...[
              Text("Assessments", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              SizedBox(height: 10),
              _buildQuestion(
                0,
                "What is the first ritual performed when starting Umrah?",
                ["Tawaf", "Sa'i", "Wearing Ihram", "Drinking Zamzam"],
              ),
              _buildQuestion(
                1,
                "How many rounds are performed around the Kaaba during Tawaf?",
                ["5", "7", "10", "3"],
              ),
              _buildQuestion(
                2,
                "Which two hills are involved in the Sa'i ritual of Umrah?",
                ["Arafat & Mina", "Safa & Marwa", "Mina & Muzdalifah", "Uhud & Hira"],
              ),
              SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.pink),
                onPressed: () {
                  int correct = 0;
                  for (int i = 0; i < correctAnswers.length; i++) {
                    if (selectedAnswers[i] == correctAnswers[i]) correct++;
                  }
                  setState(() {
                    score = correct;
                    submitted = true;
                  });
                },
                child: Text("Submit Results" , style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
                ),
              )
            ]
          ],
        ),
      ),
    );
  }

  Widget _buildQuestion(int index, String question, List<String> options) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 16),
        Text(question),
        ...List.generate(options.length, (i) {
          return RadioListTile(
            title: Text(options[i]),
            value: i,
            groupValue: selectedAnswers[index],
            onChanged: (val) {
              setState(() {
                selectedAnswers[index] = val!;
              });
            },
          );
        })
      ],
    );
  }
}

class HajjPage extends StatefulWidget {
  @override
  _HajjPageState createState() => _HajjPageState();
}

class _HajjPageState extends State<HajjPage> {
  late YoutubePlayerController _controller;
  bool videoWatched = false;
  bool submitted = false;
  int score = 0;

  List<int> selectedAnswers = [-1, -1, -1];
  final List<int> correctAnswers = [2, 2, 2]; // Assume correct options

  @override
  void initState() {
    super.initState();
    _controller = YoutubePlayerController(
      initialVideoId: 'FpLlLiHSHXY',
      flags: YoutubePlayerFlags(
        autoPlay: false,
        mute: false,
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    if (submitted) {
      int stars = score == 3
          ? 3
          : score == 2
          ? 2
          : 1;

      return Scaffold(
        appBar: AppBar(title: Text("Ibaadat (Hajj)")),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(3, (index) {
                  return Icon(
                    Icons.star,
                    size: 40,
                    color: index < stars ? Colors.amber : Colors.grey.shade300,
                  );
                }),
              ),
              SizedBox(height: 20),
              Image.asset("assets/cartoon_prayer.png", height: 120),
              SizedBox(height: 20),
              Text("You Have Scored :",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
              Text("$score out of 3 STARS",
                  style: TextStyle(fontSize: 18, color: Colors.orange)),
              SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.pink),
                onPressed: () {
                  setState(() {
                    submitted = false;
                    score = 0;
                    selectedAnswers = [-1, -1, -1];
                  });
                },
                child: Text(
                  "Try Again",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text("Ibaadat ( Hajj )")),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.pink, width: 3),
                borderRadius: BorderRadius.circular(20),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: YoutubePlayer(
                  controller: _controller,
                  showVideoProgressIndicator: true,
                  progressIndicatorColor: Colors.pink,
                ),
              ),
            ),
            SizedBox(height: 20),
            Text("Have you watched the video?"),
            ElevatedButton(
              onPressed: () => setState(() => videoWatched = true),
              child: Text("Yes"),
            ),
            SizedBox(height: 30),
            if (videoWatched) ...[
              Text("Assessments", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              SizedBox(height: 10),
              _buildQuestion(
                0,
                "What is the name of the pilgrimage to Makkah that is mandatory once in a lifetime?",
                ["Umrah", "Tawaf", "Hajj", "Zakaat"],
              ),
              _buildQuestion(
                1,
                "Which place do pilgrims gather on the 9th of Dhul-Hijjah for the main ritual of Hajj?",
                ["Mina", "Muzdalifah", "Arafat", "Kaaba"],
              ),
              _buildQuestion(
                2,
                "What is the ritual of walking between Safa and Marwa called?",
                ["Tawaf", "Ramy", "Sa'i", "Ihram"],
              ),
              SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.pink),
                onPressed: () {
                  int correct = 0;
                  for (int i = 0; i < correctAnswers.length; i++) {
                    if (selectedAnswers[i] == correctAnswers[i]) correct++;
                  }
                  setState(() {
                    score = correct;
                    submitted = true;
                  });
                },
                child: Text("Submit Results" , style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
                ),
              )
            ]
          ],
        ),
      ),
    );
  }

  Widget _buildQuestion(int index, String question, List<String> options) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 16),
        Text(question),
        ...List.generate(options.length, (i) {
          return RadioListTile(
            title: Text(options[i]),
            value: i,
            groupValue: selectedAnswers[index],
            onChanged: (val) {
              setState(() {
                selectedAnswers[index] = val!;
              });
            },
          );
        })
      ],
    );
  }
}


class JanazahPage extends StatefulWidget {
  @override
  _JanazahPageState createState() => _JanazahPageState();
}

class _JanazahPageState extends State<JanazahPage> {
  late YoutubePlayerController _controller;
  bool videoWatched = false;
  bool submitted = false;
  int score = 0;

  List<int> selectedAnswers = [-1, -1, -1];
  final List<int> correctAnswers = [0, 2, 1];  // Assume correct options

  @override
  void initState() {
    super.initState();
    _controller = YoutubePlayerController(
      initialVideoId: 'QZCqfqyLwCk',
      flags: YoutubePlayerFlags(
        autoPlay: false,
        mute: false,
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    if (submitted) {
      int stars = score == 3
          ? 3
          : score == 2
          ? 2
          : 1;

      return Scaffold(
        appBar: AppBar(title: Text("Ibaadat (Janazah)")),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(3, (index) {
                  return Icon(
                    Icons.star,
                    size: 40,
                    color: index < stars ? Colors.amber : Colors.grey.shade300,
                  );
                }),
              ),
              SizedBox(height: 20),
              Image.asset("assets/cartoon_prayer.png", height: 120),
              SizedBox(height: 20),
              Text("You Have Scored :",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
              Text("$score out of 3 STARS",
                  style: TextStyle(fontSize: 18, color: Colors.orange)),
              SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.pink),
                onPressed: () {
                  setState(() {
                    submitted = false;
                    score = 0;
                    selectedAnswers = [-1, -1, -1];
                  });
                },
                child: Text(
                  "Try Again",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text("Ibaadat ( Janazah )")),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.pink, width: 3),
                borderRadius: BorderRadius.circular(20),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: YoutubePlayer(
                  controller: _controller,
                  showVideoProgressIndicator: true,
                  progressIndicatorColor: Colors.pink,
                ),
              ),
            ),
            SizedBox(height: 20),
            Text("Have you watched the video?"),
            ElevatedButton(
              onPressed: () => setState(() => videoWatched = true),
              child: Text("Yes"),
            ),
            SizedBox(height: 30),
            if (videoWatched) ...[
              Text("Assessments", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              SizedBox(height: 10),
              _buildQuestion(
                0,
                "What is the purpose of the Janazah prayer in Islam?",
                ["To ask forgiveness for the deceased", "To celebrate Eid", "To start the burial", "To end Ramadan"],
              ),
              _buildQuestion(
                1,
                "How many Takbeers (Allahu Akbar) are recited in the Janazah prayer?",
                ["Two", "Three", "Four", "Five"],
              ),
              _buildQuestion(
                2,
                "Which of the following is *not* part of the Janazah prayer?",
                ["Reading Surah Fatiha", "Ruku (bowing)", "Salawat on Prophet (PBUH)", "Dua for the deceased"],
              ),
              SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.pink),
                onPressed: () {
                  int correct = 0;
                  for (int i = 0; i < correctAnswers.length; i++) {
                    if (selectedAnswers[i] == correctAnswers[i]) correct++;
                  }
                  setState(() {
                    score = correct;
                    submitted = true;
                  });
                },
                child: Text("Submit Results" , style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
                ),
              )
            ]
          ],
        ),
      ),
    );
  }

  Widget _buildQuestion(int index, String question, List<String> options) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 16),
        Text(question),
        ...List.generate(options.length, (i) {
          return RadioListTile(
            title: Text(options[i]),
            value: i,
            groupValue: selectedAnswers[index],
            onChanged: (val) {
              setState(() {
                selectedAnswers[index] = val!;
              });
            },
          );
        })
      ],
    );
  }
}




class QuranPage extends StatefulWidget {
  @override

  _QuranPageState createState() => _QuranPageState();
}

class _QuranPageState extends State<QuranPage>  with SingleTickerProviderStateMixin {
  final user = FirebaseAuth.instance.currentUser;
  bool isSidebarOpen = false;
  late AnimationController _controller;
  late Animation<Offset> _slideAnimation;
  String hijriDate = "Loading...";
  String gregorianDate = "Loading...";
  String upcomingPrayer = "Maghrib"; // You can make this smarter
  String prayerTime = "Loading...";
  double birdX = 0.2; // Initial X position of the lead bird
  double birdY = 0.1;
  bool showBySurah = true; // default selected
  int _selectedIndex = 0;
  List<Map<String, dynamic>> allSurahs = [
    {
      'id': 1,
      'arabic': 'ٱلْفَاتِحَة',
      'english': 'Al-Fatiha',
      'isFavourite': false,
    },

    {
      'id': 2,
      'arabic': 'ٱلْبَقَرَة',
      'english': 'Al-Baqarah',
      'isFavourite': false,
    },

    {
      'id': 3,
      'arabic': 'آلِ عِمْرَانَ',
      'english': 'Aal-Imran',
      'isFavourite': false,
    },

    {
      'id': 4,
      'arabic': 'ٱلنِّسَاء',
      'english': 'An-Nisa',
      'isFavourite': false,
    },

    {
      'id': 5,
      'arabic': 'ٱلْمَائِدَةَ',
      'english': 'Al-Maidah',
      'isFavourite': false,
    },

    {
      'id': 6,
      'arabic': 'ٱلْأَنْعَامَ',
      'english': "Al-An'am",
      'isFavourite': false,
    },

    {
      'id': 7,
      'arabic': 'ٱلْأَعْرَافَ',
      'english': "Al-A'raf",
      'isFavourite': false,
    },

    {
      'id': 8,
      'arabic': 'ٱلْأَنْفَالَ',
      'english': 'Al-Anfaal',
      'isFavourite': false,
    },

    {
      'id': 9,
      'arabic': 'ٱلتَّوْبَةَ',
      'english': 'At-Tawbah',
      'isFavourite': false,
    },

    {
      'id': 10,
      'arabic': 'يُونُسَ',
      'english': 'Yunus',
      'isFavourite': false,
    },

    {
      'id': 11,
      'arabic': 'هُودَ',
      'english': 'Hud',
      'isFavourite': false,
    },
    {
      'id': 12,
      'arabic': 'يُوسُفَ',
      'english': 'Yusuf',
      'isFavourite': false,
    },

    {
      'id': 13,
      'arabic': 'ٱلرَّعْدَ',
      'english': "Ar-Ra'd",
      'isFavourite': false,
    },

    {
      'id': 14,
      'arabic': 'إِبْرَاهِيمَ',
      'english': "Ibrahim",
      'isFavourite': false,
    },
    {
      'id': 15,
      'arabic': 'ٱلْحِجْرَ',
      'english': "Al-Hijr",
      'isFavourite': false,
    },
    {
      'id': 16,
      'arabic': 'ٱلنَّحْلَ',
      'english': "An-Nahl",
      'isFavourite': false,
    },
    {
      'id': 17,
      'arabic': 'ٱلْإِسْرَاءَ',
      'english': "Al-Isra",
      'isFavourite': false,
    },
    {
      'id': 18,
      'arabic': 'إٱلْكَهْفَ',
      'english': "Al-Kahf",
      'isFavourite': false,
    },
    {
      'id': 19,
      'arabic': 'مَرْيَمَ',
      'english': "Maryam",
      'isFavourite': false,
    },
    {
      'id': 20,
      'arabic': 'طهَ',
      'english': "Taha",
      'isFavourite': false,
    },
    {
      'id': 21,
      'arabic': 'ٱلْأَنْبِيَاء',
      'english': 'Al-Anbiya',
      'isFavourite': false,
    },
    {
      'id': 22,
      'arabic': 'ٱلْحَجّ',
      'english': 'Al-Hajj',
      'isFavourite': false,
    },

    {
      'id': 23,
      'arabic': 'ٱلْمُؤْمِنُونَ',
      'english': "Al-Mu'minun",
      'isFavourite': false,
    },

    {
      'id': 24,
      'arabic': 'ٱلنُّور',
      'english': 'An-Nurr',
      'isFavourite': false,
    },

    {
      'id': 25,
      'arabic': 'ٱلْفُرْقَانَ',
      'english': 'Al-Furqan',
      'isFavourite': false,
    },

    {
      'id': 26,
      'arabic': 'ٱلشُّعَرَاءَ',
      'english': "Ash-Shu'ara",
      'isFavourite': false,
    },

    {
      'id': 27,
      'arabic': 'ٱلنَّمْل',
      'english': "An-Naml",
      'isFavourite': false,
    },

    {
      'id': 28,
      'arabic': 'ٱلْقَصَصَ',
      'english': 'Al-Qasas',
      'isFavourite': false,
    },

    {
      'id': 29,
      'arabic': 'ٱلْعَنْكَبُوتَ',
      'english': "Al-'Ankabut",
      'isFavourite': false,
    },

    {
      'id': 30,
      'arabic': 'ٱلرُّومَ',
      'english': 'Ar-Rumm',
      'isFavourite': false,
    },

    {
      'id': 31,
      'arabic': 'لُقْمَانَ',
      'english': 'Luqman',
      'isFavourite': false,
    },
    {
      'id': 32,
      'arabic': 'ٱلسَّجْدَةَ',
      'english': 'As-Sajdah',
      'isFavourite': false,
    },

    {
      'id': 33,
      'arabic': 'ٱلْأَحْزَابَ',
      'english': "Al-Ahzab",
      'isFavourite': false,
    },

    {
      'id': 34,
      'arabic': 'سَبَأَ',
      'english': "Saba",
      'isFavourite': false,
    },
    {
      'id': 35,
      'arabic': 'فَاطِرَ',
      'english': "Fatir",
      'isFavourite': false,
    },
    {
      'id': 36,
      'arabic': 'يسَ',
      'english': "Ya-Senn",
      'isFavourite': false,
    },
    {
      'id': 37,
      'arabic': 'ٱلصَّافَّاتَ',
      'english': "As-Saffat",
      'isFavourite': false,
    },
    {
      'id': 38,
      'arabic': 'صَ',
      'english': "Sadd",
      'isFavourite': false,
    },
    {
      'id': 39,
      'arabic': 'ٱلزُّمَر',
      'english': "Az-Zumar",
      'isFavourite': false,
    },
    {
      'id': 40,
      'arabic': 'غَافِر',
      'english': "Ghafir",
      'isFavourite': false,
    },
    {
      'id': 41,
      'arabic': 'فُصِّلَت',
      'english': "Fussilat",
      'isFavourite': false,
    },
    {
      'id': 42,
      'arabic': 'ٱلشُّورَىٰ',
      'english': 'Ash-Shuraa',
      'isFavourite': false,
    },

    {
      'id': 43,
      'arabic': 'ٱلزُّخْرُف',
      'english': 'Az-Zukhruf',
      'isFavourite': false,
    },

    {
      'id': 44,
      'arabic': 'ٱلدُّخَان',
      'english': 'Ad-Dukhaan',
      'isFavourite': false,
    },

    {
      'id': 45,
      'arabic': 'ٱلْجَاثِيَةَ',
      'english': 'Al-Jathiya',
      'isFavourite': false,
    },

    {
      'id': 46,
      'arabic': 'ٱلْأَحْقَافَ',
      'english': "Al-Ahqaaf",
      'isFavourite': false,
    },

    {
      'id': 47,
      'arabic': 'مُحَمَّد',
      'english': "Muhammad",
      'isFavourite': false,
    },

    {
      'id': 48,
      'arabic': 'ٱلْفَتْح',
      'english': 'Al-Fath',
      'isFavourite': false,
    },

    {
      'id': 49,
      'arabic': 'ٱلْحُجُرَات',
      'english': 'Al-Hujuraat',
      'isFavourite': false,
    },

    {
      'id': 50,
      'arabic': 'ق',
      'english': 'Qaf',
      'isFavourite': false,
    },

    {
      'id': 51,
      'arabic': 'ٱلذَّارِيَات',
      'english': 'Adh-Dariyat',
      'isFavourite': false,
    },
    {
      'id': 52,
      'arabic': 'ٱلطُّورَ',
      'english': 'At-Tur',
      'isFavourite': false,
    },

    {
      'id': 53,
      'arabic': 'ٱلنَّجْم',
      'english': "An-Najm",
      'isFavourite': false,
    },

    {
      'id': 54,
      'arabic': 'ٱلْقَمَرَ',
      'english': "Al-Qamar",
      'isFavourite': false,
    },
    {
      'id': 55,
      'arabic': 'ٱلرَّحْمَٰنَ',
      'english': "Ar-Rahman",
      'isFavourite': false,
    },
    {
      'id': 56,
      'arabic': 'ٱلْوَاقِعَةَ',
      'english': "Al-Waqi'ah",
      'isFavourite': false,
    },
    {
      'id': 57,
      'arabic': 'ٱلْحَدِيدَ',
      'english': "Al-Hadeed",
      'isFavourite': false,
    },
    {
      'id': 58,
      'arabic': 'ٱلْمُجَادِلَةَ',
      'english': "Al-Mujadila",
      'isFavourite': false,
    },
    {
      'id': 59,
      'arabic': 'ٱلْحَشْر',
      'english': "Al-Hashr",
      'isFavourite': false,
    },
    {
      'id': 60,
      'arabic': 'ٱلْمُمْتَحَنَة',
      'english': "Al-Mumtahanah",
      'isFavourite': false,
    },
    {
      'id': 61,
      'arabic': 'ٱلصَّفّ',
      'english': 'As-Saff',
      'isFavourite': false,
    },
    {
      'id': 62,
      'arabic': 'ٱلْجُمُعَة',
      'english': "Al-Jumu'ah",
      'isFavourite': false,
    },

    {
      'id': 63,
      'arabic': 'ٱلْمُنَافِقُونَ',
      'english': 'Al-Munafiqun',
      'isFavourite': false,
    },

    {
      'id': 64,
      'arabic': 'ٱلتَّغَابُن',
      'english': 'At-Taghabun',
      'isFavourite': false,
    },

    {
      'id': 65,
      'arabic': 'ٱلطَّلَاقَ',
      'english': 'At-Talaq',
      'isFavourite': false,
    },

    {
      'id': 66,
      'arabic': 'ٱلتَّحْرِيمَ',
      'english': "At-Tahrim",
      'isFavourite': false,
    },

    {
      'id': 67,
      'arabic': 'ٱلْمُلْك',
      'english': "Al-Mulk",
      'isFavourite': false,
    },

    {
      'id': 68,
      'arabic': 'ٱلْقَلَمَ',
      'english': 'Al-Qalam',
      'isFavourite': false,
    },

    {
      'id': 69,
      'arabic': 'ٱلْحَاقَّةَ',
      'english': 'Al-Haaqqah',
      'isFavourite': false,
    },

    {
      'id': 70,
      'arabic': 'ٱلْمَعَارِج',
      'english': "Al-Ma'arij",
      'isFavourite': false,
    },

    {
      'id': 71,
      'arabic': 'نُوح',
      'english': 'Nuh',
      'isFavourite': false,
    },
    {
      'id': 72,
      'arabic': 'ٱلْجِنَّ',
      'english': 'Al-Jinn',
      'isFavourite': false,
    },

    {
      'id': 73,
      'arabic': 'ٱلْمُزَّمِّلَ',
      'english': "Al-Muzammil",
      'isFavourite': false,
    },

    {
      'id': 74,
      'arabic': 'ٱلْمُدَّثِّر',
      'english': "Al-Mudassir",
      'isFavourite': false,
    },
    {
      'id': 75,
      'arabic': 'ٱلْقِيَامَةَ',
      'english': "Al-Qiyamah",
      'isFavourite': false,
    },
    {
      'id': 76,
      'arabic': 'ٱلْإِنسَان',
      'english': "Al-Insan",
      'isFavourite': false,
    },
    {
      'id': 77,
      'arabic': 'ٱلْمُرْسَلَاتَ',
      'english': "Al-Mursalat",
      'isFavourite': false,
    },
    {
      'id': 78,
      'arabic': 'ٱلنَّبَأَ',
      'english': "An-Naba",
      'isFavourite': false,
    },
    {
      'id': 79,
      'arabic': 'ٱلنَّازِعَات',
      'english': "An-Nazi'at",
      'isFavourite': false,
    },
    {
      'id': 80,
      'arabic': 'عَبَسََ',
      'english': "Abasa",
      'isFavourite': false,
    },
    {
      'id': 81,
      'arabic': 'ٱلتَّكْوِير',
      'english': 'At-Takwir',
      'isFavourite': false,
    },
    {
      'id': 82,
      'arabic': 'ٱلْإِنْفِطَار',
      'english': 'Al-Infitar',
      'isFavourite': false,
    },

    {
      'id': 83,
      'arabic': 'ٱلْمُطَفِّفِينََ',
      'english': 'Al-Mutaffin',
      'isFavourite': false,
    },

    {
      'id': 84,
      'arabic': 'ٱلْإِنْشِقَاق',
      'english': 'Al-Inshiqaq',
      'isFavourite': false,
    },

    {
      'id': 85,
      'arabic': 'ٱلْبُرُوج',
      'english': 'Al-Buruj',
      'isFavourite': false,
    },

    {
      'id': 86,
      'arabic': 'ٱلطَّارِق',
      'english': "At-Tariq",
      'isFavourite': false,
    },

    {
      'id': 87,
      'arabic': 'ٱلْأَعْلَىٰ',
      'english': "Al-A'la",
      'isFavourite': false,
    },

    {
      'id': 88,
      'arabic': 'ٱلْغَاشِيَة',
      'english': 'Al-Ghashiyah',
      'isFavourite': false,
    },

    {
      'id': 89,
      'arabic': 'ٱلْفَجْر',
      'english': 'Al-Fajr',
      'isFavourite': false,
    },

    {
      'id': 90,
      'arabic': 'ٱلْبَلَد',
      'english': 'Al-Balad',
      'isFavourite': false,
    },

    {
      'id': 91,
      'arabic': 'ٱلشَّمْس',
      'english': 'Ash-Shams',
      'isFavourite': false,
    },
    {
      'id': 92,
      'arabic': 'ٱللَّيْل',
      'english': 'Al-Layl',
      'isFavourite': false,
    },

    {
      'id': 93,
      'arabic': 'ٱلضُّحَىٰ',
      'english': "Ad-Duhaa",
      'isFavourite': false,
    },

    {
      'id': 94,
      'arabic': 'ٱلشَّرْح',
      'english': "Ash-Sharh",
      'isFavourite': false,
    },
    {
      'id': 95,
      'arabic': 'ٱلتِّين',
      'english': "At-Tinn",
      'isFavourite': false,
    },
    {
      'id': 96,
      'arabic': 'ٱلْعَلَق',
      'english': "Al-'Alaq",
      'isFavourite': false,
    },
    {
      'id': 97,
      'arabic': 'ٱلْقَدْر',
      'english': "Al-Qadr",
      'isFavourite': false,
    },
    {
      'id': 98,
      'arabic': 'ٱلْبَيِّنَة',
      'english': "Al-Bayyinah",
      'isFavourite': false,
    },
    {
      'id': 99,
      'arabic': 'ٱلزَّلْزَلَة',
      'english': "Az-Zalzalah",
      'isFavourite': false,
    },
    {
      'id': 100,
      'arabic': 'ٱلْعَادِيَات',
      'english': "Al-'Adiyat",
      'isFavourite': false,
    },
    {
      'id': 101,
      'arabic': 'ٱلْقَارِعَة',
      'english': "Al-Qari'ah",
      'isFavourite': false,
    },
    {
      'id': 102,
      'arabic': 'ٱلتَّكَاثُر',
      'english': "At-Takathur",
      'isFavourite': false,
    },
    {
      'id': 103,
      'arabic': 'ٱلْعَصْر',
      'english': "Al-'Asr",
      'isFavourite': false,
    },
    {
      'id': 104,
      'arabic': 'ٱلْهُمَزَة',
      'english': "Al-Humazah",
      'isFavourite': false,
    },
    {
      'id': 105,
      'arabic': 'ٱلْفِيل',
      'english': "Al-Fill",
      'isFavourite': false,
    },
    {
      'id': 106,
      'arabic': 'قُرَيْش',
      'english': "Quraysh",
      'isFavourite': false,
    },
    {
      'id': 107,
      'arabic': 'ٱلْمَاعُون',
      'english': "Al-Ma'un",
      'isFavourite': false,
    },
    {
      'id': 108,
      'arabic': 'ٱلْكَوْثَر',
      'english': "Al-Kawthar",
      'isFavourite': false,
    },
    {
      'id': 109,
      'arabic': 'ٱلْكَافِرُون',
      'english': "Al-Kafirun",
      'isFavourite': false,
    },
    {
      'id': 110,
      'arabic': 'ٱلنَّصْر',
      'english': "An-Nasr",
      'isFavourite': false,
    },
    {
      'id': 111,
      'arabic': 'ٱلْمَسَد',
      'english': "Al-Masad",
      'isFavourite': false,
    },
    {
      'id': 112,
      'arabic': 'ٱلْإِخْلَاص',
      'english': "Al-Ikhlas",
      'isFavourite': false,
    },
    {
      'id': 113,
      'arabic': 'ٱلْفَلَق',
      'english': "Al-Falaq",
      'isFavourite': false,
    },
    {
      'id': 114,
      'arabic': 'ٱلنَّاس',
      'english': "An-Nas",
      'isFavourite': false,
    },

  ];
  @override

  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: Duration(milliseconds: 300));
    _slideAnimation = Tween<Offset>(begin: Offset(-1.0, 0), end: Offset(0, 0)).animate(_controller);
    startBirdAnimation();
    getLocationAndFetchData();
  }
  Future<void> getLocationAndFetchData() async {
    bool serviceEnabled;
    LocationPermission permission;

    // Check location services
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      setState(() {
        hijriDate = "Location disabled";
        return;
      });
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        setState(() {
          hijriDate = "Permission denied";
          return;
        });
      }
    }

    if (permission == LocationPermission.deniedForever) {
      setState(() {
        hijriDate = "Permission denied forever";
        return;
      });
    }

    final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);

    fetchDateAndPrayerTime(position.latitude, position.longitude);
  }

  Future<void> fetchDateAndPrayerTime(double lat, double lon) async {
    final now = DateTime.now();
    final url =
        'https://api.aladhan.com/v1/timings/${now.millisecondsSinceEpoch ~/ 1000}?latitude=$lat&longitude=$lon&method=2';

    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final timings = data['data']['timings'];
        final date = data['data']['date'];

        final prayerOrder = [
          'Fajr',
          'Dhuhr',
          'Asr',
          'Maghrib',
          'Isha',
        ];

        DateTime? nextPrayerTime;
        String? nextPrayerName;

        for (var prayer in prayerOrder) {
          final timeStr = timings[prayer]; // e.g. "18:23"
          final parsedTime = DateFormat("HH:mm").parse(timeStr, true);
          final todayTime = DateTime(now.year, now.month, now.day, parsedTime.hour, parsedTime.minute);

          if (todayTime.isAfter(now)) {
            nextPrayerTime = todayTime;
            nextPrayerName = prayer;
            break;
          }
        }

        // If all passed, set tomorrow's Fajr
        if (nextPrayerTime == null) {
          nextPrayerName = 'Fajr';
          final timeStr = timings['Fajr'];
          final parsedTime = DateFormat("HH:mm").parse(timeStr, true);
          nextPrayerTime = DateTime(now.year, now.month, now.day + 1, parsedTime.hour, parsedTime.minute);
        }

        setState(() {
          hijriDate = "${date['hijri']['day']} ${date['hijri']['month']['en']}";
          gregorianDate = "${date['gregorian']['weekday']['en']}, ${date['gregorian']['date']}";
          upcomingPrayer = nextPrayerName!;
          prayerTime = DateFormat.jm().format(nextPrayerTime!);
        });
      } else {
        setState(() {
          hijriDate = "Error";
          gregorianDate = "Error";
          upcomingPrayer = "N/A";
          prayerTime = "N/A";
        });
      }
    } catch (e) {
      setState(() {
        hijriDate = "Error";
        gregorianDate = "Error";
        upcomingPrayer = "Error";
        prayerTime = "Error";
      });
    }
  }



  void startBirdAnimation() {
    Timer.periodic(Duration(milliseconds: 150), (timer) {
      setState(() {
        birdX += 0.02;
        birdY += (birdX % 0.05) * 0.02;

        if (birdX > 1.1) {
          birdX = -0.1;
        }
      });
    });
  }
  void toggleFavourite(int id) {
    setState(() {
      final index = allSurahs.indexWhere((surah) => surah['id'] == id);
      if (index != -1) {
        allSurahs[index]['isFavourite'] = !allSurahs[index]['isFavourite'];
      }
    });
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }
  void toggleSidebar() {
    setState(() {
      isSidebarOpen = !isSidebarOpen;
      isSidebarOpen ? _controller.forward() : _controller.reverse();
    });
  }
  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [ SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Container(
                  height: screenHeight * 0.3,
                  width: screenWidth * 1.1,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.pink.shade300, Colors.pink.shade100],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                    image: DecorationImage(
                      image: AssetImage("assets/mosque (1).png"),
                      fit: BoxFit.cover,
                      opacity: 0.3,
                    ),
                  ),
                ),
                AnimatedPositioned(
                  duration: Duration(milliseconds: 100),
                  left: birdX * screenWidth,
                  top: birdY * screenHeight,
                  child: Icon(Icons.arrow_drop_up, color: Colors.black, size: 14),
                ),
                AnimatedPositioned(
                  duration: Duration(milliseconds: 110),
                  left: (birdX - 0.05) * screenWidth,
                  top: (birdY + 0.03) * screenHeight,
                  child: Icon(Icons.arrow_drop_up, color: Colors.black, size: 12),
                ),
                AnimatedPositioned(
                  duration: Duration(milliseconds: 110),
                  left: (birdX + 0.05) * screenWidth,
                  top: (birdY + 0.03) * screenHeight,
                  child: Icon(Icons.arrow_drop_up, color: Colors.black, size: 12),
                ),
                AnimatedPositioned(
                  duration: Duration(milliseconds: 120),
                  left: (birdX - 0.1) * screenWidth,
                  top: (birdY + 0.06) * screenHeight,
                  child: Icon(Icons.arrow_drop_up, color: Colors.black, size: 10),
                ),
                AnimatedPositioned(
                  duration: Duration(milliseconds: 120),
                  left: (birdX + 0.1) * screenWidth,
                  top: (birdY + 0.06) * screenHeight,
                  child: Icon(Icons.arrow_drop_up, color: Colors.black, size: 10),
                ),
                Positioned(
                  top: 40,
                  left: 15,
                  child: GestureDetector(
                    onTap: toggleSidebar,
                    child: Icon(Icons.menu, color: Colors.black, size: 28),
                  ),
                ),
                Positioned(
                  top: 40,
                  right: 15,
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => QiblaDirectionPage()),
                      );
                    },
                    child: Icon(Icons.explore, color: Colors.black, size: 28), // Qibla-like compass icon
                  ),
                ),
                Positioned(
                  top: 80,
                  left: 20,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(hijriDate, style: GoogleFonts.poppins(fontSize: 16, color: Colors.black)),
                      Text(gregorianDate, style: GoogleFonts.poppins(fontSize: 14, color: Colors.black54)),
                    ],
                  ),
                ),
                Positioned(
                  top: 80,
                  right: 20,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text("Upcoming", style: GoogleFonts.poppins(fontSize: 14, color: Colors.black54)),
                      Text(upcomingPrayer, style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black)),
                      Text(prayerTime, style: GoogleFonts.poppins(fontSize: 14, color: Colors.black54)),
                    ],
                  ),
                ),

              ],
            ),

            // Search Bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Search any topic....',
                  prefixIcon: Icon(Icons.search, color: Colors.black54),
                  suffixIcon: Icon(Icons.mic, color: Colors.black54),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide(color: Colors.black26),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          showBySurah = true;
                        });
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(vertical: 12),
                        decoration: BoxDecoration(
                          color: showBySurah ? Color(0xFFFF1085) : Colors.white,
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(color: Colors.black12),
                        ),
                        child: Center(
                          child: Text(
                            "By Surah",
                            style: TextStyle(
                              color: showBySurah ? Colors.white : Colors.black,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          showBySurah = false;
                        });
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(vertical: 12),
                        decoration: BoxDecoration(
                          color: !showBySurah ? Color(0xFFFF1085) : Colors.white,
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(color: Colors.black12),
                        ),
                        child: Center(
                          child: Text(
                            "Favourites",
                            style: TextStyle(
                              color: !showBySurah ? Colors.white : Colors.black,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 1. Last Seen
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 10),
                  child: Text(
                    "Last seen",
                    style: TextStyle(fontSize: 14, color: Colors.grey[700]),
                  ),
                ),

                // 2. Surah Button (Single Tile like the image)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15.0),
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 6,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        // Surah number with border
                        Container(
                          padding: EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.black12),
                            shape: BoxShape.circle,
                          ),
                          child: Text("1", style: TextStyle(fontWeight: FontWeight.bold)),
                        ),
                        SizedBox(width: 12),

                        // Arabic + English Name
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "ٱلْفَاتِحَة", // Arabic
                              style: TextStyle(
                                color: Colors.green,
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                              ),
                            ),
                            Text(
                              "Surah Al-Fatiha", // English
                              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                            ),
                          ],
                        ),
                        Spacer(),

                        // Heart Icon
                        Icon(Icons.favorite_border, color: Color(0xFFFF1085)),

                        SizedBox(width: 12),


                      ],
                    ),
                  ),
                ),

                // 3. Surah Heading
                Padding(
                  padding: const EdgeInsets.fromLTRB(15, 20, 0, 10),
                  child: Text(
                    "Surah",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ),

                // 4. List of Surah Buttons
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15.0),
                  child: Column(
                    children: [
                      for (var surah in (showBySurah
                          ? allSurahs
                          : allSurahs.where((s) => s['isFavourite']).toList()))
                        Padding(
                          padding: const EdgeInsets.only(bottom: 10.0),
                          child: GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => SurahDetailPage(
                                    id: surah['id'],
                                    arabic: surah['arabic'],
                                    english: surah['english'],
                                  ),
                                ),
                              );
                            },
                            child: Container(
                              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(15),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black12,
                                    blurRadius: 6,
                                    offset: Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    padding: EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                      border: Border.all(color: Colors.black12),
                                      shape: BoxShape.circle,
                                    ),
                                    child: Text("${surah['id']}", style: TextStyle(fontWeight: FontWeight.bold)),
                                  ),
                                  SizedBox(width: 12),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        surah['arabic'],
                                        style: TextStyle(
                                          color: Colors.green,
                                          fontWeight: FontWeight.w600,
                                          fontSize: 14,
                                        ),
                                      ),
                                      Text(
                                        "Surah ${surah['english']}",
                                        style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                                      ),
                                    ],
                                  ),
                                  Spacer(),
                                  GestureDetector(
                                    onTap: () => toggleFavourite(surah['id']),
                                    child: Icon(
                                      surah['isFavourite'] ? Icons.favorite : Icons.favorite_border,
                                      color: Color(0xFFFF1085),
                                    ),
                                  ),
                                  SizedBox(width: 12),

                                ],
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),

              ],
            )

          ],
        ),
      ),
          SlideTransition(
            position: _slideAnimation,
            child: Container(
              width: screenWidth * 0.7,
              height: screenHeight,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color(0xFFFAD0C4), // Light pink
                    Color(0xFFFF9A9E), // Medium pink
                    Color(0xFFFF00C3), // Vibrant pink
                  ],
                ),
              ),
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 40),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Align(
                    alignment: Alignment.topRight,
                    child: IconButton(
                      icon: Icon(Icons.arrow_back_ios_new, color: Colors.white),
                      onPressed: () {
                        setState(() {
                          isSidebarOpen = false;
                          _controller.reverse();
                        });
                      },
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Welcome,',
                    style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 4),
                  Text(
                    user?.email?.split('@')[0] ?? 'User',
                    style: TextStyle(color: Colors.white70, fontSize: 18),
                  ),
                  Spacer(),
                  ListTile(
                    onTap: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => LogoutScreen()),
                      );
                    },
                    leading: Icon(Icons.logout, color: Colors.white),
                    title: Text('Logout', style: TextStyle(color: Colors.white)),
                  ),
                  SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavBar(selectedIndex: 1),
    );
  }
}



class HadithPage extends StatefulWidget {
  @override
  _HadithPageState createState() => _HadithPageState();
}
class _HadithPageState extends State<HadithPage>  with SingleTickerProviderStateMixin {
  final user = FirebaseAuth.instance.currentUser;
  bool isSidebarOpen = false;
  late AnimationController _controller;
  late Animation<Offset> _slideAnimation;
  String hijriDate = "Loading...";
  String gregorianDate = "Loading...";
  String upcomingPrayer = "Maghrib"; // You can make this smarter
  String prayerTime = "Loading...";
  double birdX = 0.2; // Initial X position of the lead bird
  double birdY = 0.1; // Initial Y position of the lead bird

  int _selectedIndex = 0; // <-- Add this line

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: Duration(milliseconds: 300));
    _slideAnimation = Tween<Offset>(begin: Offset(-1.0, 0), end: Offset(0, 0)).animate(_controller);
    startBirdAnimation();
    getLocationAndFetchData();
  }
  Future<void> getLocationAndFetchData() async {
    bool serviceEnabled;
    LocationPermission permission;

    // Check location services
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      setState(() {
        hijriDate = "Location disabled";
        return;
      });
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        setState(() {
          hijriDate = "Permission denied";
          return;
        });
      }
    }

    if (permission == LocationPermission.deniedForever) {
      setState(() {
        hijriDate = "Permission denied forever";
        return;
      });
    }

    final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);

    fetchDateAndPrayerTime(position.latitude, position.longitude);
  }

  Future<void> fetchDateAndPrayerTime(double lat, double lon) async {
    final now = DateTime.now();
    final url =
        'https://api.aladhan.com/v1/timings/${now.millisecondsSinceEpoch ~/ 1000}?latitude=$lat&longitude=$lon&method=2';

    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final timings = data['data']['timings'];
        final date = data['data']['date'];

        final prayerOrder = [
          'Fajr',
          'Dhuhr',
          'Asr',
          'Maghrib',
          'Isha',
        ];

        DateTime? nextPrayerTime;
        String? nextPrayerName;

        for (var prayer in prayerOrder) {
          final timeStr = timings[prayer]; // e.g. "18:23"
          final parsedTime = DateFormat("HH:mm").parse(timeStr, true);
          final todayTime = DateTime(now.year, now.month, now.day, parsedTime.hour, parsedTime.minute);

          if (todayTime.isAfter(now)) {
            nextPrayerTime = todayTime;
            nextPrayerName = prayer;
            break;
          }
        }

        // If all passed, set tomorrow's Fajr
        if (nextPrayerTime == null) {
          nextPrayerName = 'Fajr';
          final timeStr = timings['Fajr'];
          final parsedTime = DateFormat("HH:mm").parse(timeStr, true);
          nextPrayerTime = DateTime(now.year, now.month, now.day + 1, parsedTime.hour, parsedTime.minute);
        }

        setState(() {
          hijriDate = "${date['hijri']['day']} ${date['hijri']['month']['en']}";
          gregorianDate = "${date['gregorian']['weekday']['en']}, ${date['gregorian']['date']}";
          upcomingPrayer = nextPrayerName!;
          prayerTime = DateFormat.jm().format(nextPrayerTime!);
        });
      } else {
        setState(() {
          hijriDate = "Error";
          gregorianDate = "Error";
          upcomingPrayer = "N/A";
          prayerTime = "N/A";
        });
      }
    } catch (e) {
      setState(() {
        hijriDate = "Error";
        gregorianDate = "Error";
        upcomingPrayer = "Error";
        prayerTime = "Error";
      });
    }
  }



  void startBirdAnimation() {
    Timer.periodic(Duration(milliseconds: 150), (timer) {
      setState(() {
        birdX += 0.02;
        birdY += (birdX % 0.05) * 0.02;

        if (birdX > 1.1) {
          birdX = -0.1;
        }
      });
    });
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }
  void toggleSidebar() {
    setState(() {
      isSidebarOpen = !isSidebarOpen;
      isSidebarOpen ? _controller.forward() : _controller.reverse();
    });
  }
  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [ SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Container(
                  height: screenHeight * 0.3,
                  width: screenWidth * 1.1,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.pink.shade300, Colors.pink.shade100],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                    image: DecorationImage(
                      image: AssetImage("assets/mosque (1).png"),
                      fit: BoxFit.cover,
                      opacity: 0.3,
                    ),
                  ),
                ),
                AnimatedPositioned(
                  duration: Duration(milliseconds: 100),
                  left: birdX * screenWidth,
                  top: birdY * screenHeight,
                  child: Icon(Icons.arrow_drop_up, color: Colors.black, size: 14),
                ),
                AnimatedPositioned(
                  duration: Duration(milliseconds: 110),
                  left: (birdX - 0.05) * screenWidth,
                  top: (birdY + 0.03) * screenHeight,
                  child: Icon(Icons.arrow_drop_up, color: Colors.black, size: 12),
                ),
                AnimatedPositioned(
                  duration: Duration(milliseconds: 110),
                  left: (birdX + 0.05) * screenWidth,
                  top: (birdY + 0.03) * screenHeight,
                  child: Icon(Icons.arrow_drop_up, color: Colors.black, size: 12),
                ),
                AnimatedPositioned(
                  duration: Duration(milliseconds: 120),
                  left: (birdX - 0.1) * screenWidth,
                  top: (birdY + 0.06) * screenHeight,
                  child: Icon(Icons.arrow_drop_up, color: Colors.black, size: 10),
                ),
                AnimatedPositioned(
                  duration: Duration(milliseconds: 120),
                  left: (birdX + 0.1) * screenWidth,
                  top: (birdY + 0.06) * screenHeight,
                  child: Icon(Icons.arrow_drop_up, color: Colors.black, size: 10),
                ),
                Positioned(
                  top: 40,
                  left: 15,
                  child: GestureDetector(
                    onTap: toggleSidebar,
                    child: Icon(Icons.menu, color: Colors.black, size: 28),
                  ),
                ),
                Positioned(
                  top: 40,
                  right: 15,
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => QiblaDirectionPage()),
                      );
                    },
                    child: Icon(Icons.explore, color: Colors.black, size: 28), // Qibla-like compass icon
                  ),
                ),
                Positioned(
                  top: 80,
                  left: 20,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(hijriDate, style: GoogleFonts.poppins(fontSize: 16, color: Colors.black)),
                      Text(gregorianDate, style: GoogleFonts.poppins(fontSize: 14, color: Colors.black54)),
                    ],
                  ),
                ),
                Positioned(
                  top: 80,
                  right: 20,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text("Upcoming", style: GoogleFonts.poppins(fontSize: 14, color: Colors.black54)),
                      Text(upcomingPrayer, style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black)),
                      Text(prayerTime, style: GoogleFonts.poppins(fontSize: 14, color: Colors.black54)),
                    ],
                  ),
                ),

              ],
            ),

            // Search Bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Search any topic....',
                  prefixIcon: Icon(Icons.search, color: Colors.black54),
                  suffixIcon: Icon(Icons.mic, color: Colors.black54),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide(color: Colors.black26),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 10.0),
              child: Center(
                child: Text(
                  "Sahah Sitta Books of Hadith",
                  style: GoogleFonts.poppins(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),

// Grid Buttons
      Padding(
        padding: const EdgeInsets.all(15.0),
        child: GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 3,
          crossAxisSpacing: 12,
          mainAxisSpacing: 20,
          children: List.generate(6, (index) {
            final titles = [
              "Sahih Bukhari",
              "Sahih Muslim",
              "Sunan Nisai",
              "Abu Dawood",
              "Tirmidhi",
              "Ibn e Majah"
              // placeholder titles
            ];
            final images = [
              "assets/Bukhari.png",
              "assets/Muslim.png",
              "assets/Nisai.png",
              "assets/Abu_Dawood.png",
              "assets/Tirmidhi.png",
              "assets/Majah.png" // placeholder images
            ];

            return GestureDetector(
              onTap: () {
                if (index == 0) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => SahihBukhariPage()),
                  );
                } else if (index == 1) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => SahihMuslimPage()),
                  );
                }
                else if (index == 2) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => SunanNisaiPage()),
                  );
                }
                else if (index == 3) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => AbuDawoodPage()),
                  );
                }
                else if (index == 4) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => TirmidhiPage()),
                  );
                }
                else if (index == 5) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => IbnMajahPage()),
                  );
                }
              },
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 6,
                      offset: Offset(2, 4),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    images[index].isNotEmpty
                        ? Image.asset(
                      images[index],
                      height: 70,
                      width: 70,
                    )
                        : const SizedBox(height: 70),
                    const SizedBox(height: 8),
                    Text(
                      titles[index],
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Colors.black87,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            );
          }),
        ),
       ),

          ],
        ),
      ),

          SlideTransition(
            position: _slideAnimation,
            child: Container(
              width: screenWidth * 0.7,
              height: screenHeight,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color(0xFFFAD0C4), // Light pink
                    Color(0xFFFF9A9E), // Medium pink
                    Color(0xFFFF00C3), // Vibrant pink
                  ],
                ),
              ),
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 40),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Align(
                    alignment: Alignment.topRight,
                    child: IconButton(
                      icon: Icon(Icons.arrow_back_ios_new, color: Colors.white),
                      onPressed: () {
                        setState(() {
                          isSidebarOpen = false;
                          _controller.reverse();
                        });
                      },
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Welcome,',
                    style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 4),
                  Text(
                    user?.email?.split('@')[0] ?? 'User',
                    style: TextStyle(color: Colors.white70, fontSize: 18),
                  ),
                  Spacer(),
                  ListTile(
                    onTap: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => LogoutScreen()),
                      );
                    },
                    leading: Icon(Icons.logout, color: Colors.white),
                    title: Text('Logout', style: TextStyle(color: Colors.white)),
                  ),
                  SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),

      bottomNavigationBar: BottomNavBar(selectedIndex: 2),
    );
  }
}




class AllahNamesPage extends StatefulWidget {
  @override
  _AllahNamesPageState createState() => _AllahNamesPageState();
}

class _AllahNamesPageState extends State<AllahNamesPage> {
  int currentPage = 0;

  final List<Map<String, String>> allahNames = [
    {"arabic": "ٱلرَّحْمَـٰنُ", "english": "The Most Merciful"},
    {"arabic": "ٱلرَّحِيمُ", "english": "The Most Compassionate"},
    {"arabic": "ٱلْمَلِكُ", "english": "The King and Owner of Dominion"},
    {"arabic": "ٱلْقُدُّوسُ", "english": "The Absolutely Pure"},
    {"arabic": "ٱلسَّلَامُ", "english": "The Source of Peace and Safety"},
    {"arabic": "ٱلْمُؤْمِنُ", "english": "The Giver of Faith and Security"},
    {"arabic": "ٱلْمُهَيْمِنُ", "english": "The Guardian, The Witness, The Overseer"},
    {"arabic": "ٱلْعَزِيزُ", "english": "The Almighty"},
    {"arabic": "ٱلْجَبَّارُ", "english": "The Compeller, The Restorer"},
    {"arabic": "ٱلْمُتَكَبِّرُ", "english": "The Supreme, The Majestic"},
    {"arabic": "ٱلْخَالِقُ", "english": "The Creator, The Maker"},
    {"arabic": "ٱلْبَارِئُ", "english": "The Evolver"},
    {"arabic": "ٱلْمُصَوِّرُ", "english": "The Fashioner"},
    {"arabic": "ٱلْغَفَّارُ", "english": "The Constant Forgiver"},
    {"arabic": "ٱلْقَهَّارُ", "english": "The All-Subduer"},
    {"arabic": "ٱلْوَهَّابُ", "english": "The Supreme Bestower"},
    {"arabic": "ٱلرَّزَّاقُ", "english": "The Provider"},
    {"arabic": "ٱلْفَتَّاحُ", "english": "The Supreme Opener"},
    {"arabic": "ٱلْعَلِيمُ", "english": "The All-Knowing"},
    {"arabic": "ٱلْقَابِضُ", "english": "The Withholder"},
    {"arabic": "ٱلْبَاسِطُ", "english": "The Extender"},
    {"arabic": "ٱلْخَافِضُ", "english": "The Reducer"},
    {"arabic": "ٱلرَّافِعُ", "english": "The Exalter, The Elevator"},
    {"arabic": "ٱلْمُعِزُّ", "english": "The Honourer, the Bestower"},
    {"arabic": "ٱلْمُذِلُّ", "english": "The Dishonourer"},
    {"arabic": "ٱلسَّمِيعُ", "english": "The All-Hearing"},
    {"arabic": "ٱلْبَصِيرُ", "english": "The All-Seeing"},
    {"arabic": "ٱلْحَكَمُ", "english": "The Impartial Judge"},
    {"arabic": "ٱلْعَدْلُ", "english": "The Utterly Just"},
    {"arabic": "ٱلْلَّطِيفُ", "english": "The Subtle One, The Most Gentle"},
    {"arabic": "ٱلْخَبِيرُ", "english": "The All-Aware"},
    {"arabic": "ٱلْحَلِيمُ", "english": "The Most Forbearing"},
    {"arabic": "ٱلْعَظِيمُ", "english": "The Magnificent, the Infinite"},
    {"arabic": "ٱلْغَفُورُ", "english": "The Great Forgiver"},
    {"arabic": "ٱلشَّكُورُ", "english": "The Most Appreciative"},
    {"arabic": "ٱلْعَلِيُّ", "english": "The Most High, the Exalted"},
    {"arabic": "ٱلْكَبِيرُ", "english": "The Most Great"},
    {"arabic": "ٱلْحَفِيظُ", "english": "The Preserver"},
    {"arabic": "ٱلْمُقِيتُ", "english": "The Sustainer"},
    {"arabic": "ٱلْحسِيبُ", "english": "The Reckoner"},
    {"arabic": "ٱلْجَلِيلُ", "english": "The Majestic"},
    {"arabic": "ٱلْكَرِيمُ", "english": "The Most Generous, The Most Esteemed"},
    {"arabic": "ٱلرَّقِيبُ", "english": "The Watchful"},
    {"arabic": "ٱلْمُجِيبُ", "english": "The Responsive One"},
    {"arabic": "ٱلْوَاسِعُ", "english": "The All-Encompassing, the Boundless"},
    {"arabic": "ٱلْحَكِيمُ", "english": "The All-Wise"},
    {"arabic": "ٱلْوَدُودُ", "english": "The Most Loving"},
    {"arabic": "ٱلْمَجِيدُ", "english": "The Glorious, the Most Honorable"},
    {"arabic": "ٱلْبَاعِثُ", "english": "The Infuser of New Life"},
    {"arabic": "ٱلشَّهِيدُ", "english": "The All-and-Ever Witnessing"},
    {"arabic": "ٱلْحَقُّ", "english": "The Absolute Truth"},
    {"arabic": "ٱلْوَكِيلُ", "english": "The Trustee, the Disposer of Affairs"},
    {"arabic": "ٱلْقَوِيُّ", "english": "The All-Strong"},
    {"arabic": "ٱلْمَتِينُ", "english": "The Firm One"},
    {"arabic": "ٱلْوَلِيُّ", "english": "The Sole Provider"},
    {"arabic": "ٱلْحَمِيدُ", "english": "The Praiseworthy"},
    {"arabic": "ٱلْمُحْصِي", "english": "The All-Enumerating, the Counter"},
    {"arabic": "ٱلْمُبْدِئُ", "english": "The Originator, the Initiator"},
    {"arabic": "ٱلْمُعِيدُ", "english": "The Restorer, the Reinstater"},
    {"arabic": "ٱلْمُحْيِي", "english": "The Giver of Life"},
    {"arabic": "ٱلْمُمِيتُ", "english": "The Creator of Death"},
    {"arabic": "ٱلْحَيُّ", "english": "The Ever-Living"},
    {"arabic": "ٱلْقَيُّومُ", "english": "The Sustainer, The Self-Subsisting"},
    {"arabic": "ٱلْوَاجِدُ", "english": "The Perceiver"},
    {"arabic": "ٱلْمَاجِدُ", "english": "The Glorious, the Most Honorable"},
    {"arabic": "ٱلْواحِدُ", "english": "The Only One"},
    {"arabic": "ٱلْأَحَدُ", "english": "The Indivisible, the Absolute"},
    {"arabic": "ٱلصَّمَدُ", "english": "The Self-Sufficient, the Impregnable"},
    {"arabic": "ٱلْقَادِرُ", "english": "The Omnipotent"},
    {"arabic": "ٱلْمُقْتَدِرُ", "english": "The Creator of All Power"},
    {"arabic": "ٱلْمُقَدِّمُ", "english": "The Expediter"},
    {"arabic": "ٱلْمُؤَخِّرُ", "english": "The Delayer"},
    {"arabic": "ٱلأوَّلُ", "english": "The First"},
    {"arabic": "ٱلآخِرُ", "english": "The Last"},
    {"arabic": "ٱلظَّاهِرُ", "english": "The Manifest"},
    {"arabic": "ٱلْبَاطِنُ", "english": "The Hidden One, Knower of the Hidden"},
    {"arabic": "ٱلْوَالِي", "english": "The Sole Governor"},
    {"arabic": "ٱلْمُتَعَالِي", "english": "The Self Exalted"},
    {"arabic": "ٱلْبَرُّ", "english": "The Source of All Goodness"},
    {"arabic": "ٱلتَّوَابُ", "english": "The Ever-Accepter of Repentance"},
    {"arabic": "ٱلْمُنْتَقِمُ", "english": "The Avenger"},
    {"arabic": "ٱلْعَفُوُ", "english": "The Supreme Pardoner"},
    {"arabic": "ٱلرَّؤُوفُ", "english": "The Most Kind"},
    {"arabic": "مَالِكُ ٱلْمُلْكُ", "english": "Master and King of the Kingdom"},
    {"arabic": "ذُوالْجَلاَلِ وَالإكْرَامِ", "english": "Lord of Glory and Honour, Lord of Majesty and Generosity"},
    {"arabic": "ٱلْمُقْسِطُ", "english": "The Just One"},
    {"arabic": "ٱلْجَامِعُ", "english": "The Gatherer, the Uniter"},
    {"arabic": "ٱلْغَنِيُّ", "english": "The Self-Sufficient, the Wealthy"},
    {"arabic": "ٱلْمُغْنِيُّ", "english": "The Enricher"},
    {"arabic": "ٱلْمَانِعُ", "english": "The Withholder"},
    {"arabic": "ٱلضَّارَ", "english": "The Distresser"},
    {"arabic": "ٱلنَّافِعُ", "english": "The Propitious, the Benefactor"},
    {"arabic": "ٱلنُّورُ", "english": "The Light, the Illuminator"},
    {"arabic": "ٱلْهَادِي", "english": "The Guide"},
    {"arabic": "ٱلْبَدِيعُ", "english": "Incomparable Originator"},
    {"arabic": "ٱلْبَاقِي", "english": "The Everlasting"},
    {"arabic": "ٱلْوَارِثُ", "english": "The Inheritor, the Heir"},
    {"arabic": "ٱلرَّشِيدُ", "english": "The Guide, Infallible Teacher and Knower"},
    {"arabic": "ٱلصَّبُورُ", "english": "The Most Patient"}
  ];

  @override
  Widget build(BuildContext context) {
    const namesPerPage = 12;
    int totalPages = (allahNames.length / namesPerPage).ceil();

    List<Map<String, String>> namesToDisplay = allahNames
        .skip(currentPage * namesPerPage)
        .take(namesPerPage)
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('99 Names of Allah'),
        backgroundColor: Colors.pinkAccent,
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            double screenWidth = constraints.maxWidth;
            int crossAxisCount = screenWidth > 600 ? 4 : 3;
            double aspectRatio = screenWidth > 600 ? 1.1 : 0.95;

            return Column(
              children: [
                Expanded(
                  child: GridView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: namesToDisplay.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: crossAxisCount,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: aspectRatio,
                    ),
                    itemBuilder: (context, index) {
                      final name = namesToDisplay[index];
                      return Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(18),
                          boxShadow: const [
                            BoxShadow(
                              color: Colors.black12,
                              blurRadius: 8,
                              offset: Offset(2, 4),
                            ),
                          ],
                        ),
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              name["arabic"]!,
                              style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              name["english"]!,
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                                color: Colors.pink,
                              ),
                              textAlign: TextAlign.center,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(totalPages, (index) {
                    return Container(
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: currentPage == index
                            ? Colors.pinkAccent
                            : Colors.grey.shade400,
                      ),
                    );
                  }),
                ),
                const SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      ElevatedButton(
                        onPressed: currentPage > 0
                            ? () {
                          setState(() {
                            currentPage--;
                          });
                        }
                            : null,
                        child: const Text('Previous'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.pinkAccent,
                          foregroundColor: Colors.white,
                        ),
                      ),
                      ElevatedButton(
                        onPressed: (currentPage + 1) < totalPages
                            ? () {
                          setState(() {
                            currentPage++;
                          });
                        }
                            : null,
                        child: const Text('Next'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.pinkAccent,
                          foregroundColor: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}




class HistoryPage extends StatefulWidget {
  @override
  _HistoryPageState createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> with SingleTickerProviderStateMixin {
  final user = FirebaseAuth.instance.currentUser;
  bool isSidebarOpen = false;
  late AnimationController _controller;
  late Animation<Offset> _slideAnimation;
  String hijriDate = "Loading...";
  String gregorianDate = "Loading...";
  String upcomingPrayer = "Maghrib"; // You can make this smarter
  String prayerTime = "Loading...";
  double birdX = 0.2; // Initial X position of the lead bird
  double birdY = 0.1; // Initial Y position of the lead bird

  int _selectedIndex = 0; // <-- Add this line

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: Duration(milliseconds: 300));
    _slideAnimation = Tween<Offset>(begin: Offset(-1.0, 0), end: Offset(0, 0)).animate(_controller);
    startBirdAnimation();
    getLocationAndFetchData();
  }
  Future<void> getLocationAndFetchData() async {
    bool serviceEnabled;
    LocationPermission permission;

    // Check location services
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      setState(() {
        hijriDate = "Location disabled";
        return;
      });
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        setState(() {
          hijriDate = "Permission denied";
          return;
        });
      }
    }

    if (permission == LocationPermission.deniedForever) {
      setState(() {
        hijriDate = "Permission denied forever";
        return;
      });
    }

    final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);

    fetchDateAndPrayerTime(position.latitude, position.longitude);
  }

  Future<void> fetchDateAndPrayerTime(double lat, double lon) async {
    final now = DateTime.now();
    final url =
        'https://api.aladhan.com/v1/timings/${now.millisecondsSinceEpoch ~/ 1000}?latitude=$lat&longitude=$lon&method=2';

    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final timings = data['data']['timings'];
        final date = data['data']['date'];

        final prayerOrder = [
          'Fajr',
          'Dhuhr',
          'Asr',
          'Maghrib',
          'Isha',
        ];

        DateTime? nextPrayerTime;
        String? nextPrayerName;

        for (var prayer in prayerOrder) {
          final timeStr = timings[prayer]; // e.g. "18:23"
          final parsedTime = DateFormat("HH:mm").parse(timeStr, true);
          final todayTime = DateTime(now.year, now.month, now.day, parsedTime.hour, parsedTime.minute);

          if (todayTime.isAfter(now)) {
            nextPrayerTime = todayTime;
            nextPrayerName = prayer;
            break;
          }
        }

        // If all passed, set tomorrow's Fajr
        if (nextPrayerTime == null) {
          nextPrayerName = 'Fajr';
          final timeStr = timings['Fajr'];
          final parsedTime = DateFormat("HH:mm").parse(timeStr, true);
          nextPrayerTime = DateTime(now.year, now.month, now.day + 1, parsedTime.hour, parsedTime.minute);
        }

        setState(() {
          hijriDate = "${date['hijri']['day']} ${date['hijri']['month']['en']}";
          gregorianDate = "${date['gregorian']['weekday']['en']}, ${date['gregorian']['date']}";
          upcomingPrayer = nextPrayerName!;
          prayerTime = DateFormat.jm().format(nextPrayerTime!);
        });
      } else {
        setState(() {
          hijriDate = "Error";
          gregorianDate = "Error";
          upcomingPrayer = "N/A";
          prayerTime = "N/A";
        });
      }
    } catch (e) {
      setState(() {
        hijriDate = "Error";
        gregorianDate = "Error";
        upcomingPrayer = "Error";
        prayerTime = "Error";
      });
    }
  }

  void startBirdAnimation() {
    Timer.periodic(Duration(milliseconds: 150), (timer) {
      setState(() {
        birdX += 0.02;
        birdY += (birdX % 0.05) * 0.02;

        if (birdX > 1.1) {
          birdX = -0.1;
        }
      });
    });
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }
  void toggleSidebar() {
    setState(() {
      isSidebarOpen = !isSidebarOpen;
      isSidebarOpen ? _controller.forward() : _controller.reverse();
    });
  }
  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [ SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Container(
                  height: screenHeight * 0.3,
                  width: screenWidth * 1.1,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.pink.shade300, Colors.pink.shade100],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                    image: DecorationImage(
                      image: AssetImage("assets/mosque (1).png"),
                      fit: BoxFit.cover,
                      opacity: 0.3,
                    ),
                  ),
                ),
                AnimatedPositioned(
                  duration: Duration(milliseconds: 100),
                  left: birdX * screenWidth,
                  top: birdY * screenHeight,
                  child: Icon(Icons.arrow_drop_up, color: Colors.black, size: 14),
                ),
                AnimatedPositioned(
                  duration: Duration(milliseconds: 110),
                  left: (birdX - 0.05) * screenWidth,
                  top: (birdY + 0.03) * screenHeight,
                  child: Icon(Icons.arrow_drop_up, color: Colors.black, size: 12),
                ),
                AnimatedPositioned(
                  duration: Duration(milliseconds: 110),
                  left: (birdX + 0.05) * screenWidth,
                  top: (birdY + 0.03) * screenHeight,
                  child: Icon(Icons.arrow_drop_up, color: Colors.black, size: 12),
                ),
                AnimatedPositioned(
                  duration: Duration(milliseconds: 120),
                  left: (birdX - 0.1) * screenWidth,
                  top: (birdY + 0.06) * screenHeight,
                  child: Icon(Icons.arrow_drop_up, color: Colors.black, size: 10),
                ),
                AnimatedPositioned(
                  duration: Duration(milliseconds: 120),
                  left: (birdX + 0.1) * screenWidth,
                  top: (birdY + 0.06) * screenHeight,
                  child: Icon(Icons.arrow_drop_up, color: Colors.black, size: 10),
                ),
                Positioned(
                  top: 40,
                  left: 15,
                  child: GestureDetector(
                    onTap: toggleSidebar,
                    child: Icon(Icons.menu, color: Colors.black, size: 28),
                  ),
                ),
                Positioned(
                  top: 40,
                  right: 15,
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => QiblaDirectionPage()),
                      );
                    },
                    child: Icon(Icons.explore, color: Colors.black, size: 28), // Qibla-like compass icon
                  ),
                ),
                Positioned(
                  top: 80,
                  left: 20,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(hijriDate, style: GoogleFonts.poppins(fontSize: 16, color: Colors.black)),
                      Text(gregorianDate, style: GoogleFonts.poppins(fontSize: 14, color: Colors.black54)),
                    ],
                  ),
                ),
                Positioned(
                  top: 80,
                  right: 20,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text("Upcoming", style: GoogleFonts.poppins(fontSize: 14, color: Colors.black54)),
                      Text(upcomingPrayer, style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black)),
                      Text(prayerTime, style: GoogleFonts.poppins(fontSize: 14, color: Colors.black54)),
                    ],
                  ),
                ),

              ],
            ),

            // Search Bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Search any topic....',
                  prefixIcon: Icon(Icons.search, color: Colors.black54),
                  suffixIcon: Icon(Icons.mic, color: Colors.black54),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide(color: Colors.black26),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 10.0),
              child: Center(
                child: Text(
                  "Learn About the History of Islam",
                  style: GoogleFonts.poppins(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),

// Grid Buttons
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: GridView.count(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                crossAxisCount: 3,
                crossAxisSpacing: 12,
                mainAxisSpacing: 20,
                children: List.generate(6, (index) {
                  final titles = ["Ibrahim A.s", "Musa A.s", "Adam A.s", "Battle of Badr", "Battle of Uhud", "Khandaq"];
                  final images = [
                    "assets/Ibrahim.png",
                    "assets/Musa.png",
                    "assets/Adam.jpg",
                    "assets/Badr.jpg",
                    "assets/Uhud.jpg",
                    "assets/Khandaq.jpg"
                  ];

                  return GestureDetector(
                    onTap: () {
                      switch (index) {
                        case 0:
                          Navigator.push(context, MaterialPageRoute(builder: (context) => IbrahimPage()));
                          break;
                        case 1:
                          Navigator.push(context, MaterialPageRoute(builder: (context) => MusaPage()));
                          break;
                        case 2:
                          Navigator.push(context, MaterialPageRoute(builder: (context) => AdamPage()));
                          break;
                        case 3:
                          Navigator.push(context, MaterialPageRoute(builder: (context) => BadrPage()));
                          break;
                        case 4:
                          Navigator.push(context, MaterialPageRoute(builder: (context) => HajjPage()));
                          break;
                        case 5:
                          Navigator.push(context, MaterialPageRoute(builder: (context) => JanazahPage()));
                          break;
                      }
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black26,
                            blurRadius: 6,
                            offset: Offset(2, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            images[index],
                            height: 70,
                            width: 70,
                          ),
                          SizedBox(height: 8),
                          Text(
                            titles[index],
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: Colors.black87,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ),
            ),

          ],
        ),
      ),
          SlideTransition(
            position: _slideAnimation,
            child: Container(
              width: screenWidth * 0.7,
              height: screenHeight,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color(0xFFFAD0C4), // Light pink
                    Color(0xFFFF9A9E), // Medium pink
                    Color(0xFFFF00C3), // Vibrant pink
                  ],
                ),
              ),
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 40),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Align(
                    alignment: Alignment.topRight,
                    child: IconButton(
                      icon: Icon(Icons.arrow_back_ios_new, color: Colors.white),
                      onPressed: () {
                        setState(() {
                          isSidebarOpen = false;
                          _controller.reverse();
                        });
                      },
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Welcome,',
                    style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 4),
                  Text(
                    user?.email?.split('@')[0] ?? 'User',
                    style: TextStyle(color: Colors.white70, fontSize: 18),
                  ),
                  Spacer(),
                  ListTile(
                    onTap: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => LogoutScreen()),
                      );
                    },
                    leading: Icon(Icons.logout, color: Colors.white),
                    title: Text('Logout', style: TextStyle(color: Colors.white)),
                  ),
                  SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavBar(selectedIndex: 0),
    );
  }
}

class IbrahimPage extends StatefulWidget {
  @override
  _IbrahimPageState createState() => _IbrahimPageState();
}

class _IbrahimPageState extends State<IbrahimPage> {
  late YoutubePlayerController _controller;
  bool videoWatched = false;
  bool submitted = false;
  int score = 0;

  List<int> selectedAnswers = [-1, -1, -1];
  final List<int> correctAnswers = [1, 1, 1]; // Assume correct options

  @override
  void initState() {
    super.initState();
    _controller = YoutubePlayerController(
      initialVideoId: 'Xl5PLgjcJkE',
      flags: YoutubePlayerFlags(
        autoPlay: false,
        mute: false,
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    if (submitted) {
      int stars = score == 3
          ? 3
          : score == 2
          ? 2
          : 1;

      return Scaffold(
        appBar: AppBar(title: Text("Prophet Ibrahim عَلَیهِ‌السَّلام")),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(3, (index) {
                  return Icon(
                    Icons.star,
                    size: 40,
                    color: index < stars ? Colors.amber : Colors.grey.shade300,
                  );
                }),
              ),
              SizedBox(height: 20),
              Image.asset("assets/cartoon_prayer.png", height: 120),
              SizedBox(height: 20),
              Text("You Have Scored :",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
              Text("$score out of 3 STARS",
                  style: TextStyle(fontSize: 18, color: Colors.orange)),
              SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.pink),
                onPressed: () {
                  setState(() {
                    submitted = false;
                    score = 0;
                    selectedAnswers = [-1, -1, -1];
                  });
                },
                child: Text(
                  "Try Again",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text("Prophet Ibrahim عَلَیهِ‌السَّلام")),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.pink, width: 3),
                borderRadius: BorderRadius.circular(20),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: YoutubePlayer(
                  controller: _controller,
                  showVideoProgressIndicator: true,
                  progressIndicatorColor: Colors.pink,
                ),
              ),
            ),
            SizedBox(height: 20),
            Text("Have you watched the video?"),
            ElevatedButton(
              onPressed: () => setState(() => videoWatched = true),
              child: Text("Yes"),
            ),
            SizedBox(height: 30),
            if (videoWatched) ...[
              Text("Assessments", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              SizedBox(height: 10),
              _buildQuestion(
                0,
                "What was Prophet Ibrahim (A.S.) known for in his early life?",
                ["Being a king", "Opposing idol worship", "Leading an army", "Writing scriptures"],
              ),
              _buildQuestion(
                1,
                "Which test did Allah give Prophet Ibrahim involving his son?",
                ["Build a mosque", "Sacrifice his son", "Travel to Makkah", "Fast for 40 days"],
              ),
              _buildQuestion(
                2,
                "Who was the son of Prophet Ibrahim (A.S.) that he was willing to sacrifice?",
                ["Ishaq (Isaac)", "Ismail (Ishmael)", "Yusuf (Joseph)", "Musa (Moses)"],
              ),
              SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.pink),
                onPressed: () {
                  int correct = 0;
                  for (int i = 0; i < correctAnswers.length; i++) {
                    if (selectedAnswers[i] == correctAnswers[i]) correct++;
                  }
                  setState(() {
                    score = correct;
                    submitted = true;
                  });
                },
                child: Text("Submit Results" , style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
                ),
              )
            ]
          ],
        ),
      ),
    );
  }

  Widget _buildQuestion(int index, String question, List<String> options) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 16),
        Text(question),
        ...List.generate(options.length, (i) {
          return RadioListTile(
            title: Text(options[i]),
            value: i,
            groupValue: selectedAnswers[index],
            onChanged: (val) {
              setState(() {
                selectedAnswers[index] = val!;
              });
            },
          );
        })
      ],
    );
  }
}


class MusaPage extends StatefulWidget {
  @override
  _MusaPageState createState() => _MusaPageState();
}

class _MusaPageState extends State<MusaPage> {
  late YoutubePlayerController _controller;
  bool videoWatched = false;
  bool submitted = false;
  int score = 0;

  List<int> selectedAnswers = [-1, -1, -1];
  final List<int> correctAnswers = [0, 0, 2];// Assume correct options

  @override
  void initState() {
    super.initState();
    _controller = YoutubePlayerController(
      initialVideoId: 'vjQEHpfRK5w',
      flags: YoutubePlayerFlags(
        autoPlay: false,
        mute: false,
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    if (submitted) {
      int stars = score == 3
          ? 3
          : score == 2
          ? 2
          : 1;

      return Scaffold(
        appBar: AppBar(title: Text("Prophet Musa عَلَیهِ‌السَّلام")),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(3, (index) {
                  return Icon(
                    Icons.star,
                    size: 40,
                    color: index < stars ? Colors.amber : Colors.grey.shade300,
                  );
                }),
              ),
              SizedBox(height: 20),
              Image.asset("assets/cartoon_prayer.png", height: 120),
              SizedBox(height: 20),
              Text("You Have Scored :",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
              Text("$score out of 3 STARS",
                  style: TextStyle(fontSize: 18, color: Colors.orange)),
              SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.pink),
                onPressed: () {
                  setState(() {
                    submitted = false;
                    score = 0;
                    selectedAnswers = [-1, -1, -1];
                  });
                },
                child: Text(
                  "Try Again",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text("Prophet Musa عَلَیهِ‌السَّلام")),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.pink, width: 3),
                borderRadius: BorderRadius.circular(20),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: YoutubePlayer(
                  controller: _controller,
                  showVideoProgressIndicator: true,
                  progressIndicatorColor: Colors.pink,
                ),
              ),
            ),
            SizedBox(height: 20),
            Text("Have you watched the video?"),
            ElevatedButton(
              onPressed: () => setState(() => videoWatched = true),
              child: Text("Yes"),
            ),
            SizedBox(height: 30),
            if (videoWatched) ...[
              Text("Assessments", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              SizedBox(height: 10),
              _buildQuestion(
                0,
                "Who was the Pharaoh during the time of Prophet Musa (A.S.)?",
                ["Fir'aun", "Namrud", "Qaroon", "Abu Lahab"],
              ),
              _buildQuestion(
                1,
                "What miracle did Prophet Musa (A.S.) perform with his staff?",
                ["Turned it into a serpent", "Healed the sick", "Made it rain", "Lit a fire"],
              ),
              _buildQuestion(
                2,
                "What was revealed to Prophet Musa (A.S.) on Mount Sinai?",
                ["The Psalms", "The Gospel", "The Torah", "The Quran"],
              ),
              SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.pink),
                onPressed: () {
                  int correct = 0;
                  for (int i = 0; i < correctAnswers.length; i++) {
                    if (selectedAnswers[i] == correctAnswers[i]) correct++;
                  }
                  setState(() {
                    score = correct;
                    submitted = true;
                  });
                },
                child: Text("Submit Results" , style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
                ),
              )
            ]
          ],
        ),
      ),
    );
  }

  Widget _buildQuestion(int index, String question, List<String> options) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 16),
        Text(question),
        ...List.generate(options.length, (i) {
          return RadioListTile(
            title: Text(options[i]),
            value: i,
            groupValue: selectedAnswers[index],
            onChanged: (val) {
              setState(() {
                selectedAnswers[index] = val!;
              });
            },
          );
        })
      ],
    );
  }
}

class AdamPage extends StatefulWidget {
  @override
  _AdamPageState createState() => _AdamPageState();
}

class _AdamPageState extends State<AdamPage> {
  late YoutubePlayerController _controller;
  bool videoWatched = false;
  bool submitted = false;
  int score = 0;

  List<int> selectedAnswers = [-1, -1, -1];
  final List<int> correctAnswers = [2, 1, 1]; // Assume correct options

  @override
  void initState() {
    super.initState();
    _controller = YoutubePlayerController(
      initialVideoId: 'ELEJb05ed1w',
      flags: YoutubePlayerFlags(
        autoPlay: false,
        mute: false,
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    if (submitted) {
      int stars = score == 3
          ? 3
          : score == 2
          ? 2
          : 1;

      return Scaffold(
        appBar: AppBar(title: Text("Prophet Adam عَلَیهِ‌السَّلام")),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(3, (index) {
                  return Icon(
                    Icons.star,
                    size: 40,
                    color: index < stars ? Colors.amber : Colors.grey.shade300,
                  );
                }),
              ),
              SizedBox(height: 20),
              Image.asset("assets/cartoon_prayer.png", height: 120),
              SizedBox(height: 20),
              Text("You Have Scored :",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
              Text("$score out of 3 STARS",
                  style: TextStyle(fontSize: 18, color: Colors.orange)),
              SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.pink),
                onPressed: () {
                  setState(() {
                    submitted = false;
                    score = 0;
                    selectedAnswers = [-1, -1, -1];
                  });
                },
                child: Text(
                  "Try Again",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text("Prophet Adam عَلَیهِ‌السَّلام")),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.pink, width: 3),
                borderRadius: BorderRadius.circular(20),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: YoutubePlayer(
                  controller: _controller,
                  showVideoProgressIndicator: true,
                  progressIndicatorColor: Colors.pink,
                ),
              ),
            ),
            SizedBox(height: 20),
            Text("Have you watched the video?"),
            ElevatedButton(
              onPressed: () => setState(() => videoWatched = true),
              child: Text("Yes"),
            ),
            SizedBox(height: 30),
            if (videoWatched) ...[
              Text("Assessments", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              SizedBox(height: 10),
              _buildQuestion(
                0,
                "Who was the first human created by Allah?",
                ["Prophet Ibrahim (A.S.)", "Prophet Nuh (A.S.)", "Prophet Adam (A.S.)", "Prophet Musa (A.S.)"],
              ),
              _buildQuestion(
                1,
                "Who was created from Prophet Adam’s rib to be his companion?",
                ["Maryam", "Hawa (Eve)", "Aisha", "Fatimah"],
              ),
              _buildQuestion(
                2,
                "Why was Prophet Adam (A.S.) sent down to Earth?",
                ["To rule over angels", "He disobeyed Allah by eating from the forbidden tree", "He asked to live on Earth", "He was banished by Shaytan"],
              ),
              SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.pink),
                onPressed: () {
                  int correct = 0;
                  for (int i = 0; i < correctAnswers.length; i++) {
                    if (selectedAnswers[i] == correctAnswers[i]) correct++;
                  }
                  setState(() {
                    score = correct;
                    submitted = true;
                  });
                },
                child: Text("Submit Results" , style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
                ),
              )
            ]
          ],
        ),
      ),
    );
  }

  Widget _buildQuestion(int index, String question, List<String> options) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 16),
        Text(question),
        ...List.generate(options.length, (i) {
          return RadioListTile(
            title: Text(options[i]),
            value: i,
            groupValue: selectedAnswers[index],
            onChanged: (val) {
              setState(() {
                selectedAnswers[index] = val!;
              });
            },
          );
        })
      ],
    );
  }
}


class BadrPage extends StatefulWidget {
  @override
  _BadrPageState createState() => _BadrPageState();
}

class _BadrPageState extends State<BadrPage> {
  late YoutubePlayerController _controller;
  bool videoWatched = false;
  bool submitted = false;
  int score = 0;

  List<int> selectedAnswers = [-1, -1, -1];
  final List<int> correctAnswers = [1, 0, 1]; // Assume correct options

  @override
  void initState() {
    super.initState();
    _controller = YoutubePlayerController(
      initialVideoId: 'rPrns66viYU',
      flags: YoutubePlayerFlags(
        autoPlay: false,
        mute: false,
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    if (submitted) {
      int stars = score == 3
          ? 3
          : score == 2
          ? 2
          : 1;

      return Scaffold(
        appBar: AppBar(title: Text("Battle of Badr ")),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(3, (index) {
                  return Icon(
                    Icons.star,
                    size: 40,
                    color: index < stars ? Colors.amber : Colors.grey.shade300,
                  );
                }),
              ),
              SizedBox(height: 20),
              Image.asset("assets/cartoon_prayer.png", height: 120),
              SizedBox(height: 20),
              Text("You Have Scored :",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
              Text("$score out of 3 STARS",
                  style: TextStyle(fontSize: 18, color: Colors.orange)),
              SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.pink),
                onPressed: () {
                  setState(() {
                    submitted = false;
                    score = 0;
                    selectedAnswers = [-1, -1, -1];
                  });
                },
                child: Text(
                  "Try Again",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text("Battle of Badr ")),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.pink, width: 3),
                borderRadius: BorderRadius.circular(20),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: YoutubePlayer(
                  controller: _controller,
                  showVideoProgressIndicator: true,
                  progressIndicatorColor: Colors.pink,
                ),
              ),
            ),
            SizedBox(height: 20),
            Text("Have you watched the video?"),
            ElevatedButton(
              onPressed: () => setState(() => videoWatched = true),
              child: Text("Yes"),
            ),
            SizedBox(height: 30),
            if (videoWatched) ...[
              Text("Assessments", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              SizedBox(height: 10),
              _buildQuestion(
                0,
                "In which year did the Battle of Badr take place?",
                ["1st Hijri", "2nd Hijri", "3rd Hijri", "4th Hijri"],
              ),
              _buildQuestion(
                1,
                "How many Muslims fought in the Battle of Badr?",
                ["313", "1000", "500", "700"],
              ),
              _buildQuestion(
                2,
                "What was the significance of the Battle of Badr?",
                ["It ended all battles", "It marked the first major victory of Muslims", "It was a trade agreement", "It was the last sermon of the Prophet (PBUH)"],
              ),
              SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.pink),
                onPressed: () {
                  int correct = 0;
                  for (int i = 0; i < correctAnswers.length; i++) {
                    if (selectedAnswers[i] == correctAnswers[i]) correct++;
                  }
                  setState(() {
                    score = correct;
                    submitted = true;
                  });
                },
                child: Text("Submit Results" , style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
                ),
              )
            ]
          ],
        ),
      ),
    );
  }

  Widget _buildQuestion(int index, String question, List<String> options) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 16),
        Text(question),
        ...List.generate(options.length, (i) {
          return RadioListTile(
            title: Text(options[i]),
            value: i,
            groupValue: selectedAnswers[index],
            onChanged: (val) {
              setState(() {
                selectedAnswers[index] = val!;
              });
            },
          );
        })
      ],
    );
  }
}



class AIAssistantPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container();

  }
}
class DonatePage extends StatelessWidget {
  final List<Map<String, String>> welfareAccounts = [
    {
      'name': 'Islamic Relief Worldwide',
      'bank': 'Standard Chartered Bank',
      'account': 'PK90 SCBL 0000 1234 5678 9000',
    },
    {
      'name': 'Helping Hands Trust',
      'bank': 'Meezan Bank',
      'account': 'PK13 MEZN 0011 1122 3344 5566',
    },
    {
      'name': 'Ummah Welfare Society',
      'bank': 'Al Baraka Bank',
      'account': 'PK54 ALBK 0000 8765 4321 1001',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Donate Us'),
        backgroundColor: Colors.pinkAccent,
      ),
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.white, Color(0xFFFDE8F3)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 20),
              const Text(
                "Support Welfare Groups Helping Islam",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.pinkAccent,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                "These are trusted welfare societies working globally to serve humanity and spread Islamic values. You may directly support them through the following bank accounts:",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 20),

              // Bank Account Info Cards
              ...welfareAccounts.map((account) => Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                elevation: 6,
                margin: const EdgeInsets.symmetric(vertical: 10),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        account['name']!,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.pinkAccent,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text("Bank: ${account['bank']}"),
                      Text("Account No: ${account['account']}"),
                    ],
                  ),
                ),
              )),

              const SizedBox(height: 30),
              const Text(
                "JazakAllah Khair for your kindness and support!",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 14,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class IslamBuddyPage extends StatelessWidget {
  @override
Widget build(BuildContext context) {
  return Container();

} }



class BottomNavBar extends StatelessWidget {
  final int selectedIndex;

  BottomNavBar({required this.selectedIndex});

  void _handleNavigation(int index, BuildContext context) {
    switch (index) {
      case 0:
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => MainScreen()),
        );
        break;
      case 1:
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => QuranPage()),
        );
        break;
      case 2:
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => HadithPage()),
        );
        break;
        case 3:
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => ChatScreen()),
        );
        break;

    }
  }

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: selectedIndex,
      selectedItemColor: Colors.purple,
      unselectedItemColor: Colors.grey,
      onTap: (index) => _handleNavigation(index, context),
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: 'Home',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.book),
          label: 'Quran',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.menu_book),
          label: 'Hadith',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.chat_bubble_outline),
          label: 'Chatbot',
        ),
      ],
    );
  }
}

class QiblaDirectionPage extends StatefulWidget {
  @override
  _QiblaDirectionPageState createState() => _QiblaDirectionPageState();
}

class _QiblaDirectionPageState extends State<QiblaDirectionPage> {
  double? _qiblaDirection;
  double? _deviceHeading;
  bool _hasPermission = false;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _initialize();
  }

  Future<void> _initialize() async {
    final permission = await _handleLocationPermission();
    if (!permission) return;

    final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);
    await _fetchQiblaDirection(position.latitude, position.longitude);

    FlutterCompass.events?.listen((event) {
      setState(() {
        _deviceHeading = event.heading;
      });
    });
  }

  Future<bool> _handleLocationPermission() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      setState(() {
        _hasPermission = false;
        _loading = false;
      });
      return false;
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        setState(() {
          _hasPermission = false;
          _loading = false;
        });
        return false;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      setState(() {
        _hasPermission = false;
        _loading = false;
      });
      return false;
    }

    setState(() {
      _hasPermission = true;
    });
    return true;
  }

  Future<void> _fetchQiblaDirection(double lat, double lon) async {
    final url = 'https://api.aladhan.com/v1/qibla/$lat/$lon';

    try {
      final response = await http.get(Uri.parse(url));
      final data = json.decode(response.body);

      if (data['code'] == 200) {
        setState(() {
          _qiblaDirection = data['data']['direction']?.toDouble();
          _loading = false;
        });
      } else {
        setState(() {
          _qiblaDirection = null;
          _loading = false;
        });
      }
    } catch (e) {
      setState(() {
        _qiblaDirection = null;
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Qibla Direction'),
        backgroundColor: Colors.purple.shade700,
        centerTitle: true,
      ),
      body: _loading
          ? Center(child: CircularProgressIndicator())
          : !_hasPermission
          ? _noPermissionWidget()
          : _qiblaDirection == null
          ? _errorWidget()
          : _qiblaCompass(),
    );
  }

  Widget _noPermissionWidget() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.location_off, size: 80, color: Colors.grey),
          SizedBox(height: 20),
          Text(
            "Location permission required for Qibla direction.",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16),
          ),
          SizedBox(height: 20),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.purple,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            onPressed: () {
              setState(() {
                _loading = true;
              });
              _initialize();
            },
            child: Text("Grant Permission"),
          ),
        ],
      ),
    );
  }

  Widget _errorWidget() {
    return Center(
      child: Text(
        "Error fetching Qibla direction.",
        style: TextStyle(color: Colors.red, fontSize: 16),
      ),
    );
  }

  Widget _qiblaCompass() {
    double angle = ((_qiblaDirection ?? 0) - (_deviceHeading ?? 0)) * (math.pi / 180);

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "Face the arrow towards Qibla",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
          SizedBox(height: 30),
          Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: 250,
                height: 250,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: SweepGradient(
                    colors: [
                      Colors.purple.shade100,
                      Colors.purple.shade200,
                      Colors.purple.shade300,
                      Colors.purple.shade100,
                    ],
                    startAngle: 0.0,
                    endAngle: 2 * math.pi,
                    tileMode: TileMode.repeated,
                  ),
                ),
              ),
              Container(
                width: 230,
                height: 230,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
              ),
              Transform.rotate(
                angle: angle,
                child: Column(
                  children: [
                    Icon(Icons.navigation, size: 60, color: Colors.green),
                    SizedBox(height: 10),
                    Image.asset(
                      'assets/kaaba.png',
                      height: 40,
                    ),
                  ],
                ),
              ),
              Positioned(
                bottom: 30,
                child: Text(
                  _qiblaDirection != null
                      ? "Qibla: ${_qiblaDirection!.toStringAsFixed(1)}°"
                      : "",
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.purple.shade800),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}


/*
class IntroScreen2 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 402,
          height: 682,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(color: Colors.white),
          child: Stack(
            children: [
              Positioned(
                left: 67,
                top: 430,
                child: SizedBox(
                  width: 275,
                  height: 67,
                  child: Text(
                    'Surah / Parah Index',
                    style: TextStyle(
                      color: Color(0xFFFF0F84),
                      fontSize: 32,
                      fontFamily: 'League Spartan',
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 59,
                top: 466,
                child: SizedBox(
                  width: 275,
                  height: 67,
                  child: Text(
                    '"Explore the Quran with Ease: Find Surahs and Parahs at Your Fingertips"',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Color(0xFFFF0F84),
                      fontSize: 12,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 175,
                top: 528,
                child: Container(
                  width: 31,
                  height: 9,
                  decoration: ShapeDecoration(
                    color: Color(0xFFFF0F84),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                ),
              ),
              Positioned(
                left: 211,
                top: 528,
                child: Container(
                  width: 9,
                  height: 9,
                  decoration: ShapeDecoration(
                    color: Color(0xFF969393),
                    shape: OvalBorder(),
                  ),
                ),
              ),
              Positioned(
                left: 161,
                top: 528,
                child: Container(
                  width: 9,
                  height: 9,
                  decoration: ShapeDecoration(
                    color: Color(0xFF969393),
                    shape: OvalBorder(),
                  ),
                ),
              ),
              Positioned(
                left: 223,
                top: 528,
                child: Container(
                  width: 9,
                  height: 9,
                  decoration: ShapeDecoration(
                    color: Color(0xFF969393),
                    shape: OvalBorder(),
                  ),
                ),
              ),
              Positioned(
                left: 75,
                top: 584,
                child: Container(
                  width: 261,
                  height: 36,
                  child: Stack(
                    children: [
                      Positioned(
                        left: 107,
                        top: 7,
                        child: SizedBox(
                          width: 82,
                          height: 26,
                          child: Text(
                            'Next',
                            style: TextStyle(
                              color: Color(0xFFFF0F84),
                              fontSize: 24,
                              fontFamily: 'League Spartan',
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        left: 0,
                        top: 0,
                        child: Container(
                          width: 261,
                          height: 36,
                          decoration: ShapeDecoration(
                            color: Color(0x00D9D9D9),
                            shape: RoundedRectangleBorder(
                              side: BorderSide(width: 1, color: Color(0xFFFF0F84)),
                              borderRadius: BorderRadius.circular(21),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                left: 371,
                top: 5,
                child: SizedBox(
                  width: 62,
                  height: 30,
                  child: Text(
                    'Skip',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 14,
                      fontFamily: 'League Spartan',
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 6,
                top: 2,
                child: SizedBox(
                  width: 17,
                  height: 15,
                  child: Text(
                    '<',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 26,
                      fontFamily: 'League Spartan',
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 86,
                top: 63,
                child: Container(
                  width: 99,
                  height: 31,
                  decoration: ShapeDecoration(
                    color: Color(0x63FF0F84),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                  ),
                ),
              ),
              Positioned(
                left: 225,
                top: 63,
                child: Container(
                  width: 99,
                  height: 31,
                  decoration: ShapeDecoration(
                    color: Color(0xFFD9D9D9),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                  ),
                ),
              ),
              Positioned(
                left: 103,
                top: 69,
                child: SizedBox(
                  width: 77,
                  height: 16,
                  child: Text(
                    'Surah Index',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 13,
                      fontFamily: 'League Spartan',
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 242,
                top: 69,
                child: SizedBox(
                  width: 77,
                  height: 16,
                  child: Text(
                    'Parah Index',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 13,
                      fontFamily: 'League Spartan',
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 103,
                top: 85,
                child: SizedBox(
                  width: 31,
                  height: 6,
                  child: Text(
                    'Surah 1',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 8,
                      fontFamily: 'League Spartan',
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 242,
                top: 85,
                child: SizedBox(
                  width: 31,
                  height: 6,
                  child: Text(
                    'Parah 1',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 8,
                      fontFamily: 'League Spartan',
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 94,
                top: 158,
                child: Container(
                  width: 213,
                  height: 31,
                  child: Stack(
                    children: [
                      Positioned(
                        left: 0,
                        top: 0,
                        child: Container(
                          width: 213,
                          height: 31,
                          decoration: ShapeDecoration(
                            color: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            shadows: [
                              BoxShadow(
                                color: Color(0x3F000000),
                                blurRadius: 4,
                                offset: Offset(0, 4),
                                spreadRadius: 0,
                              )
                            ],
                          ),
                        ),
                      ),
                      Positioned(
                        left: 3,
                        top: 9,
                        child: Container(
                          width: 19,
                          height: 16,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: NetworkImage("https://placehold.co/19x16"),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        left: 11,
                        top: 14,
                        child: SizedBox(
                          width: 4,
                          height: 7,
                          child: Text(
                            '1',
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 9,
                              fontFamily: 'League Spartan',
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        left: 30,
                        top: 14,
                        child: SizedBox(
                          width: 36,
                          height: 12,
                          child: Text(
                            'ٱلْفَاتِحَة‎',
                            style: TextStyle(
                              color: Color(0xFF00FF19),
                              fontSize: 9,
                              fontFamily: 'League Spartan',
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        left: 68,
                        top: 13,
                        child: SizedBox(
                          width: 77,
                          height: 16,
                          child: Text(
                            'Surah Al-Fatiha',
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 9,
                              fontFamily: 'League Spartan',
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        left: 165,
                        top: 9,
                        child: Container(
                          width: 16,
                          height: 15,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: NetworkImage("https://placehold.co/16x15"),
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        left: 190,
                        top: 12,
                        child: Container(
                          width: 14,
                          height: 12,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: NetworkImage("https://placehold.co/14x12"),
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                left: 94,
                top: 276,
                child: Container(
                  width: 213,
                  height: 31,
                  child: Stack(
                    children: [
                      Positioned(
                        left: 0,
                        top: 0,
                        child: Container(
                          width: 213,
                          height: 31,
                          decoration: ShapeDecoration(
                            color: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            shadows: [
                              BoxShadow(
                                color: Color(0x3F000000),
                                blurRadius: 4,
                                offset: Offset(0, 4),
                                spreadRadius: 0,
                              )
                            ],
                          ),
                        ),
                      ),
                      Positioned(
                        left: 3,
                        top: 9,
                        child: Container(
                          width: 19,
                          height: 16,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: NetworkImage("https://placehold.co/19x16"),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        left: 11,
                        top: 14,
                        child: SizedBox(
                          width: 4,
                          height: 7,
                          child: Text(
                            '3',
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 7,
                              fontFamily: 'League Spartan',
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        left: 30,
                        top: 14,
                        child: SizedBox(
                          width: 36,
                          height: 12,
                          child: Text(
                            'آل عمران‎‎',
                            style: TextStyle(
                              color: Color(0xFF00FF19),
                              fontSize: 9,
                              fontFamily: 'League Spartan',
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        left: 68,
                        top: 13,
                        child: SizedBox(
                          width: 77,
                          height: 16,
                          child: Text(
                            'Surah Al-Imran',
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 9,
                              fontFamily: 'League Spartan',
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        left: 165,
                        top: 9,
                        child: Container(
                          width: 16,
                          height: 15,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: NetworkImage("https://placehold.co/16x15"),
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        left: 190,
                        top: 12,
                        child: Container(
                          width: 14,
                          height: 12,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: NetworkImage("https://placehold.co/14x12"),
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                left: 94,
                top: 326,
                child: Container(
                  width: 213,
                  height: 31,
                  child: Stack(
                    children: [
                      Positioned(
                        left: 0,
                        top: 0,
                        child: Container(
                          width: 213,
                          height: 31,
                          decoration: ShapeDecoration(
                            color: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            shadows: [
                              BoxShadow(
                                color: Color(0x3F000000),
                                blurRadius: 4,
                                offset: Offset(0, 4),
                                spreadRadius: 0,
                              )
                            ],
                          ),
                        ),
                      ),
                      Positioned(
                        left: 3,
                        top: 9,
                        child: Container(
                          width: 19,
                          height: 16,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: NetworkImage("https://placehold.co/19x16"),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        left: 11,
                        top: 14,
                        child: SizedBox(
                          width: 4,
                          height: 7,
                          child: Text(
                            '4',
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 7,
                              fontFamily: 'League Spartan',
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        left: 30,
                        top: 14,
                        child: SizedBox(
                          width: 36,
                          height: 12,
                          child: Text(
                            'النساء ',
                            style: TextStyle(
                              color: Color(0xFF00FF19),
                              fontSize: 9,
                              fontFamily: 'League Spartan',
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        left: 68,
                        top: 13,
                        child: SizedBox(
                          width: 77,
                          height: 16,
                          child: Text(
                            'Surah An-Nisa',
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 9,
                              fontFamily: 'League Spartan',
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        left: 165,
                        top: 9,
                        child: Container(
                          width: 16,
                          height: 15,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: NetworkImage("https://placehold.co/16x15"),
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        left: 190,
                        top: 12,
                        child: Container(
                          width: 14,
                          height: 12,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: NetworkImage("https://placehold.co/14x12"),
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                left: 75,
                top: 219,
                child: Container(
                  width: 249,
                  height: 40,
                  decoration: ShapeDecoration(
                    color: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    shadows: [
                      BoxShadow(
                        color: Color(0x3F000000),
                        blurRadius: 4,
                        offset: Offset(0, 4),
                        spreadRadius: 0,
                      )
                    ],
                  ),
                ),
              ),
              Positioned(
                left: 85,
                top: 224,
                child: Container(
                  width: 16,
                  height: 19,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: NetworkImage("https://placehold.co/16x19"),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 91,
                top: 231,
                child: SizedBox(
                  width: 7,
                  height: 7,
                  child: Text(
                    '2',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 7,
                      fontFamily: 'League Spartan',
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 116,
                top: 231,
                child: SizedBox(
                  width: 22,
                  height: 11,
                  child: Text(
                    'ٱلْبَقَرَة',
                    style: TextStyle(
                      color: Color(0xFF00FF19),
                      fontSize: 10,
                      fontFamily: 'League Spartan',
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 158,
                top: 231,
                child: SizedBox(
                  width: 84,
                  height: 11,
                  child: Text(
                    'Surah Al -Baqarah',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 10,
                      fontFamily: 'League Spartan',
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 271,
                top: 225,
                child: Container(
                  width: 18,
                  height: 21,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: NetworkImage("https://placehold.co/18x21"),
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 118,
                top: 250,
                child: Container(
                  width: 173,
                  height: 4,
                  decoration: ShapeDecoration(
                    gradient: LinearGradient(
                      begin: Alignment(0.00, 0.50),
                      end: Alignment(1.00, 0.50),
                      colors: [Color(0xFFFF0F84), Color(0xFFD1D1D1)],
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(11),
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 299,
                top: 228,
                child: Container(
                  width: 15,
                  height: 15,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: NetworkImage("https://placehold.co/15x15"),
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

 */