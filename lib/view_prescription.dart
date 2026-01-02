import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:url_launcher/url_launcher.dart';

class ViewPrescriptionScreen extends StatefulWidget {
  @override
  _ViewPrescriptionScreenState createState() => _ViewPrescriptionScreenState();
}

class _ViewPrescriptionScreenState extends State<ViewPrescriptionScreen> {
  List<dynamic> prescriptions = [];

  @override
  void initState() {
    super.initState();
    fetchPrescriptions();
  }

  Future<void> fetchPrescriptions() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      String ip = prefs.getString("url").toString();
      String lid = prefs.getString("lid").toString();
      String url = ip + "user_view_prescription";

      var response = await http.post(Uri.parse(url), body: {'lid': lid});
      var jsondata = json.decode(response.body);

      if (jsondata['status'] == 'ok') {
        setState(() {
          prescriptions = jsondata['data'];
        });
      }
    } catch (e) {
      print("Error fetching prescriptions: $e");
    }
  }

  Future<void> downloadFile(String url) async {
    if (await canLaunch(url)) {
      await launch(url); // Opens in browser or triggers download
    } else {
      print("Could not launch $url");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Prescriptions", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.pink[100],
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: prescriptions.isEmpty
          ? Center(child: Text("No prescriptions found"))
          : ListView.builder(
        padding: EdgeInsets.all(10),
        itemCount: prescriptions.length,
        itemBuilder: (context, index) {
          final prescription = prescriptions[index];
          return Card(
            elevation: 3,
            margin: EdgeInsets.symmetric(vertical: 8),
            child: ListTile(
              title: Text('Doctor: ${prescription['DOCTOR']}'),
              trailing: IconButton(
                icon: Icon(Icons.download_rounded, color: Colors.pink[100]),
                onPressed: () {
                  downloadFile(prescription['file']);
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
