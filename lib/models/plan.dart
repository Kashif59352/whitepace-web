class Plan {
  String tittle;
  String amount;
  String subHeading;
  List<String> statementList;
  Plan({
    required this.tittle,
    required this.amount,
    required this.subHeading,
    required this.statementList,
  });
}

List<Plan> planList = [
  Plan(
    tittle: "Free",
    amount: "0",
    subHeading: "Capture ideas and find them quickly",
    statementList: ["Sync Unlimited device", "10 Gb Monthly update"],
  ),
  Plan(
    tittle: "Free",
    amount: "0",
    subHeading: "Capture ideas and find them quickly",
    statementList: [
      "Sync Unlimited device",
      "10 Gb Monthly update",
      "10 Gb Monthly update",
      "10 Gb Monthly update",
      "10 Gb Monthly update",
      "10 Gb Monthly update",
      "10 Gb Monthly update",
    ],
  ),
  Plan(
    tittle: "Free",
    amount: "0",
    subHeading: "Capture ideas and find them quickly",
    statementList: ["Sync Unlimited device", "10 Gb Monthly update"],
  ),
];
