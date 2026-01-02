import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class ViewVaccineDetails extends StatefulWidget {
  @override
  _ViewVaccineDetailsState createState() => _ViewVaccineDetailsState();
}

class _ViewVaccineDetailsState extends State<ViewVaccineDetails> {
  List<dynamic> children = [];

  @override
  void initState() {
    super.initState();
    fetchChildDetails();
  }

  Future<void> fetchChildDetails() async {
    try {
      final pref = await SharedPreferences.getInstance();
      String? ip = pref.getString("url");
      String? lid = pref.getString("lid");

      if (ip == null || ip.isEmpty) {
        print("IP address not found in SharedPreferences.");
        return;
      }

      String url = ip + "user_view_vaccindetails"; // Make sure to include trailing slash in backend
      var response = await http.post(Uri.parse(url), body: {'lid':lid});

      if (response.statusCode == 200) {
        var jsondata = json.decode(response.body);
        print("Response body: ${response.body}");

        if (jsondata['status'] == 'ok' && jsondata['data'] != null) {
          setState(() {
            children = jsondata['data'];
          });
        } else {
          print("No children data found or status not OK");
        }
      } else {
        print("Failed to fetch data. Status code: ${response.statusCode}");
      }
    } catch (e) {
      print("Error: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Vaccination Details", style: TextStyle(color: Colors.white)),
        backgroundColor: Color(0xFFFFC0CB),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: children.isEmpty
          ? Center(child: Text("No vaccination details found."))
          : ListView.builder(
        padding: EdgeInsets.all(10),
        itemCount: children.length,
        itemBuilder: (context, index) {
          var child = children[index];
          return Card(
            elevation: 3,
            margin: EdgeInsets.symmetric(vertical: 10),
            child: ListTile(
              title: Text('Name: ${child['name']}'),
              subtitle: Text(
                'Date: ${child['date']}\n'
                    'Description: ${child['desc']}\n'
                    'Place: ${child['place']}',
              ),
            ),
          );
        },
      ),
    );
  }
}
