import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';

class AddFeedingReminderScreen extends StatefulWidget {
  const AddFeedingReminderScreen({super.key});

  @override
  State<AddFeedingReminderScreen> createState() => _AddFeedingReminderScreenState();
}

class _AddFeedingReminderScreenState extends State<AddFeedingReminderScreen> {
  final TextEditingController descController = TextEditingController();
  final TextEditingController timeController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  Future<void> _pickTime(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (picked != null) {
      final now = DateTime.now();
      final formattedTime = DateFormat.Hm().format(
        DateTime(now.year, now.month, now.day, picked.hour, picked.minute),
      );
      setState(() {
        timeController.text = formattedTime; // e.g., "14:30"
      });
    }
  }

  Future<void> _submitReminder() async {
    if (_formKey.currentState!.validate()) {
      final prefs = await SharedPreferences.getInstance();
      String? url = prefs.getString("url");
      String? lid = prefs.getString("lid");

      if (url == null || lid == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Missing user info or URL.")),
        );
        return;
      }

      final uri = Uri.parse("$url/add_feedingremainder");

      try {
        final response = await http.post(
          uri,
          body: {
            'desc': descController.text.trim(),
            'time': timeController.text.trim(), // Proper HH:mm format
            'lid': lid,
          },
        );

        if (response.statusCode == 200) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Reminder added successfully!")),
          );
          descController.clear();
          timeController.clear();
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("Failed to add reminder: ${response.statusCode}")),
          );
        }
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Error: $e")),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Add Feeding Reminder"),
        backgroundColor: Color(0xFFFFC0CB),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              _buildTextField(
                controller: descController,
                label: "Description",
                icon: Icons.notes,
                validator: (value) => value == null || value.isEmpty ? "Enter description" : null,
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: timeController,
                readOnly: true,
                onTap: () => _pickTime(context),
                decoration: const InputDecoration(
                  labelText: "Time (HH:mm)",
                  prefixIcon: Icon(Icons.access_time),
                  border: OutlineInputBorder(),
                ),
                validator: (value) => value == null || value.isEmpty ? "Select time" : null,
              ),
              const SizedBox(height: 30),
              Center(
                child: ElevatedButton(
                  onPressed: _submitReminder,
                  child: const Text("Submit"),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    bool obscureText = false,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        border: const OutlineInputBorder(),
      ),
      obscureText: obscureText,
      keyboardType: keyboardType,
      validator: validator,
    );
  }
}
