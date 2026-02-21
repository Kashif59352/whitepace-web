import 'package:flutter/material.dart';
import 'package:pro/utils/app_text_style.dart';
import 'package:pro/utils/responsive.dart';

class SecondPage extends StatelessWidget {
  const SecondPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      height: Responsive.isDesktop(context) ? 520 : 440,
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: Responsive.isDesktop(context) ? 100 : 20,
          vertical: Responsive.isDesktop(context) ? 50 : 0,
        ),
        child: Responsive.isDesktop(context)
            ? Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _textSectionDesktop(),
                  SizedBox(width: 100),
                  _imageSectionDesktop(),
                ],
              )
            : Column(children: [_textSectionMobile()]),
      ),
    );
  }

  Widget _imageSectionDesktop() {
    return Expanded(
      child: Container(
        height: 400,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: NetworkImage(
              "https://media.licdn.com/dms/image/v2/D4D12AQHHF4E5xylt8A/article-cover_image-shrink_600_2000/article-cover_image-shrink_600_2000/0/1681385933328?e=2147483647&v=beta&t=AuLI54WTcByutmyJTCjz3JOj0GDZUUCLhCswlIii1YI",
            ),
          ),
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
              Text("Get More Done With", style: AppTextStyle.headingwhite),
              // SizedBox(height: 5),
              Text("Whitepace", style: AppTextStyle.headingwhite),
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
                      "Get Started",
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
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 80),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text("Get More Done With", style: AppTextStyle.headingwhite),
            // SizedBox(height: 5),
            Text("Whitepace", style: AppTextStyle.headingwhite),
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
                    "Get Started",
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
}
