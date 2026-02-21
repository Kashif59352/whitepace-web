import 'package:flutter/material.dart';
import 'package:pro/utils/app_text_style.dart';
import 'package:pro/utils/responsive.dart';

class ThirdPage extends StatelessWidget {
  const ThirdPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      height: 500,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 100, vertical: 50),
        child: Responsive.isDesktop(context)
            ? Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _imageSectionDesktop(),
                  SizedBox(width: 100),
                  _textSectionDesktop(),
                ],
              )
            : Column(
                children: [
                  _textSectionMobile(),
                  SizedBox(width: 50),
                  _imageSectionMobile(),
                ],
              ),
      ),
    );
  }

  Widget _textSectionDesktop() {
    return Expanded(
      child: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 80),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Work together", style: AppTextStyle.headingwhite),
              SizedBox(height: 10),

              Text(
                "Agar aap chaho to main aap ke project ke liye ek proper color theme setup bhi bana doon jisme saare custom colors ek jagah defined hon",
                style: TextStyle(
                  decoration: TextDecoration.none,
                  fontSize: 15,
                  color: Colors.black,
                  fontWeight: FontWeight.w100,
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
                      "Try it now",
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
    );
  }

  Widget _textSectionMobile() {
    return Expanded(
      child: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text("Work together", style: AppTextStyle.headingwhite),
            SizedBox(height: 10),

            Text(
              "Agar aap chaho to main aap ke project ke liye ek proper color theme setup bhi bana doon jisme saare custom colors ek jagah defined hon",
              textAlign: TextAlign.center,
              style: TextStyle(
                decoration: TextDecoration.none,
                fontSize: 15,
                color: Colors.black,
                fontWeight: FontWeight.w100,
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
                    "Try it now",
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

  Expanded _imageSectionDesktop() {
    return Expanded(
      child: Container(
        height: 400,
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage("assets/background.png")),
        ),
      ),
    );
  }

  Widget _imageSectionMobile() {
    return Expanded(
      child: Container(
        height: 400,
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage("assets/background.png")),
        ),
      ),
    );
  }
}
