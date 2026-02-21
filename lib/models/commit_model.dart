import 'package:flutter/material.dart';

class CommitModel {
  IconData iconData;
  String description;
  String image;
  String name;
  String designation;
  CommitModel({
    required this.iconData,
    required this.description,
    required this.image,
    required this.name,
    required this.designation,
  });
}

List<CommitModel> commitList = [
  CommitModel(
    iconData: Icons.format_quote,
    description:
        "Whitepate helped our team streamline workflows and improve productivity across departments.",
    image:
        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQh8okCW3OTza9G2k37JBIiSjr9_NF0RnJ3Aw&s",
    name: "Daniel Carter",
    designation: "Product Manager, TechNova",
  ),
  CommitModel(
    iconData: Icons.format_quote,
    description:
        "The collaboration features are outstanding. Our remote teams work more efficiently than ever before.",
    image:
        "https://media.licdn.com/dms/image/v2/C4D03AQFDMETjegU92w/profile-displayphoto-shrink_200_200/profile-displayphoto-shrink_200_200/0/1643035090707?e=2147483647&v=beta&t=1-qxMKtpO3dTKXLIEVu2vEHjJ6G_P9o0iCVu9bKmSAk",
    name: "Sophia Martinez",
    designation: "HR Director, GlobalSoft",
  ),
  CommitModel(
    iconData: Icons.format_quote,
    description:
        "A complete project management solution that simplified our daily operations and reporting process.",
    image:
        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQOLOqJyBTGjFtvO1my7bVuMxiMaYngmawJCQ&s",
    name: "James Robertson",
    designation: "Operations Lead, BrightFuture Inc.",
  ),
];
