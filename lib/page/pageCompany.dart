import 'package:company_app/const/const.dart';
import 'package:company_app/custem/LogoCampany.dart';
import 'package:company_app/page/hompage.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Company extends StatelessWidget {
  const Company({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    return SafeArea(
      child: Scaffold(
        body: Stack(
          children: [
            Center(
              child: Container(
                //  color: Colors.red, // لون مؤقت بس عشان تتأكد
                child: Image.asset(
                  'assets/images/opining.png',
                  width: screenWidth,
                  height: screenHeight,
                  fit: BoxFit.cover,
                ),
              ),
            ),

            Padding(
              padding: EdgeInsets.only(
                top: screenHeight * 0.08,
                left: screenWidth * 0.19,
              ), // نزله 20% من ارتفاع الشاشة
              child: Center(child: LogoCampany()),
            ),
            Padding(
              padding: EdgeInsets.only(
                top: screenHeight * 0.80,
                left: screenWidth * 0.35,
              ),
              child: Positioned(
                top: screenHeight * 0.90,
                left: screenWidth * 0.40,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).pushReplacement(
                      PageRouteBuilder(
                        pageBuilder: (context, animation, secondaryAnimation) =>
                            HomPage(),
                        transitionDuration: Duration.zero,
                        reverseTransitionDuration: Duration.zero,
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: kbotton, // لون الزر
                    foregroundColor: kText, // لون النص
                    elevation: 8, // الظل
                    shadowColor: Colors.black, // لون الظل
                    minimumSize: Size(150, 50), // العرض والارتفاع
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20), // حواف مستديرة
                    ),
                  ),
                  child: Text(
                    'Go',
                    style: GoogleFonts.cairo(
                      textStyle: const TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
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
