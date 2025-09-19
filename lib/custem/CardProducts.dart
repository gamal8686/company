import 'package:company_app/const/const.dart';
import 'package:company_app/page/detilsProducts.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart'; // 👈 لازم تضيف المكتبة دي

class CardProducts extends StatelessWidget {
  const CardProducts({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(4.0), // 👈 كانت 8 خليتها 4
      child: GestureDetector(
        onTap: () {
          Navigator.of(context).pushReplacement(
            PageRouteBuilder(
              pageBuilder: (context, animation, secondaryAnimation) =>
                  detilsProducts(),
              transitionDuration: Duration.zero,
              reverseTransitionDuration: Duration.zero,
            ),
          );
        },

        child: Container(
          // color: Colors.black,
          alignment: Alignment.topCenter,
          height: 120, // 👈 كانت 190 قللناها
          child: Stack(
            children: [
              Padding(
                padding: const EdgeInsets.all(4.0), // 👈 كانت 8 خليتها 4
                child: Container(
                  margin: const EdgeInsets.only(top: 35), // 👈 كانت 30 قللناها
                  height: 90, // 👈 كانت 100 قللناها
                  width: MediaQuery.of(context).size.width,
                  decoration: BoxDecoration(
                    color: kbotton,
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black, // 👈 لون ظل خفيف
                        offset: const Offset(0, 4), // 👈 اتجاه الظل
                        blurRadius: 8, // 👈 مدى نعومة الظل
                        spreadRadius: 1,
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                top: 0, // 👈 يخليها فوق
                left: 10,
                bottom: 20, // 👈 يخليها في الكورنر الشمال
                child: Container(
                  // color: Colors.amber,
                  height: 120,
                  width: 110,
                  padding: const EdgeInsets.all(8.0),
                  child: Image.asset(
                    'assets/images/download.png',
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              Positioned(
                top: 50, // 👈 يطلع الكلام فوق شوية
                right: 16,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      ':  Product ',
                      style: GoogleFonts.cairo(
                        textStyle: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: kText,
                        ),
                      ),
                    ),
                    Text(
                      'Ogival 135                         ',
                      style: GoogleFonts.cairo(
                        textStyle: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: kmontg,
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
