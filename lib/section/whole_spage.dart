import 'dart:js_interop';

import 'package:flutter/material.dart';
import 'package:pro/models/drop_buttons.dart';
import 'package:pro/section/pages/eight_page.dart';
import 'package:pro/section/pages/eleventh_page.dart';
import 'package:pro/section/pages/fifth_page.dart';
import 'package:pro/section/pages/first_page.dart';
import 'package:pro/section/pages/forth_page.dart';
import 'package:pro/section/pages/ninth_page.dart';
import 'package:pro/section/pages/second_page.dart';
import 'package:pro/section/pages/seventh_page.dart';
import 'package:pro/section/pages/sixth_page.dart';
import 'package:pro/section/pages/tenth_page.dart';
import 'package:pro/section/pages/third_page.dart';
import 'package:pro/section/pages/thirteeenth_page.dart';
import 'package:pro/section/pages/twelveth_page.dart';
import 'package:pro/utils/responsive.dart';

class WholeScreen extends StatelessWidget {
  WholeScreen({super.key});
  GlobalKey<ScaffoldState> globalKey = GlobalKey<ScaffoldState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: globalKey,
      drawer: SizedBox(width: 200, child: Drawer()),
      body: CustomScrollView(
        slivers: [
          SliverPersistentHeader(
            pinned: true,
            delegate: HeaderTop(globalKeys: globalKey),
          ),
          SliverToBoxAdapter(child: FirstPage()),
          SliverToBoxAdapter(child: SecondPage()),
          SliverToBoxAdapter(child: ThirdPage()),
          SliverToBoxAdapter(child: ForthPage()),
          SliverToBoxAdapter(child: FifthPage()),
          SliverToBoxAdapter(child: SixthPage()),
          SliverToBoxAdapter(child: SeventhPage()),
          SliverToBoxAdapter(child: EightPage()),
          SliverToBoxAdapter(child: NinthPage()),
          SliverToBoxAdapter(child: TenthPage()),
          SliverToBoxAdapter(child: EleventhPage()),
          SliverToBoxAdapter(child: TwelvethPage()),
          SliverToBoxAdapter(child: ThirteeenthPage()),
        ],
      ),
    );
  }
}

class HeaderTop extends SliverPersistentHeaderDelegate {
  final GlobalKey<ScaffoldState> globalKeys;
  HeaderTop({required this.globalKeys});

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Container(
      width: double.infinity,
      height: 100,
      decoration: BoxDecoration(color: Color(0xFF043873)),
      child: Padding(
        padding: EdgeInsets.only(left: Responsive.isMobile(context) ? 15 : 100),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
            if (Responsive.isDesktop(context))
              SizedBox(
                child: Padding(
                  padding: const EdgeInsets.only(top: 5),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        children: buttonsList
                            .map(
                              (btn) => SizedBox(
                                child: Padding(
                                  padding: const EdgeInsets.only(left: 15),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        btn.tittle,
                                        style: TextStyle(
                                          color: Colors.white,
                                          decoration: TextDecoration.none,
                                          fontSize: 15,
                                          fontWeight: FontWeight.w100,
                                        ),
                                      ),
                                      Icon(btn.icons, color: Colors.white),
                                    ],
                                  ),
                                ),
                              ),
                            )
                            .toList(),
                      ),
                      SizedBox(width: 30),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 30,
                          vertical: 13,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(5),
                          color: Color(0xFFFFE492),
                        ),
                        child: Text(
                          "Login",
                          style: TextStyle(
                            color: Colors.blue,
                            decoration: TextDecoration.none,
                            fontSize: 15,
                            fontWeight: FontWeight.w100,
                          ),
                        ),
                      ),
                      SizedBox(width: 10),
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
                      SizedBox(width: 10),
                    ],
                  ),
                ),
              ),
            if (Responsive.isMobile(context))
              Padding(
                padding: const EdgeInsets.only(right: 15),
                child: IconButton(
                  icon: Icon(Icons.menu, color: Colors.white),
                  onPressed: () {
                    globalKeys.currentState?.openDrawer();
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }

  @override
  // TODO: implement maxExtent
  double get maxExtent => 65;

  @override
  // TODO: implement minExtent
  double get minExtent => 60;

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) {
    return false;
  }
}
