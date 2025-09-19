import 'package:company_app/const/const.dart';
import 'package:company_app/custem/CardProducts.dart';
import 'package:company_app/page/detilsProducts.dart';
import 'package:company_app/page/hompage.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Products extends StatelessWidget {
  const Products({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: kbacegGrond,
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  IconButton(
                    icon: Icon(Icons.arrow_back, color: Colors.white, size: 28),
                    onPressed: () {
                      Navigator.of(context).pushReplacement(
                        PageRouteBuilder(
                          pageBuilder:
                              (context, animation, secondaryAnimation) =>
                                  HomPage(),
                          transitionDuration: Duration.zero,
                          reverseTransitionDuration: Duration.zero,
                        ),
                      );
                    },

                    // ← ترجع للصفحة السابقة
                  ),
                ],
              ),
            ),
            SizedBox(height: 100),
            Text(
              'الانتاج التام بالكامل',
              style: GoogleFonts.cairo(
                textStyle: const TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: kText,
                ),
              ),
            ),
            SizedBox(height: 10),
            SizedBox(
              height: 50,

              child: Center(
                child: Text(
                  ' x  :عدد الاصناف',
                  style: GoogleFonts.cairo(
                    textStyle: const TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: kText,
                    ),
                  ),
                ),
              ),
            ),

            Expanded(
              child: ListView.builder(
                itemCount: 3,
                itemBuilder: (context, index) => CardProducts(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
