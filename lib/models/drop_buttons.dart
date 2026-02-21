import 'package:flutter/material.dart';

class DropButtons {
  String tittle;
  IconData icons;
  DropButtons({required this.icons, required this.tittle});
}

List<DropButtons> buttonsList = [
  DropButtons(icons: Icons.arrow_drop_down, tittle: "Product"),
  DropButtons(icons: Icons.arrow_drop_down, tittle: "Solution"),
  DropButtons(icons: Icons.arrow_drop_down, tittle: "Resources"),
  DropButtons(icons: Icons.arrow_drop_down, tittle: "Pricing"),
];
