import 'package:company_app/const/const.dart';
import 'package:company_app/custem/detailsProduct%20card.dart';
import 'package:company_app/page/Products.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class detilsProducts extends StatelessWidget {
  const detilsProducts({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: kbacegGrond,
        body: Column(
          children: [
            SizedBox(height: 20),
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
                                  Products(),
                          transitionDuration: Duration.zero,
                          reverseTransitionDuration: Duration.zero,
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
            SizedBox(height: 40),
            Text(
              'x : منتج ',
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
                  ' x  : عدد البلتات ',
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

            Center(
              child: SizedBox(
                height: 150,
                child: Image.asset('assets/images/download1.png'),
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: 5,
                itemBuilder: (context, index) {
                  return detilsProductscard();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
