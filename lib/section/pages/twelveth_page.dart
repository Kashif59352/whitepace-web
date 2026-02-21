import 'package:flutter/material.dart';
import 'package:pro/models/info_model.dart';
import 'package:pro/utils/app_text_style.dart';
import 'package:pro/utils/responsive.dart';
import 'package:pro/widgets/info_widget.dart';

class TwelvethPage extends StatelessWidget {
  const TwelvethPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: Responsive.isDesktop(context) ? 650 : null,
      color: Color(0xFF043873),
      child: Padding(
        padding: const EdgeInsets.only(top: 30),
        child: Column(
          children: [
            Column(
              children: [
                Text("Try Whitepace", style: AppTextStyle.heading),
                Text("today", style: AppTextStyle.heading),
                SizedBox(height: 20),
                Text(
                  "Get started for free.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    decoration: TextDecoration.none,
                    color: Colors.white70,
                    fontSize: 20,
                    fontWeight: FontWeight.w100,
                  ),
                ),
                Text(
                  "Add your whole team as your needs grow.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    decoration: TextDecoration.none,
                    color: Colors.white70,
                    fontSize: 20,
                    fontWeight: FontWeight.w100,
                  ),
                ),
                SizedBox(height: 20),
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
                SizedBox(height: 15),
                Text(
                  "On a big team? Contact sales",
                  style: TextStyle(
                    decoration: TextDecoration.none,
                    fontSize: 10,
                    color: Colors.white60,
                    fontWeight: FontWeight.w100,
                  ),
                ),
                SizedBox(height: 10),
                Image.asset("assets/App-icon.png"),
              ],
            ),
            SizedBox(height: 50),
            if (Responsive.isDesktop(context)) _textSectionDesktop(),
            if (Responsive.isMobile(context)) _textSectionMobile(),
          ],
        ),
      ),
    );
  }

  Widget _textSectionDesktop() {
    return Expanded(
      child: Container(
        child: Padding(
          padding: const EdgeInsets.only(left: 80),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                children: [
                  SizedBox(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Image.asset("assets/Group.png", height: 20),
                        SizedBox(width: 10),
                        Text(
                          "WhitePace",
                          style: TextStyle(
                            color: Colors.white,
                            decoration: TextDecoration.none,
                            fontSize: 20,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    width: 130,
                    height: 150,
                    child: Text(
                      "whitepace was created for the new ways we live and work. We make a better workspace around the world",
                      style: TextStyle(
                        decoration: TextDecoration.none,
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w100,
                      ),
                    ),
                  ),
                ],
              ),
              Expanded(
                child: Row(
                  // crossAxisAlignment: CrossAxisAlignment.start,
                  // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(infoLost.length, (index) {
                    return Padding(
                      padding: const EdgeInsets.only(left: 90),
                      child: InfoWidget(infoModel: infoLost[index]),
                    );
                  }),
                ),
              ),
              Container(
                width: 200,
                // decoration: BoxDecoration(border: Border.all(width: 1)),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Try it Today",
                      style: TextStyle(
                        decoration: TextDecoration.none,
                        color: Colors.white,
                        fontSize: 25,
                        fontWeight: FontWeight.w100,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      "Get started for free. Add your whole team as your needs grow.",
                      style: TextStyle(
                        decoration: TextDecoration.none,
                        color: Colors.white60,
                        fontSize: 15,
                        fontWeight: FontWeight.w100,
                      ),
                    ),
                    SizedBox(height: 20),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 30,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(5),
                        color: Color(0xFF4F9CF9),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            "Start today",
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
              SizedBox(width: 150),
            ],
          ),
        ),
      ),
    );
  }

  Widget _textSectionMobile() {
    return Container(
      child: Column(
        children: [
          SizedBox(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset("assets/Group.png", height: 35),
                SizedBox(width: 10),
                Text(
                  "WhitePace",
                  style: TextStyle(
                    color: Colors.white,
                    decoration: TextDecoration.none,
                    fontSize: 30,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            width: 200,
            height: 80,
            child: Text(
              "whitepace was created for the new ways we live and work. We make a better workspace around the world",
              textAlign: TextAlign.center,
              style: TextStyle(
                decoration: TextDecoration.none,
                color: Colors.white,
                fontSize: 15,
                fontWeight: FontWeight.w100,
              ),
            ),
          ),
          ...List.generate(infoLost.length, (index) {
            return InfoWidget(infoModel: infoLost[index]);
          }),
          SizedBox(height: 50),
          Text(
            "Try it Today",
            textAlign: TextAlign.center,
            style: TextStyle(
              decoration: TextDecoration.none,
              color: Colors.white,
              fontSize: 25,
              fontWeight: FontWeight.w100,
            ),
          ),
          SizedBox(height: 10),
          SizedBox(
            width: 150,
            child: Text(
              "Get started for free. Add your whole team as your needs grow.",
              textAlign: TextAlign.center,
              style: TextStyle(
                decoration: TextDecoration.none,
                color: Colors.white60,
                fontSize: 15,
                fontWeight: FontWeight.w100,
              ),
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
                  "Start today",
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
          SizedBox(height: 10),
        ],
      ),
    );
  }
}
