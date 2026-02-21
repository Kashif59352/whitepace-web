import 'package:flutter/material.dart';
import 'package:pro/utils/app_text_style.dart';
import 'package:pro/utils/responsive.dart';

class TenthPage extends StatelessWidget {
  const TenthPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: Responsive.isDesktop(context) ? 380 : 250,
      color: Color(0xFF043873),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
        child: Responsive.isDesktop(context)
            ? Row(children: [_imageSectionDesktop(), _textSectionDesktop()])
            : Column(children: [_textSectionMobile()]),
      ),
    );
  }

  Expanded _imageSectionDesktop() {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 40),
        child: Container(
          // decoration: BoxDecoration(border: Border.all(width: 1)),
          child: Image.asset("assets/Apps.png", fit: BoxFit.fill),
        ),
      ),
    );
  }

  Widget _textSectionDesktop() {
    return Expanded(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 70, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Work with Your Favorite Apps Using whitepace",
              style: AppTextStyle.heading,
            ),
            SizedBox(height: 10),
            Text(
              "Whitepace teams up with your favorite software. Integrate with over 1000+ apps with Zapier to have all the tools you need for your project success.",
              style: TextStyle(
                decoration: TextDecoration.none,
                fontSize: 15,
                fontWeight: FontWeight.w100,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 50),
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
                    "Read more",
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
    );
  }

  Widget _textSectionMobile() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          "Work with Your Favorite Apps Using whitepace",
          textAlign: TextAlign.center,
          style: AppTextStyle.heading,
        ),
        SizedBox(height: 10),
        Text(
          "Whitepace teams up with your favorite software. Integrate with over 1000+ apps with Zapier to have all the tools you need for your project success.",
          textAlign: TextAlign.center,
          style: TextStyle(
            decoration: TextDecoration.none,
            fontSize: 15,
            fontWeight: FontWeight.w100,
            color: Colors.white,
          ),
        ),
        SizedBox(height: 10),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 7),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(5),
            color: Color(0xFF4F9CF9),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "Read more",
                style: TextStyle(
                  color: Colors.white,
                  decoration: TextDecoration.none,
                  fontSize: 14,
                  fontWeight: FontWeight.w100,
                ),
              ),
              SizedBox(width: 15),
              Icon(Icons.arrow_forward, color: Colors.white),
            ],
          ),
        ),
      ],
    );
  }
}
