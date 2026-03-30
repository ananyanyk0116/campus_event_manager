import 'package:flutter/material.dart';
import 'event_model.dart';
import 'add_event_screen.dart';
import 'event_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _isLoading = true;

  // Dart Collections - List of Events
  List<Event> events = [];

  @override
  void initState() {
    super.initState();
    _loadEvents();
  }

  // Async Programming - Simulated delay while loading events
  Future<void> _loadEvents() async {
    await Future.delayed(Duration(seconds: 2));

    setState(() {
      events = [
        Event(
          title: "Cybersecurity Workshop",
          date: "20 March 2026",
          description:
              "A hands-on workshop covering cybersecurity basics, essential skills to protect systems, networks, and data from digital threats..",
        ),
        Event(
          title: "Hackathon 2026",
          date: "28 March 2026",
          description:
              "24-hour coding competition. Build innovative solutions for real-world problems.",
        ),
        Event(
          title: "AI & ML Seminar",
          date: "29 March 2026",
          description:
              "Expert talk on Artificial Intelligence and Machine Learning trends in 2026.",
        ),
        Event(
          title: "Prompt Engineering Bootcamp",
          date: "4 April 2026",
          description:
              "Intensive 3-day bootcamp covering Prompt Engineering fundamentals.",
        ),
      ];
      _isLoading = false;
    });
  }

  // Add Event using setState
  void _addEvent(Event event) {
    setState(() {
      events.add(event);
    });
  }

  // Delete Event using setState
  void _deleteEvent(int index) {
    setState(() {
      events.removeAt(index);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Event deleted successfully"),
        backgroundColor: Colors.red.shade400,
        duration: Duration(seconds: 2),
      ),
    );
  }

  // Navigate to Add Event Screen
  void _goToAddEvent() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AddEventScreen(onAddEvent: _addEvent),
      ),
    );
  }

  // Navigate to Event Detail Screen
  void _goToDetail(Event event) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => EventDetailScreen(event: event)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Campus Event Manager"),
        backgroundColor: Colors.deepPurple,
      ),

      body: _isLoading
          ? Center(child: CircularProgressIndicator())
          : Column(
              children: [
                // Header
                Container(
                  width: double.infinity,
                  color: Colors.deepPurple,
                  padding: EdgeInsets.all(16),
                  child: Text(
                    "Total Events: ${events.length}",
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                ),

                // Event List
                Expanded(
                  child: events.isEmpty
                      ? Center(child: Text("No events available"))
                      : ListView.builder(
                          itemCount: events.length,
                          itemBuilder: (context, index) {
                            final event = events[index];

                            return ListTile(
                              leading: Icon(Icons.event),
                              title: Text(event.title),
                              subtitle: Text(event.date),
                              trailing: IconButton(
                                icon: Icon(Icons.delete, color: Colors.red),
                                onPressed: () => _deleteEvent(index),
                              ),
                              onTap: () => _goToDetail(event),
                            );
                          },
                        ),
                ),
              ],
            ),

      floatingActionButton: FloatingActionButton.extended(
        onPressed: _goToAddEvent,
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        icon: Icon(Icons.add),
        label: Text("Add Event"),
      ),
    );
  }
}
