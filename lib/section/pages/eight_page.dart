import 'package:flutter/material.dart';
import 'package:pro/utils/app_text_style.dart';
import 'package:pro/utils/responsive.dart';

class EightPage extends StatelessWidget {
  const EightPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: Responsive.isDesktop(context) ? 400 : 500,
      child: Responsive.isDesktop(context)
          ? Row(children: [_textSectionDesktop(), _imageSectionDesktop()])
          : Column(
              children: [_imageSectionMobile(context), _textSectionMobile()],
            ),
    );
  }

  Widget _imageSectionDesktop() {
    return Expanded(
      child: SizedBox(
        width: 400,
        height: 300,
        child: Image.asset("assets/Element.png", fit: BoxFit.cover),
      ),
    );
  }

  Widget _imageSectionMobile(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width * 0.9,
      height: MediaQuery.of(context).size.height * 0.4,
      child: Image.asset("assets/Element.png", fit: BoxFit.cover),
    );
  }

  Widget _textSectionDesktop() {
    return Expanded(
      child: Padding(
        padding: EdgeInsets.only(left: 150, top: 100),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("100% your data", style: AppTextStyle.headingwhite),
            SizedBox(height: 5),

            Text(
              "The app is open source and your notes are saved to an open format, so you'll always have access to them. Uses End-To-End Encryption (E2EE) to secure your notes and ensure no-one but yourself can access them.",
              style: TextStyle(
                decoration: TextDecoration.none,
                color: Colors.black,
                fontSize: 15,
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
        Text("100% your data", style: AppTextStyle.headingwhite),
        SizedBox(height: 5),

        Text(
          "The app is open source and your notes are saved to an open format, so you'll always have access to them. Uses End-To-End Encryption (E2EE) to secure your notes and ensure no-one but yourself can access them.",
          textAlign: TextAlign.center,
          style: TextStyle(
            decoration: TextDecoration.none,
            color: Colors.black,
            fontSize: 15,
          ),
        ),
        SizedBox(height: 10),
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
    );
  }
}
