import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

class AddBabyScreen extends StatefulWidget {
  const AddBabyScreen({super.key});

  @override
  State<AddBabyScreen> createState() => _AddBabyScreenState();
}

class _AddBabyScreenState extends State<AddBabyScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController weightController = TextEditingController();
  final TextEditingController ageController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  Future<void> _submitBabyDetails() async {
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

      final uri = Uri.parse("$url/add_baby");

      try {
        final response = await http.post(
          uri,
          body: {
            'name': nameController.text.trim(),
            'weight': weightController.text.trim(),
            'age': ageController.text.trim(),
            'lid': lid,
          },
        );

        if (response.statusCode == 200) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Baby details added successfully!")),
          );
          // Navigate or reset the form
          nameController.clear();
          weightController.clear();
          ageController.clear();
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("Failed to add baby: ${response.statusCode}")),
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
      appBar: AppBar(title: const Text("Add Baby Details")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              _buildTextField(
                controller: nameController,
                label: "Baby's Name",
                icon: Icons.child_care,
                validator: (value) => value == null || value.isEmpty
                    ? "Enter baby name"
                    : null,
              ),
              const SizedBox(height: 20),
              _buildTextField(
                controller: weightController,
                label: "Weight (kg)",
                icon: Icons.monitor_weight,
                keyboardType: TextInputType.number,
                validator: (value) => value == null || value.isEmpty
                    ? "Enter weight"
                    : null,
              ),
              const SizedBox(height: 20),
              _buildTextField(
                controller: ageController,
                label: "Age (months)",
                icon: Icons.cake,
                keyboardType: TextInputType.number,
                validator: (value) => value == null || value.isEmpty
                    ? "Enter age"
                    : null,
              ),
              const SizedBox(height: 30),
              Center(
                child: ElevatedButton(
                  onPressed: _submitBabyDetails,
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
