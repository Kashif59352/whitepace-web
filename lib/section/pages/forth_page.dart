import 'package:flutter/material.dart';
import 'package:pro/utils/app_text_style.dart';
import 'package:pro/utils/responsive.dart';

class ForthPage extends StatelessWidget {
  const ForthPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Color(0xFF043873),
      height: 500,
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: Responsive.isDesktop(context) ? 100 : 10,
          vertical: 50,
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
            : Column(children: [_textSectionMobile(), _imageSectionMobile()]),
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
              "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSmtmJHD-8cchBD5OQFhBnPM_k-b5agbZSgEw&s",
            ),
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }

  Widget _imageSectionMobile() {
    return Expanded(
      child: Container(
        height: 400,
        margin: EdgeInsets.symmetric(horizontal: 20),
        decoration: BoxDecoration(
          image: DecorationImage(
            image: NetworkImage(
              "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSmtmJHD-8cchBD5OQFhBnPM_k-b5agbZSgEw&s",
            ),
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }

  Widget _textSectionDesktop() {
    return Expanded(
      child: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 80, horizontal: 50),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Use as Extension", style: AppTextStyle.heading),

              SizedBox(height: 10),

              Text(
                "Agar aap chaho to main aap ke project ke liye ek proper color theme setup bhi bana doon jisme saare custom colors ek jagah defined hon",
                style: TextStyle(
                  decoration: TextDecoration.none,
                  fontSize: 15,
                  color: Colors.white,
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
                      "Try Whitepace free",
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
            Text("Use as Extension", style: AppTextStyle.heading),

            SizedBox(height: 10),

            Text(
              "Agar aap chaho to main aap ke project ke liye ek proper color theme setup bhi bana doon jisme saare custom colors ek jagah defined hon",
              textAlign: TextAlign.center,
              style: TextStyle(
                decoration: TextDecoration.none,
                fontSize: 15,
                color: Colors.white,
                fontWeight: FontWeight.w100,
              ),
            ),
            SizedBox(height: 15),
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
                    "Try Whitepace free",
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
