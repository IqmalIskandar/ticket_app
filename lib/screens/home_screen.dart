import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import '../models/ticket_model.dart';
import '../utils/app_styles.dart';
import '../widgets/ticket_view.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _searchQuery = "";

  @override
  Widget build(BuildContext context) {
    final filteredTickets = ticketList.where((ticket) {
      final q = _searchQuery.toLowerCase();
      return ticket.fromName.toLowerCase().contains(q) ||
          ticket.toName.toLowerCase().contains(q) ||
          ticket.fromCode.toLowerCase().contains(q) ||
          ticket.toCode.toLowerCase().contains(q) ||
          ticket.number.toLowerCase().contains(q);
    }).toList();

    return Scaffold(
      backgroundColor: bgColor,
      body: ListView(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Gap(40),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Good Morning", style: AppStyles.headLineStyle3),
                        Gap(5),
                        Text("Book Tickets", style: AppStyles.headLineStyle1),
                      ],
                    ),
                    Container(
                      height: 50,
                      width: 50,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: primaryColor,
                      ),
                      child: const Icon(
                        Icons.flight_takeoff,
                        color: Colors.white,
                        size: 28,
                      ),
                    ),
                  ],
                ),
                const Gap(25),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Colors.white,
                  ),
                  child: TextField(
                    onChanged: (value) {
                      setState(() {
                        _searchQuery = value;
                      });
                    },
                    decoration: const InputDecoration(
                      icon: Icon(Icons.search, color: Color(0xFFBFC2DF)),
                      hintText: "Search flights, cities, or codes...",
                      hintStyle: TextStyle(color: Color(0xFFBFC2DF)),
                      border: InputBorder.none,
                    ),
                  ),
                ),
                const Gap(30),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Upcoming Flights", style: AppStyles.headLineStyle2),
                    Text(
                      "View all",
                      style: TextStyle(
                        fontSize: 16,
                        color: primaryColor,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const Gap(15),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.only(left: 20),
            child: Row(
              children: filteredTickets.isEmpty
                  ? [
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 20),
                  child: Text("No matching flights found."),
                )
              ]
                  : filteredTickets
                  .map((singleTicket) => TicketView(ticket: singleTicket))
                  .toList(),
            ),
          ),
          const Gap(25),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Text("All Available Flights", style: AppStyles.headLineStyle2),
          ),
          const Gap(12),
          ...filteredTickets.map(
                (ticket) => Padding(
              padding: const EdgeInsets.only(left: 20, right: 4, bottom: 14),
              child: TicketView(ticket: ticket),
            ),
          ),
          const Gap(20),
        ],
      ),
    );
  }
}