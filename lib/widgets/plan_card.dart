import 'package:flutter/material.dart';
import 'package:pro/models/plan.dart';
import 'package:pro/utils/responsive.dart';

class PlanCard extends StatelessWidget {
  final Plan plan;
  final bool isSeletedIndex;
  PlanCard({super.key, required this.plan, required this.isSeletedIndex});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: Responsive.isDesktop(context)
          ? isSeletedIndex
                ? 340
                : 300
          : isSeletedIndex
          ? 180
          : 150,
      height: Responsive.isDesktop(context)
          ? isSeletedIndex
                ? 500
                : 400
          : isSeletedIndex
          ? 330
          : 300,
      margin: EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        border: Border.all(width: 0.5, color: Colors.green),
        color: isSeletedIndex ? Color(0xFF043873) : Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Padding(
        padding: EdgeInsets.only(
          left: 10,
          top: Responsive.isDesktop(context) ? 30 : 10,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              plan.tittle,
              style: TextStyle(
                fontSize: Responsive.isDesktop(context) ? 25 : 20,
                decoration: TextDecoration.none,
                color: isSeletedIndex ? Colors.white : Colors.black,
              ),
            ),
            Text(
              "\$${plan.amount}",
              style: TextStyle(
                fontSize: Responsive.isDesktop(context) ? 30 : 15,
                decoration: TextDecoration.none,

                color: isSeletedIndex ? Color(0xFFFFE492) : Colors.black,
              ),
            ),
            Text(
              plan.subHeading,
              style: TextStyle(
                fontSize: Responsive.isDesktop(context) ? 15 : 10,
                decoration: TextDecoration.none,
                color: isSeletedIndex ? Colors.white : Colors.black,
              ),
            ),
            ...List.generate(plan.statementList.length, (index) {
              return Padding(
                padding: EdgeInsets.only(top: 5),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.check_circle_outline,
                      color: isSeletedIndex ? Color(0xFFFFE492) : Colors.black,
                      size: Responsive.isDesktop(context) ? 20 : 11,
                    ),
                    SizedBox(width: 5),
                    Text(
                      plan.statementList[index],
                      style: TextStyle(
                        fontSize: Responsive.isDesktop(context) ? 15 : 10,
                        color: isSeletedIndex ? Colors.white : Colors.black,
                        decoration: TextDecoration.none,
                      ),
                    ),
                  ],
                ),
              );
            }),
            SizedBox(height: 10),
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: Responsive.isDesktop(context) ? 20 : 10,
                vertical: Responsive.isDesktop(context) ? 10 : 5,
              ),
              decoration: BoxDecoration(
                color: isSeletedIndex ? Colors.green : Colors.white,
                borderRadius: BorderRadius.circular(5),
                border: Border.all(
                  width: 1,
                  color: isSeletedIndex ? Colors.blue : Colors.green,
                ),
              ),
              child: Text(
                "Get Started",
                style: TextStyle(
                  fontSize: Responsive.isDesktop(context) ? 15 : 10,
                  fontWeight: FontWeight.w100,
                  color: isSeletedIndex ? Colors.white : Colors.black,
                  decoration: TextDecoration.none,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
