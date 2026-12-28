import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../services/auth_service.dart';

class BookingScreen extends StatefulWidget {
  const BookingScreen({super.key});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  final AuthService _authService = AuthService();

  static const List<String> _locations = [
    // Malaysia
    'Kuala Lumpur, Malaysia (KUL)',
    'Penang, Malaysia (PEN)',
    'Johor Bahru, Malaysia (JHB)',
    'Kota Kinabalu, Malaysia (BKI)',
    'Kuching, Malaysia (KCH)',
    'Langkawi, Malaysia (LGK)',
    'Ipoh, Malaysia (IPH)',
    'Miri, Malaysia (MYY)',
    'Sibu, Malaysia (SBW)',
    'Sandakan, Malaysia (SDK)',
    // Southeast Asia
    'Singapore (SIN)',
    'Bangkok, Thailand (BKK)',
    'Phuket, Thailand (HKT)',
    'Chiang Mai, Thailand (CNX)',
    'Jakarta, Indonesia (CGK)',
    'Bali / Denpasar, Indonesia (DPS)',
    'Surabaya, Indonesia (SUB)',
    'Manila, Philippines (MNL)',
    'Cebu, Philippines (CEB)',
    'Ho Chi Minh City, Vietnam (SGN)',
    'Hanoi, Vietnam (HAN)',
    'Da Nang, Vietnam (DAD)',
    'Phnom Penh, Cambodia (PNH)',
    'Vientiane, Laos (VTE)',
    'Bandar Seri Begawan, Brunei (BWN)',
    // East Asia
    'Tokyo, Japan (HND)',
    'Tokyo Narita, Japan (NRT)',
    'Osaka, Japan (KIX)',
    'Fukuoka, Japan (FUK)',
    'Sapporo, Japan (CTS)',
    'Seoul Incheon, South Korea (ICN)',
    'Busan, South Korea (PUS)',
    'Hong Kong (HKG)',
    'Taipei, Taiwan (TPE)',
    'Shanghai, China (PVG)',
    'Beijing, China (PEK)',
    'Guangzhou, China (CAN)',
    'Shenzhen, China (SZX)',
    'Chengdu, China (CTU)',
    // South Asia
    'Bengaluru, India (BLR)',
    'Chennai, India (MAA)',
    'Mumbai, India (BOM)',
    'New Delhi, India (DEL)',
    'Hyderabad, India (HYD)',
    'Colombo, Sri Lanka (CMB)',
    'Kathmandu, Nepal (KTM)',
    'Dhaka, Bangladesh (DAC)',
    'Male, Maldives (MLE)',
    // Middle East
    'Dubai, UAE (DXB)',
    'Abu Dhabi, UAE (AUH)',
    'Doha, Qatar (DOH)',
    'Riyadh, Saudi Arabia (RUH)',
    'Jeddah, Saudi Arabia (JED)',
    'Istanbul, Turkey (IST)',
    // Europe
    'London Heathrow, UK (LHR)',
    'Manchester, UK (MAN)',
    'Paris, France (CDG)',
    'Amsterdam, Netherlands (AMS)',
    'Frankfurt, Germany (FRA)',
    'Munich, Germany (MUC)',
    'Zurich, Switzerland (ZRH)',
    'Madrid, Spain (MAD)',
    'Barcelona, Spain (BCN)',
    'Rome, Italy (FCO)',
    'Milan, Italy (MXP)',
    // Oceania
    'Sydney, Australia (SYD)',
    'Melbourne, Australia (MEL)',
    'Perth, Australia (PER)',
    'Brisbane, Australia (BNE)',
    'Auckland, New Zealand (AKL)',
    // North America
    'Los Angeles, USA (LAX)',
    'San Francisco, USA (SFO)',
    'New York, USA (JFK)',
    'Seattle, USA (SEA)',
    'Vancouver, Canada (YVR)',
    'Toronto, Canada (YYZ)',
  ];

