import 'package:flutter/material.dart';
import 'event_model.dart';

class EventDetailScreen extends StatelessWidget {
  final Event event;

  const EventDetailScreen({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Event Details"),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            SizedBox(height: 10),

            // Event Icon Banner
            Center(
              child: CircleAvatar(
                radius: 45,
                backgroundColor: Colors.deepPurple.shade100,
                child: Icon(Icons.event, size: 48, color: Colors.deepPurple),
              ), // CircleAvatar
            ),

            SizedBox(height: 24),

            // Title
            Text(
              event.title,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1A0050),
              ),
            ), // Text

            SizedBox(height: 12),

            // Date Row
            Row(
              children: [
                Icon(Icons.calendar_today, color: Colors.deepPurple, size: 18),
                SizedBox(width: 8),
                Text(
                  event.date,
                  style: TextStyle(fontSize: 15, color: Colors.deepPurple),
                ),
              ],
            ), // Row

            SizedBox(height: 20),

            Divider(),

            SizedBox(height: 12),

            // Description label
            Text(
              "About this Event",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1A0050),
              ),
            ), // Text

            SizedBox(height: 8),

            // Description text
            Text(
              event.description,
              style: TextStyle(
                fontSize: 15,
                color: Colors.black87,
                height: 1.6,
              ),
            ), //Text

          ],
        ), // Column
      ), // Padding
    ); // Scaffold
  }
}
