import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../bloc/booking_bloc.dart';
import 'home_page.dart';

class ReservationPage extends StatefulWidget {
  final String courtName;
  const ReservationPage({super.key, required this.courtName});

  @override
  _ReservationPageState createState() => _ReservationPageState();
}

class _ReservationPageState extends State<ReservationPage> {
  DateTime selectedDate = DateTime.now();
  String? selectedTime;
  
  final List<String> times = ["6:00 PM", "7:00 PM", "8:00 PM", "9:00 PM"];

  String get _formattedDate {
    String month = selectedDate.month.toString().padLeft(2, '0');
    String day = selectedDate.day.toString().padLeft(2, '0');
    return "${selectedDate.year}-$month-$day";
  }

  void _confirmBooking() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        title: const Text("Confirm Reservation"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Court: ${widget.courtName}"),
            Text("Date: $_formattedDate"),
            Text("Time: $selectedTime"),
            const SizedBox(height: 15),
            const Text(
              "Payment: Cash at Field",
              style: TextStyle(fontWeight: FontWeight.bold, color: Colors.green),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
            onPressed: () {
              context.read<BookingBloc>().add(
                    AddBooking(
                      courtName: widget.courtName,
                      date: _formattedDate,
                      timeSlot: selectedTime!,
                    ),
                  );

              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("Booking Successful!"),
                  backgroundColor: Colors.green,
                  behavior: SnackBarBehavior.floating,
                ),
              );

              Navigator.pop(context); 

              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => const HomePage()),
                (route) => false,
              );
            },
            child: const Text("Confirm", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Reservation"),
        backgroundColor: Colors.green[700],
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          CalendarDatePicker(
            initialDate: selectedDate,
            firstDate: DateTime.now(),
            lastDate: DateTime.now().add(const Duration(days: 30)),
            onDateChanged: (date) {
              setState(() {
                selectedDate = date;
                selectedTime = null;
              });
            },
          ),
          const Divider(),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 10),
            child: Text("Available Slots", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          ),
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance
                  .collectionGroup('reservations')
                  .where('arenaName', isEqualTo: widget.courtName)
                  .where('dateTime', isGreaterThanOrEqualTo: "$_formattedDate at 0:00")
                  .snapshots(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                final bookedDocs = snapshot.data?.docs ?? [];
                List<String> bookedSlots = bookedDocs.map((doc) => doc['dateTime'] as String).toList();

                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: times.map((t) {
                      String fullSlotCheck = "$_formattedDate at $t";
                      bool isBooked = bookedSlots.contains(fullSlotCheck);

                      return ChoiceChip(
                        label: Text(t),
                        selected: selectedTime == t,
                        onSelected: isBooked ? null : (val) => setState(() => selectedTime = t),
                        selectedColor: Colors.green[400],
                        disabledColor: Colors.grey[200],
                        labelStyle: TextStyle(
                          color: isBooked ? Colors.grey : Colors.black,
                          decoration: isBooked ? TextDecoration.lineThrough : null,
                        ),
                      );
                    }).toList(),
                  ),
                );
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.all(20),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 55),
                backgroundColor: Colors.green,
              ),
              onPressed: selectedTime == null ? null : _confirmBooking,
              child: const Text("Confirm Reservation", style: TextStyle(color: Colors.white)),
            ),
          ),
        ],
      ),
    );
  }
}