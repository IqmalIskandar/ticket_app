class Destination {
  final String code;
  final String city;
  final String country;

  const Destination({
    required this.code,
    required this.city,
    required this.country,
  });

  String get displayLabel => "$city, $country ($code)";
}

const List<Destination> popularDestinations = [
  Destination(code: "KUL", city: "Kuala Lumpur", country: "Malaysia"),
  Destination(code: "PEN", city: "Penang", country: "Malaysia"),
  Destination(code: "BKI", city: "Kota Kinabalu", country: "Malaysia"),
  Destination(code: "KCH", city: "Kuching", country: "Malaysia"),
  Destination(code: "LGK", city: "Langkawi", country: "Malaysia"),
  Destination(code: "SIN", city: "Singapore", country: "Singapore"),
  Destination(code: "CGK", city: "Jakarta", country: "Indonesia"),
  Destination(code: "DPS", city: "Bali", country: "Indonesia"),
  Destination(code: "BKK", city: "Bangkok", country: "Thailand"),
  Destination(code: "HKT", city: "Phuket", country: "Thailand"),
  Destination(code: "SGN", city: "Ho Chi Minh City", country: "Vietnam"),
  Destination(code: "MNL", city: "Manila", country: "Philippines"),
  Destination(code: "HND", city: "Tokyo", country: "Japan"),
  Destination(code: "ICN", city: "Seoul", country: "South Korea"),
  Destination(code: "TPE", city: "Taipei", country: "Taiwan"),
  Destination(code: "HKG", city: "Hong Kong", country: "China"),
  Destination(code: "SYD", city: "Sydney", country: "Australia"),
  Destination(code: "DXB", city: "Dubai", country: "UAE"),
  Destination(code: "DOH", city: "Doha", country: "Qatar"),
  Destination(code: "LHR", city: "London", country: "United Kingdom"),
];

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
    toName: "Tokyo",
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
  TicketModel(
    fromCode: "KUL",
    fromName: "Kuala Lumpur",
    toCode: "ICN",
    toName: "Seoul",
    flyingTime: "6H 35M",
    date: "18 JUN",
    departureTime: "11:30 PM",
    number: "MH 066",
    price: "\$390",
    isBooked: false,
  ),
  TicketModel(
    fromCode: "PEN",
    fromName: "Penang",
    toCode: "BKK",
    toName: "Bangkok",
    flyingTime: "1H 50M",
    date: "20 JUN",
    departureTime: "02:45 PM",
    number: "FD 402",
    price: "\$115",
    isBooked: false,
  ),
  TicketModel(
    fromCode: "KUL",
    fromName: "Kuala Lumpur",
    toCode: "LHR",
    toName: "London",
    flyingTime: "13H 20M",
    date: "25 JUN",
    departureTime: "09:45 AM",
    number: "MH 002",
    price: "\$780",
    isBooked: false,
  ),
];