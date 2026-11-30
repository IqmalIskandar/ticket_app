import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import '../models/ticket_model.dart';
import '../utils/app_styles.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _departureController = TextEditingController();
  final TextEditingController _arrivalController = TextEditingController();
  String _tripType = "Round Trip";

  @override
  void dispose() {
    _departureController.dispose();
    _arrivalController.dispose();
    super.dispose();
  }

  void _quickAddMatchingOrFirst() {
    setState(() {
      if (ticketList.isNotEmpty) {
        ticketList.first.isBooked = true;
      }
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Ticket added to Cart!")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        children: [
          const Gap(40),
          const Text("What are\nyou looking for?", style: AppStyles.headLineStyle1),
          const Gap(20),
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: const Color(0xFFF4F6FD),
              borderRadius: BorderRadius.circular(50),
            ),
            child: Row(
              children: ["One Way", "Round Trip"].map((type) {
                final isSelected = _tripType == type;
                return Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => _tripType = type),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        color: isSelected ? Colors.white : Colors.transparent,
                        borderRadius: BorderRadius.circular(50),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        type,
                        style: TextStyle(
                          fontWeight:
                          isSelected ? FontWeight.bold : FontWeight.w500,
                          color: isSelected ? textDarkColor : Colors.grey,
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          const Gap(20),
          TextField(
            controller: _departureController,
            decoration: InputDecoration(
              prefixIcon: const Icon(Icons.flight_takeoff, color: primaryColor),
              hintText: "Departure (e.g., KUL)",
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const Gap(12),
          TextField(
            controller: _arrivalController,
            decoration: InputDecoration(
              prefixIcon: const Icon(Icons.flight_land, color: primaryColor),
              hintText: "Arrival (e.g., HND)",
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const Gap(16),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: primaryColor,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onPressed: _quickAddMatchingOrFirst,
            child: Text("Find & Add $_tripType Ticket"),
          ),
          const Gap(24),
          const Text("Quick Select Flights", style: AppStyles.headLineStyle2),
          const Gap(10),
          ...ticketList.map(
                (ticket) => Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                title: Text("${ticket.fromCode} -> ${ticket.toCode} (${ticket.number})"),
                subtitle: Text("${ticket.date} • ${ticket.departureTime} • ${ticket.flyingTime}"),
                trailing: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: accentColor,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () {
                    setState(() {
                      ticket.isBooked = true;
                    });
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("${ticket.number} added to Cart")),
                    );
                  },
                  child: Text(ticket.isBooked ? "In Cart" : "Book ${ticket.price}"),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}