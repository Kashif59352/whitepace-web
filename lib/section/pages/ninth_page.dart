import 'package:flutter/material.dart';
import 'package:pro/utils/app_text_style.dart';
import 'package:pro/utils/responsive.dart';

class NinthPage extends StatelessWidget {
  const NinthPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: Responsive.isDesktop(context) ? 300 : 150,
      padding: EdgeInsets.symmetric(horizontal: 10),
      child: Column(
        children: [
          Text("Our Sponser", style: AppTextStyle.headingwhite),
          SizedBox(height: Responsive.isDesktop(context) ? 50 : 30),
          Container(
            height: Responsive.isDesktop(context) ? 50 : 40,
            child: Image.asset("assets/sponsors.png", fit: BoxFit.fill),
          ),
        ],
      ),
    );
  }
}
