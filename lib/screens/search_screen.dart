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
  Destination _fromDest = popularDestinations[0];
  Destination _toDest = popularDestinations[5];
  String _tripType = "Round Trip";

  void _findAndAddRoute() {
    if (_fromDest.code == _toDest.code) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please pick two different cities.")),
      );
      return;
    }

    setState(() {
      final existing = ticketList.where(
            (t) => t.fromCode == _fromDest.code && t.toCode == _toDest.code,
      );

      if (existing.isNotEmpty) {
        existing.first.isBooked = true;
      } else {
        ticketList.add(
          TicketModel(
            fromCode: _fromDest.code,
            fromName: _fromDest.city,
            toCode: _toDest.code,
            toName: _toDest.city,
            flyingTime: _tripType == "Round Trip" ? "5H 20M" : "2H 40M",
            date: "24 JUN",
            departureTime: "01:15 PM",
            number: "AK ${310 + ticketList.length}",
            price: _tripType == "Round Trip" ? "\$320" : "\$175",
            isBooked: true,
          ),
        );
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          "$_tripType (${_fromDest.code} -> ${_toDest.code}) added to Cart!",
        ),
      ),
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
          DropdownButtonFormField<Destination>(
            value: _fromDest,
            isExpanded: true,
            decoration: InputDecoration(
              prefixIcon: const Icon(Icons.flight_takeoff, color: primaryColor),
              labelText: "Departure City",
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
            ),
            items: popularDestinations
                .map((d) => DropdownMenuItem(value: d, child: Text(d.displayLabel)))
                .toList(),
            onChanged: (val) {
              if (val != null) setState(() => _fromDest = val);
            },
          ),
          const Gap(12),
          DropdownButtonFormField<Destination>(
            value: _toDest,
            isExpanded: true,
            decoration: InputDecoration(
              prefixIcon: const Icon(Icons.flight_land, color: accentColor),
              labelText: "Arrival City",
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
            ),
            items: popularDestinations
                .map((d) => DropdownMenuItem(value: d, child: Text(d.displayLabel)))
                .toList(),
            onChanged: (val) {
              if (val != null) setState(() => _toDest = val);
            },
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
            onPressed: _findAndAddRoute,
            child: Text("Find & Book $_tripType"),
          ),
          const Gap(24),
          const Text("Popular Routes", style: AppStyles.headLineStyle2),
          const Gap(10),
          ...ticketList.map(
                (ticket) => Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                title: Text("${ticket.fromName} (${ticket.fromCode}) -> ${ticket.toName} (${ticket.toCode})"),
                subtitle: Text("${ticket.number} • ${ticket.date} • ${ticket.flyingTime}"),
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