import 'package:flutter/material.dart';
import 'package:pro/models/commit_model.dart';
import 'package:pro/utils/app_text_style.dart';
import 'package:pro/utils/responsive.dart';
import 'package:pro/widgets/commit_widget.dart';

class EleventhPage extends StatelessWidget {
  EleventhPage({super.key});
  int index = 0;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 500,
      child: Padding(
        padding: const EdgeInsets.only(top: 50),
        child: Column(
          children: [
            Text("What our Clients Says", style: AppTextStyle.headingwhite),
            SizedBox(height: 50),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                mainAxisAlignment: Responsive.isDesktop(context)
                    ? MainAxisAlignment.center
                    : MainAxisAlignment.start,
                children: commitList
                    .asMap()
                    .entries
                    .map(
                      (e) => CommitWidget(
                        commitModel: e.value,
                        isCorrect: e.key == 0,
                      ),
                    )
                    .toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
