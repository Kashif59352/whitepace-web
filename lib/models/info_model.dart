class InfoModel {
  String heading;
  List<String> subList;
  InfoModel({required this.heading, required this.subList});
}

List<InfoModel> infoLost = [
  InfoModel(
    heading: "Product",
    subList: ["Overview", "Pricing", "Customer stories"],
  ),
  InfoModel(
    heading: "Resource",
    subList: ["Blog", "Guides & tutorials", "Help center"],
  ),
  InfoModel(
    heading: "Company",
    subList: ["About us", "Careers", "Customer stories","Media kit"],
  ),
];
