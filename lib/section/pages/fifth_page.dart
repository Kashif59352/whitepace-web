import 'package:flutter/material.dart';
import 'package:pro/utils/app_text_style.dart';
import 'package:pro/utils/responsive.dart';

class FifthPage extends StatelessWidget {
  const FifthPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      // color: Color(0xFF043873),
      color: Colors.white,
      height: Responsive.isDesktop(context) ? 500 : 550,
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: Responsive.isDesktop(context) ? 100 : 10,
          vertical: 50,
        ),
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
                mainAxisAlignment: MainAxisAlignment.start,
                children: [_imageSectionMobile(context), _textSectionMobile()],
              ),
      ),
    );
  }

  Widget _textSectionDesktop() {
    return Expanded(
      child: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 70),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Customize it to", style: AppTextStyle.headingwhite),
              Text("Your needs", style: AppTextStyle.headingwhite),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text("Customize it to", style: AppTextStyle.headingwhite),
          Text("Your needs", style: AppTextStyle.headingwhite),
          // SizedBox(height: 10),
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
    );
  }

  Widget _imageSectionDesktop() {
    return Expanded(
      child: Container(
        height: 400,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: NetworkImage(
              "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRjqloMsliHI_DaH5yPUp3TiMS2U4c8-hgVXg&s",
            ),
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }

  Widget _imageSectionMobile(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.4,
      width: MediaQuery.of(context).size.width * 0.9,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: NetworkImage(
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRjqloMsliHI_DaH5yPUp3TiMS2U4c8-hgVXg&s",
          ),
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
