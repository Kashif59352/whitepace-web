import 'package:flutter/material.dart';
import 'package:pro/models/plan.dart';
import 'package:pro/utils/app_text_style.dart';
import 'package:pro/utils/responsive.dart';
import 'package:pro/widgets/plan_card.dart';

class SixthPage extends StatefulWidget {
  SixthPage({super.key});

  @override
  State<SixthPage> createState() => _SixthPageState();
}

class _SixthPageState extends State<SixthPage> {
  int selectIndex = -1;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: Responsive.isDesktop(context) ? 820 : 650,

      padding: Responsive.isDesktop(context)
          ? null
          : EdgeInsets.symmetric(horizontal: 20),
      // color: Colors.amberAccent,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            // decoration: BoxDecoration(border: Border.all(width: 2)),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: Responsive.isDesktop(context)
                  ? MainAxisAlignment.start
                  : MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text("Choose Your Plan", style: AppTextStyle.headingwhite),
                SizedBox(height: 10),
                Text(
                  "Whether you want to get organized, keep your personal life on track, or boost workplace productivity Evernote has the right plan for you.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    decoration: TextDecoration.none,
                  ),
                ),
              ],
            ),
          ),
          // SizedBox(height: 50),
          Expanded(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Responsive.isDesktop(context)
                  ? Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(planList.length, (index) {
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              selectIndex = index;
                            });
                          },
                          child: PlanCard(
                            plan: planList[index],
                            isSeletedIndex: selectIndex == index,
                          ),
                        );
                      }),
                    )
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.start,

                      children: List.generate(planList.length, (index) {
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              selectIndex = index;
                            });
                          },
                          child: PlanCard(
                            plan: planList[index],
                            isSeletedIndex: selectIndex == index,
                          ),
                        );
                      }),
                    ),
            ),
          ),
          SizedBox(height: 200),
        ],
      ),
    );
  }
}
