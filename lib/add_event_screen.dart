import 'package:flutter/material.dart';
import 'event_model.dart';

class AddEventScreen extends StatefulWidget {
  final Function(Event) onAddEvent;

  const AddEventScreen({super.key, required this.onAddEvent});

  @override
  State<AddEventScreen> createState() => _AddEventScreenState();
}

class _AddEventScreenState extends State<AddEventScreen> {
  final _formKey = GlobalKey<FormState>();

  final titleController = TextEditingController();
  final dateController = TextEditingController();
  final descController = TextEditingController();

  bool isLoading = false;

  Future<void> submit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => isLoading = true);

    await Future.delayed(Duration(seconds: 1));

    widget.onAddEvent(Event(
      title: titleController.text,
      date: dateController.text,
      description: descController.text,
    ));

    Navigator.pop(context);
  }

  @override
  void dispose() {
    titleController.dispose();
    dateController.dispose();
    descController.dispose();
    super.dispose();
  }

  Widget buildField(String label, TextEditingController controller) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(),
        ),
        validator: (value) =>
            value == null || value.isEmpty ? "Enter $label" : null,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Add Event")),

      body: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [

              buildField("Title", titleController),
              buildField("Date", dateController),
              buildField("Description", descController),

              SizedBox(height: 20),

              isLoading
                  ? CircularProgressIndicator()
                  : ElevatedButton(
                      onPressed: submit,
                      child: Text("Add Event"),
                    ),
            ],
          ),
        ),
      ),
    );
  }
}