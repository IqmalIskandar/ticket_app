class TicketModel {
  final String fromCode;
  final String fromName;
  final String toCode;
  final String toName;
  final String flyingTime;
  final String date;
  final String departureTime;
  final String number;
  final String price;
  bool isBooked;

  TicketModel({
    required this.fromCode,
    required this.fromName,
    required this.toCode,
    required this.toName,
    required this.flyingTime,
    required this.date,
    required this.departureTime,
    required this.number,
    required this.price,
    this.isBooked = false,
  });
}

final List<TicketModel> ticketList = [
  TicketModel(
    fromCode: "KUL",
    fromName: "Kuala Lumpur",
    toCode: "HND",
    toName: "Tokyo Haneda",
    flyingTime: "7H 15M",
    date: "12 JUN",
    departureTime: "08:30 AM",
    number: "MH 070",
    price: "\$420",
    isBooked: false,
  ),
  TicketModel(
    fromCode: "KUL",
    fromName: "Kuala Lumpur",
    toCode: "SIN",
    toName: "Singapore",
    flyingTime: "1H 10M",
    date: "14 JUN",
    departureTime: "11:15 AM",
    number: "AK 703",
    price: "\$95",
    isBooked: false,
  ),
];