  static const List<String> _dates = [
    '22 JUN',
    '25 JUN',
    '30 JUN',
    '04 JUL',
    '05 JUL',
    '12 JUL',
    '19 JUL',
  ];

  String _fromLocation = 'Kuala Lumpur, Malaysia (KUL)';
  String _toLocation = 'Tokyo, Japan (HND)';
  String _departureDate = '22 JUN';
  int _passengers = 1;
  bool _isSigningOut = false;
  bool _isSavingBooking = false;

  String _shortCode(String location) {
    final match = RegExp(r'\(([^)]+)\)').firstMatch(location);
    return match != null ? '${location.split(',').first} (${match.group(1)})' : location;
  }

  Future<void> _handleSignOut() async {
    if (_isSigningOut) return;
    setState(() => _isSigningOut = true);
    try {
      await _authService.signOut();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Sign out failed: $e')),
      );
    } finally {
      if (mounted) {
        setState(() => _isSigningOut = false);
      }
    }
  }

  Future<void> _confirmBooking() async {
    if (_isSavingBooking) return;

    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please sign in before booking.')),
      );
      return;
    }

    final routeText = '${_shortCode(_fromLocation)} -> ${_shortCode(_toLocation)}';

    setState(() => _isSavingBooking = true);
    try {
      await FirebaseFirestore.instance.collection('bookings').add({
        'createdAt': FieldValue.serverTimestamp(),
        'date': _departureDate,
        'passengers': _passengers,
        'route': routeText,
        'userId': user.uid,
      });

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Booked: $routeText on $_departureDate ($_passengers pax)'),
        ),
      );
    } on FirebaseException catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Firestore error (${e.code}): ${e.message}')),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Booking failed: $e')),
      );
    } finally {
      if (mounted) {
        setState(() => _isSavingBooking = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Book a Flight'),
        actions: [
          IconButton(
            onPressed: _isSigningOut ? null : _handleSignOut,
            tooltip: 'Sign Out',
            icon: _isSigningOut
                ? const SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
                : const Icon(Icons.logout),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              DropdownButtonFormField<String>(
                initialValue: _fromLocation,
                isExpanded: true,
                decoration: const InputDecoration(
                  labelText: 'From',
                  border: OutlineInputBorder(),
                ),
                items: _locations
                    .map(
                      (loc) => DropdownMenuItem<String>(
                    value: loc,
                    child: Text(loc, overflow: TextOverflow.ellipsis),
                  ),
                )
                    .toList(),
                onChanged: (value) {
                  if (value != null) setState(() => _fromLocation = value);
                },
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                initialValue: _toLocation,
                isExpanded: true,
                decoration: const InputDecoration(
                  labelText: 'To',
                  border: OutlineInputBorder(),
                ),
                items: _locations
                    .map(
                      (loc) => DropdownMenuItem<String>(
                    value: loc,
                    child: Text(loc, overflow: TextOverflow.ellipsis),
                  ),
                )
                    .toList(),
                onChanged: (value) {
                  if (value != null) setState(() => _toLocation = value);
                },
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                initialValue: _departureDate,
                isExpanded: true,
                decoration: const InputDecoration(
                  labelText: 'Departure Date',
                  border: OutlineInputBorder(),
                ),
                items: _dates
                    .map(
                      (date) => DropdownMenuItem<String>(
                    value: date,
                    child: Text(date),
                  ),
                )
                    .toList(),
                onChanged: (value) {
                  if (value != null) setState(() => _departureDate = value);
                },
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  const Expanded(
                    child: Text(
                      'Passengers',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: _passengers > 1
                        ? () => setState(() => _passengers--)
                        : null,
                    icon: const Icon(Icons.remove_circle_outline),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Text(
                      '$_passengers',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () => setState(() => _passengers++),
                    icon: const Icon(Icons.add_circle_outline),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              FilledButton.tonal(
                onPressed: _isSavingBooking ? null : _confirmBooking,
                child: _isSavingBooking
                    ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
                    : const Text('Confirm Booking'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}