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
  final TextEditingController _fromController = TextEditingController();
  final TextEditingController _toController = TextEditingController();

  @override
  void dispose() {
    _fromController.dispose();
    _toController.dispose();
    super.dispose();
  }

  void _bookFlight() {
    final fromText = _fromController.text.trim();
    final toText = _toController.text.trim();

    if (fromText.isEmpty || toText.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter both origin and destination')),
      );
      return;
    }

    final fromCode = fromText.length >= 3
        ? fromText.substring(0, 3).toUpperCase()
        : fromText.toUpperCase();
    final toCode = toText.length >= 3
        ? toText.substring(0, 3).toUpperCase()
        : toText.toUpperCase();

    setState(() {
      ticketList.add(
        TicketModel(
          fromCode: fromCode,
          fromName: fromText,
          toCode: toCode,
          toName: toText,
          flyingTime: "4H 30M",
          date: "15 JUN",
          departureTime: "10:00 AM",
          number: "FL 802",
          price: "\$250",
          isBooked: true,
        ),
      );
    });

    _fromController.clear();
    _toController.clear();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Flight booked and added to Cart!')),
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
            const Gap(20),
            TextField(
              controller: _fromController,
              decoration: InputDecoration(
                labelText: 'From (City / Airport)',
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const Gap(20),
            TextField(
              controller: _toController,
              decoration: InputDecoration(
                labelText: 'To (City / Airport)',
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const Gap(30),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: accentColor,
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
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