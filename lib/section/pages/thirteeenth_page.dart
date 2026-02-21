import 'package:flutter/material.dart';
import 'package:pro/utils/responsive.dart';

class ThirteeenthPage extends StatelessWidget {
  ThirteeenthPage({super.key});
  List<String> serviceList = [
    "Terms & privacy",
    "Security",
    "Status",
    "© 2021 Whitepace LLC.",
  ];
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Color(0xFF043873),
      // height: 30,
      child: Responsive.isDesktop(context)
          ? Row(
              children: [
                SizedBox(width: 50),
                SizedBox(
                  width: 110,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Icon(Icons.public, size: 25, color: Colors.white),
                      Text(
                        "English",
                        style: TextStyle(
                          color: Colors.white,
                          decoration: TextDecoration.none,
                          fontSize: 15,
                          fontWeight: FontWeight.w100,
                        ),
                      ),
                      Icon(Icons.arrow_drop_down, color: Colors.white),
                    ],
                  ),
                ),

                ...List.generate(serviceList.length, (index) {
                  return Padding(
                    padding: EdgeInsets.only(left: 60),
                    child: Text(
                      serviceList[index],
                      style: TextStyle(
                        color: Colors.white,
                        decoration: TextDecoration.none,
                        fontSize: 15,
                        fontWeight: FontWeight.w100,
                      ),
                    ),
                  );
                }),
              ],
            )
          : Column(
              children: [
                SizedBox(height: 20),
                SizedBox(
                  width: 110,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Icon(Icons.public, size: 25, color: Colors.white),
                      Text(
                        "English",
                        style: TextStyle(
                          color: Colors.white,
                          decoration: TextDecoration.none,
                          fontSize: 15,
                          fontWeight: FontWeight.w100,
                        ),
                      ),
                      Icon(Icons.arrow_drop_down, color: Colors.white),
                    ],
                  ),
                ),
                SizedBox(height: 20),
                ...List.generate(serviceList.length, (index) {
                  return Padding(
                    padding: EdgeInsets.only(bottom: 30),
                    child: Text(
                      serviceList[index],
                      style: TextStyle(
                        color: Colors.white,
                        decoration: TextDecoration.none,
                        fontSize: 15,
                        fontWeight: FontWeight.w100,
                      ),
                    ),
                  );
                }),

                Divider(color: Colors.white10, height: 0.5),
                SizedBox(height: 4),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Image.asset("assets/linkedin.png", height: 20),
                    SizedBox(width: 20),
                    Image.asset("assets/instagram.png", height: 20),
                    SizedBox(width: 20),

                    Image.asset("assets/communication.png", height: 20),
                  ],
                ),
              ],
            ),
    );
  }
}
