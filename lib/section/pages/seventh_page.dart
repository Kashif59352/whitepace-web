import 'package:flutter/material.dart';
import 'package:pro/utils/app_text_style.dart';
import 'package:pro/utils/responsive.dart';

class SeventhPage extends StatelessWidget {
  const SeventhPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: Responsive.isDesktop(context) ? 250 : 300,
      color: Color(0xFF043873),
      child: Stack(
        children: [
          Positioned(
            left: 0,
            top: 0,
            bottom: 0,
            child: Image.asset(
              "assets/BACKGROUNDc.png",
              fit: BoxFit.cover,
              color: Colors.white70,
            ),
          ),
          Positioned(
            left: Responsive.isDesktop(context) ? 300 : 10,
            right: Responsive.isDesktop(context) ? 300 : 10,
            top: Responsive.isDesktop(context) ? 20 : 0,
            bottom: Responsive.isDesktop(context) ? 10 : 0,
            child: Container(
              // decoration: BoxDecoration(border: Border.all(width: 1)),
              child: Column(
                children: [
                  Text(
                    "Your work, everywhere you are",
                    textAlign: TextAlign.center,
                    style: AppTextStyle.heading,
                  ),
                  Text(
                    "Access your notes from your computer, phone or tablet by synchronising with various services, including whitepace, Dropbox and OneDrive. The app is available on Windows, macOS, Linux, Android and iOS. A terminal app is also available!",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      decoration: TextDecoration.none,
                      color: Colors.white60,
                      fontSize: 15,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  SizedBox(height: Responsive.isDesktop(context) ? 50 : 20),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 30, vertical: 10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(5),
                      color: Color(0xFF4F9CF9),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          "Try Tasky",
                          style: TextStyle(
                            color: Colors.white,
                            decoration: TextDecoration.none,
                            fontSize: 15,
                            fontWeight: FontWeight.w100,
                          ),
                        ),
                        SizedBox(width: 15),
                        Icon(Icons.arrow_forward, color: Colors.white),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
