import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import '../models/ticket_model.dart';
import '../utils/app_styles.dart';

class BookingScreen extends StatefulWidget {
  const BookingScreen({super.key});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  Destination _selectedFrom = popularDestinations[0];
  Destination _selectedTo = popularDestinations[12];
  String _selectedDate = "22 JUN";

  final List<String> _availableDates = [
    "15 JUN",
    "18 JUN",
    "22 JUN",
    "28 JUN",
    "04 JUL",
    "10 JUL",
  ];

  void _bookFlight() {
    if (_selectedFrom.code == _selectedTo.code) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Origin and destination cannot be the same city!'),
        ),
      );
      return;
    }

    final isDomestic =
        _selectedFrom.country == "Malaysia" && _selectedTo.country == "Malaysia";
    final flightNo = "MH ${100 + ticketList.length * 14}";
    final duration = isDomestic ? "1H 35M" : "6H 45M";
    final fare = isDomestic ? "\$85" : "\$460";

    setState(() {
      ticketList.add(
        TicketModel(
          fromCode: _selectedFrom.code,
          fromName: _selectedFrom.city,
          toCode: _selectedTo.code,
          toName: _selectedTo.city,
          flyingTime: duration,
          date: _selectedDate,
          departureTime: "10:15 AM",
          number: flightNo,
          price: fare,
          isBooked: true,
        ),
      );
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Booked ${_selectedFrom.city} (${_selectedFrom.code}) -> ${_selectedTo.city} (${_selectedTo.code})!',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        title: const Text('Book a Flight'),
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Gap(10),
            const Text("Select Route", style: AppStyles.headLineStyle2),
            const Gap(16),
            DropdownButtonFormField<Destination>(
              value: _selectedFrom,
              isExpanded: true,
              decoration: InputDecoration(
                labelText: 'From (City & Country)',
                prefixIcon: const Icon(Icons.flight_takeoff, color: primaryColor),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
              items: popularDestinations.map((dest) {
                return DropdownMenuItem(
                  value: dest,
                  child: Text(dest.displayLabel),
                );
              }).toList(),
              onChanged: (val) {
                if (val != null) setState(() => _selectedFrom = val);
              },
            ),
            const Gap(16),
            DropdownButtonFormField<Destination>(
              value: _selectedTo,
              isExpanded: true,
              decoration: InputDecoration(
                labelText: 'To (City & Country)',
                prefixIcon: const Icon(Icons.flight_land, color: accentColor),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
              items: popularDestinations.map((dest) {
                return DropdownMenuItem(
                  value: dest,
                  child: Text(dest.displayLabel),
                );
              }).toList(),
              onChanged: (val) {
                if (val != null) setState(() => _selectedTo = val);
              },
            ),
            const Gap(16),
            DropdownButtonFormField<String>(
              value: _selectedDate,
              decoration: InputDecoration(
                labelText: 'Departure Date',
                prefixIcon: const Icon(Icons.calendar_today, color: primaryColor),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
              items: _availableDates.map((date) {
                return DropdownMenuItem(value: date, child: Text(date));
              }).toList(),
              onChanged: (val) {
                if (val != null) setState(() => _selectedDate = val);
              },
            ),
            const Gap(28),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: accentColor,
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: _bookFlight,
              child: const Text(
                'Confirm Booking',
                style: TextStyle(fontSize: 18, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}