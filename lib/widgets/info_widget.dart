import 'package:flutter/material.dart';
import 'package:pro/models/info_model.dart';
import 'package:pro/utils/responsive.dart';

class InfoWidget extends StatelessWidget {
  final InfoModel infoModel;
  const InfoWidget({super.key, required this.infoModel});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: Responsive.isDesktop(context)
          ? CrossAxisAlignment.start
          : CrossAxisAlignment.center,
      children: [
        SizedBox(height: 20),
        Text(
          infoModel.heading,
          style: TextStyle(
            decoration: TextDecoration.none,
            fontSize: 19,
            fontWeight: FontWeight.w900,
            color: Colors.white,
          ),
        ),
        ...List.generate(infoModel.subList.length, (index) {
          return Text(
            infoModel.subList[index],
            style: TextStyle(
              decoration: TextDecoration.none,
              fontSize: 15,
              fontWeight: FontWeight.w100,
              color: Colors.white,
            ),
          );
        }),
      ],
    );
  }
}
