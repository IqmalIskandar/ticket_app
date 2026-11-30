import 'package:flutter/material.dart';
import '../models/ticket_model.dart';
import '../utils/app_styles.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  @override
  Widget build(BuildContext context) {
    final bookedTickets =
    ticketList.where((ticket) => ticket.isBooked).toList();

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        title: const Text('My Booked Tickets Cart'),
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
      ),
      body: bookedTickets.isEmpty
          ? const Center(
        child: Text(
          'No tickets in your cart yet!',
          style: TextStyle(fontSize: 16, color: Colors.grey),
        ),
      )
          : ListView.builder(
        itemCount: bookedTickets.length,
        padding: const EdgeInsets.all(16),
        itemBuilder: (context, index) {
          final ticket = bookedTickets[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 15),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              leading: const CircleAvatar(
                backgroundColor: primaryColor,
                child: Icon(Icons.flight, color: Colors.white),
              ),
              title: Text(
                "${ticket.fromName} (${ticket.fromCode}) -> ${ticket.toName} (${ticket.toCode})",
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 8.0),
                child: Text(
                  "Date: ${ticket.date} | Flight: ${ticket.number}",
                ),
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    ticket.price,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: accentColor,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete_outline, color: Colors.red),
                    onPressed: () {
                      setState(() {
                        ticket.isBooked = false;
                      });
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}