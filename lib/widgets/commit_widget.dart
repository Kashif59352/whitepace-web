import 'package:flutter/material.dart';
import 'package:pro/models/commit_model.dart';

class CommitWidget extends StatelessWidget {
  final CommitModel commitModel;
  final bool isCorrect;
  const CommitWidget({
    super.key,
    required this.commitModel,
    required this.isCorrect,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 280,
      height: 270,
      margin: EdgeInsets.only(left: 20),
      decoration: BoxDecoration(
        // border: Border.all(width: 1),
        borderRadius: BorderRadius.circular(5),
        color: isCorrect ? Colors.white : Color(0xFF4F9CF9),
        boxShadow: [
          BoxShadow(color: Colors.black, blurRadius: 2, offset: Offset(2, 0)),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 180,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  RotatedBox(
                    quarterTurns: 2,
                    child: Icon(
                      commitModel.iconData,
                      size: 70,
                      color: isCorrect ? Color(0xFF043873) : Colors.white,
                    ),
                  ),
                  Text(
                    commitModel.description,
                    style: TextStyle(
                      decoration: TextDecoration.none,
                      color: isCorrect ? Colors.black : Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.w100,
                    ),
                  ),
                  SizedBox(height: 20),
                ],
              ),
            ),
            Container(
              height: 1,
              width: double.infinity,
              decoration: BoxDecoration(
                border: Border.all(
                  width: 0.5,

                  color: isCorrect ? Colors.black : Colors.white,
                ),
              ),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircleAvatar(
                  radius: 25,
                  backgroundImage: NetworkImage(commitModel.image),
                ),
                SizedBox(width: 20),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        commitModel.name,
                        style: TextStyle(
                          decoration: TextDecoration.none,
                          color: Colors.black,
                          fontSize: 15,
                          fontWeight: FontWeight.w100,
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        commitModel.designation,
                        style: TextStyle(
                          decoration: TextDecoration.none,
                          color: isCorrect ? Colors.black : Colors.white,

                          fontSize: 12,
                          fontWeight: FontWeight.w100,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
