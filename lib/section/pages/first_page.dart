import 'package:flutter/material.dart';
import 'package:pro/utils/app_text_style.dart';
import 'package:pro/utils/responsive.dart';

class FirstPage extends StatelessWidget {
  const FirstPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 600,
      width: double.infinity,
      decoration: BoxDecoration(
        // border: Border.all(width: 1),
        color: Color(0xFF043873),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: Responsive.isMobile(context) ? 30 : 100,
          vertical: Responsive.isMobile(context) ? 10 : 60,
        ),
        child: Responsive.isDesktop(context)
            ? Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _textSectionDesktop(),
                  SizedBox(width: 100),
                  _imageSectionDesktop(),
                ],
              )
            : Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _textSectionMobile(context),
                  // SizedBox(width: 20),
                  _imageSectionMobile(),
                ],
              ),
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
              "https://transworld-home.com/wp-content/uploads/2023/11/Best-ISP-Internet-Service-Provider-1200x900.jpg",
            ),
          ),
        ),
      ),
    );
  }

  Widget _imageSectionMobile() {
    return Expanded(
      child: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: NetworkImage(
              "https://transworld-home.com/wp-content/uploads/2023/11/Best-ISP-Internet-Service-Provider-1200x900.jpg",
            ),
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }

  Expanded _textSectionDesktop() {
    return Expanded(
      child: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 60),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Get More Done With", style: AppTextStyle.heading),
              SizedBox(height: 10),
              Text("Whitepace", style: AppTextStyle.heading),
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

  Widget _textSectionMobile(BuildContext context) {
    return Flexible(
      child: Container(
        decoration: BoxDecoration(),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "Get More Done With",
                textAlign: TextAlign.center,
                style: AppTextStyle.heading,
              ),
              SizedBox(height: 10),
              Text("Whitepace", style: AppTextStyle.heading),

              SizedBox(height: 5),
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
              SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
