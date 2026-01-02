import 'package:flutter/material.dart';
import 'package:newborncare/add_feedbackremainder.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class ViewFeedingReminder extends StatefulWidget {
  @override
  _ViewFeedingReminderState createState() => _ViewFeedingReminderState();
}

class _ViewFeedingReminderState extends State<ViewFeedingReminder> {
  List<dynamic> reminders = [];

  @override
  void initState() {
    super.initState();
    fetchFeedingReminders();
  }

  Future<void> fetchFeedingReminders() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      String ip = prefs.getString("url").toString();
      String lid = prefs.getString("lid").toString();
      String url = ip + "view_feedingremainder";

      var response = await http.post(Uri.parse(url), body: {'lid': lid});
      var jsondata = json.decode(response.body);

      if (jsondata['status'] == 'ok') {
        setState(() {
          reminders = jsondata['data'];
        });
      }
    } catch (e) {
      print("Error fetching feeding reminders: $e");
    }
  }

  void onAddPressed() {
      Navigator.push(context, MaterialPageRoute(builder: (context)=>AddFeedingReminderScreen()))   ;

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Feeding Reminders", style: TextStyle(color: Colors.white)),
        backgroundColor: Color(0xFFFFC0CB),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: reminders.isEmpty
          ? Center(child: Text("No reminders found"))
          : ListView.builder(
        padding: EdgeInsets.all(10),
        itemCount: reminders.length,
        itemBuilder: (context, index) {
          return Card(
            elevation: 3,
            margin: EdgeInsets.symmetric(vertical: 8),
            child: ListTile(
              title: Text('Time: ${reminders[index]['time']}'),
              subtitle: Text('Description: ${reminders[index]['desc']}'),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: onAddPressed,
        backgroundColor: Color(0xFFFFC0CB),
        child: Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}
