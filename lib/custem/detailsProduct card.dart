import 'package:company_app/const/const.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class detilsProductscard extends StatelessWidget {
  const detilsProductscard({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Container(
        //color: Colors.black,
        alignment: Alignment.topCenter,
        height: 170, // 👈 كانت 190 قللناها
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.all(4.0), // 👈 كانت 8 خليتها 4
              child: Container(
                margin: const EdgeInsets.only(top: 20), // 👈 كانت 30 قللناها
                height: 150, // 👈 كانت 100 قللناها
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
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        ' x  :  زجاجة ',
                        style: GoogleFonts.cairo(
                          textStyle: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: kText,
                          ),
                        ),
                      ),
                      Text(
                        'x :  العبوة ',
                        style: GoogleFonts.cairo(
                          textStyle: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: kText,
                          ),
                        ),
                      ),

                      Text(
                        ' x  :  عدد الصفوف  ',
                        style: GoogleFonts.cairo(
                          textStyle: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: kText,
                          ),
                        ),
                      ),
                      Text(
                        '  x :  موجودة في ',
                        style: GoogleFonts.cairo(
                          textStyle: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: kText,
                          ),
                        ),
                      ),
                    ],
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
