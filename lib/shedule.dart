//
//
//
// import 'dart:convert';
// import 'package:http/http.dart' as http;
// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';
//
// import 'home.dart';
//
// class ViewSchedule extends StatefulWidget {
//   final String expertId;
//   const ViewSchedule({Key? key, required this.expertId}) : super(key: key);
//
//   @override
//   State<ViewSchedule> createState() => _ViewScheduleState();
// }
//
// class _ViewScheduleState extends State<ViewSchedule> {
//   List<String> scheduleIds = [];
//   List<String> date_ = [];
//   List<String> from_time_ = [];
//   List<String> to_time_ = [];
//
//   @override
//   void initState() {
//     super.initState();
//     viewSchedule();
//   }
//
//   Future<void> viewSchedule() async {
//     try {
//       final pref = await SharedPreferences.getInstance();
//       String ip = pref.getString("url") ?? "";
//       String lid = pref.getString("lid") ?? "";
//
//       if (ip.isEmpty || lid.isEmpty) {
//         print("Error: Missing API URL or lid in SharedPreferences.");
//         return;
//       }
//
//       String url = "$ip/motherview_shedule";
//       print("Fetching schedule from: $url");
//
//       var response = await http.post(
//         Uri.parse(url),
//         body: {'lid': lid, 'expert_id': widget.expertId},
//       );
//
//       if (response.statusCode == 200) {
//         var jsonData = json.decode(response.body);
//         print("API Response: $jsonData");
//
//         if (jsonData['status'] == "ok" && jsonData['data'] != null) {
//           var arr = jsonData["data"];
//
//           List<String> scheduleIdsTemp = [];
//           List<String> dateTemp = [];
//           List<String> from_timeTemp = [];
//           List<String> to_timeTemp = [];
//
//           for (var item in arr) {
//             scheduleIdsTemp.add(item['id'].toString()); // Store schedule ID
//             dateTemp.add(item['date'].toString());
//             from_timeTemp.add(item['from_time'].toString());
//             to_timeTemp.add(item['to_time'].toString());
//           }
//
//           setState(() {
//             scheduleIds = scheduleIdsTemp;
//             date_ = dateTemp;
//             from_time_ = from_timeTemp;
//             to_time_ = to_timeTemp;
//           });
//
//           print("Schedule Loaded Successfully");
//         } else {
//           print("Error: Invalid response data.");
//         }
//       } else {
//         print("Error: API request failed with status code ${response.statusCode}");
//       }
//     } catch (e) {
//       print("Error: $e");
//     }
//   }
//
//   Future<void> bookNow(String? shedule_id) async {
//     if (shedule_id == null || shedule_id.isEmpty) {
//       print("Error: sheduleId is null or empty");
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text("Error: Schedule ID is missing!")),
//       );
//       return;
//     }
//
//     try {
//       final pref = await SharedPreferences.getInstance();
//       String ip = pref.getString("url") ?? "";
//       String lid = pref.getString("lid") ?? "";
//
//       if (ip.isEmpty || lid.isEmpty) {
//         print("Error: Missing API URL or lid in SharedPreferences.");
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text("Error: Missing API URL or login ID.")),
//         );
//         return;
//       }
//
//       String url = "$ip/booknow";
//       print("Booking schedule: $url with sheduleId: $shedule_id and lid: $lid");
//
//       var response = await http.post(
//         Uri.parse(url),
//         body: {'shedule_id': shedule_id, 'lid': lid},
//       );
//
//       if (response.statusCode == 200) {
//         var jsonData = json.decode(response.body);
//
//         if (jsonData['task'] == 'ok') {
//           ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(content: Text("Booking successful!")),
//           );
//
//           // Navigate to Home Page after 2 seconds
//           Future.delayed(Duration(seconds: 2), () {
//             Navigator.pushReplacementNamed(context, '/home'); // Adjust this route as per your app
//           });
//
//         } else {
//           String errorMessage = jsonData['message'] ?? "Unknown error occurred";
//           ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(content: Text("Booking failed: $errorMessage")),
//           );
//         }
//       } else {
//         print("Error: API request failed with status code ${response.statusCode}");
//       }
//     } catch (e) {
//       print("Error: $e");
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("View Schedule", style: TextStyle(color: Colors.black)),
//         leading: IconButton(
//           icon: Icon(Icons.arrow_back),
//           onPressed: () {
//             Navigator.pop(context);
//           },
//         ),
//       ),
//       body: date_.isEmpty
//           ? Center(child: CircularProgressIndicator())
//           : ListView.builder(
//         physics: BouncingScrollPhysics(),
//         itemCount: date_.length,
//         itemBuilder: (BuildContext context, int index) {
//           return Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: Card(
//               elevation: 5,
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(10.0),
//               ),
//               child: Padding(
//                 padding: const EdgeInsets.all(12.0),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     buildInfoRow("Date", date_[index]),
//                     buildInfoRow("From Time", from_time_[index]),
//                     buildInfoRow("To Time", to_time_[index]),
//                     SizedBox(height: 10),
//                     Center(
//                       child: ElevatedButton(
//                         onPressed: () {
//                           bookNow(scheduleIds[index]); // Pass the correct schedule ID
//                           Navigator.push(context, MaterialPageRoute(builder: (context) => home()));
//                         },
//                         child: Text("Book Now"),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
//
//   Widget buildInfoRow(String label, String value) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 4.0),
//       child: Row(
//         children: [
//           SizedBox(width: 10),
//           Text("$label: ", style: TextStyle(fontWeight: FontWeight.bold)),
//           Expanded(child: Text(value)),
//         ],
//       ),
//     );
//   }
// }



//
// import 'dart:convert';
// import 'package:http/http.dart' as http;
// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';
//
// import 'home.dart';
//
// class ViewSchedule extends StatefulWidget {
//   final String expertId;
//   const ViewSchedule({Key? key, required this.expertId}) : super(key: key);
//
//   @override
//   State<ViewSchedule> createState() => _ViewScheduleState();
// }
//
// class _ViewScheduleState extends State<ViewSchedule> {
//   List<String> scheduleIds = [];
//   List<String> date_ = [];
//   List<String> from_time_ = [];
//   List<String> to_time_ = [];
//
//   @override
//   void initState() {
//     super.initState();
//     viewSchedule();
//   }
//
//   Future<void> viewSchedule() async {
//     try {
//       final pref = await SharedPreferences.getInstance();
//       String ip = pref.getString("url") ?? "";
//       String lid = pref.getString("lid") ?? "";
//
//       if (ip.isEmpty || lid.isEmpty) {
//         print("Error: Missing API URL or lid in SharedPreferences.");
//         return;
//       }
//
//       String url = "$ip/motherview_shedule";
//       var response = await http.post(
//         Uri.parse(url),
//         body: {'lid': lid, 'expert_id': widget.expertId},
//       );
//
//       if (response.statusCode == 200) {
//         var jsonData = json.decode(response.body);
//         if (jsonData['status'] == "ok" && jsonData['data'] != null) {
//           var arr = jsonData["data"];
//
//           setState(() {
//             scheduleIds = arr.map<String>((item) => item['id'].toString()).toList();
//             date_ = arr.map<String>((item) => item['date'].toString()).toList();
//             from_time_ = arr.map<String>((item) => item['from_time'].toString()).toList();
//             to_time_ = arr.map<String>((item) => item['to_time'].toString()).toList();
//           });
//         }
//       }
//     } catch (e) {
//       print("Error: $e");
//     }
//   }
//
//   Future<void> bookNow(String? shedule_id) async {
//     if (shedule_id == null || shedule_id.isEmpty) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text("Error: Schedule ID is missing!")),
//       );
//       return;
//     }
//
//     try {
//       final pref = await SharedPreferences.getInstance();
//       String ip = pref.getString("url") ?? "";
//       String lid = pref.getString("lid") ?? "";
//
//       if (ip.isEmpty || lid.isEmpty) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text("Error: Missing API URL or login ID.")),
//         );
//         return;
//       }
//
//       String url = "$ip/booknow";
//       var response = await http.post(
//         Uri.parse(url),
//         body: {'shedule_id': shedule_id, 'lid': lid},
//       );
//
//       if (response.statusCode == 200) {
//         var jsonData = json.decode(response.body);
//         if (jsonData['task'] == 'ok') {
//           ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(content: Text("Booking successful!")),
//           );
//           Future.delayed(Duration(seconds: 2), () {
//             Navigator.pushReplacementNamed(context, '/home');
//           });
//         } else {
//           String errorMessage = jsonData['message'] ?? "Unknown error occurred";
//           ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(content: Text("Booking failed: $errorMessage")),
//           );
//         }
//       }
//     } catch (e) {
//       print("Error: $e");
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("View Schedule", style: TextStyle(color: Colors.white)),
//         flexibleSpace: Container(
//           decoration: BoxDecoration(
//             gradient: LinearGradient(
//               colors: [Colors.teal, Colors.green],
//               begin: Alignment.topLeft,
//               end: Alignment.bottomRight,
//             ),
//           ),
//         ),
//         leading: IconButton(
//           icon: Icon(Icons.arrow_back, color: Colors.white),
//           onPressed: () {
//             Navigator.pop(context);
//           },
//         ),
//       ),
//       body: date_.isEmpty
//           ? Center(child: CircularProgressIndicator())
//           : ListView.builder(
//         physics: BouncingScrollPhysics(),
//         itemCount: date_.length,
//         itemBuilder: (BuildContext context, int index) {
//           return Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//             child: Container(
//               decoration: BoxDecoration(
//                 gradient: LinearGradient(
//                   colors: [Colors.white, Colors.teal.shade100],
//                   begin: Alignment.topLeft,
//                   end: Alignment.bottomRight,
//                 ),
//                 borderRadius: BorderRadius.circular(15),
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.teal.shade200.withOpacity(0.5),
//                     spreadRadius: 2,
//                     blurRadius: 5,
//                     offset: Offset(0, 3),
//                   ),
//                 ],
//               ),
//               child: Padding(
//                 padding: const EdgeInsets.all(16.0),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     buildInfoRow(Icons.calendar_today, "Date", date_[index]),
//                     buildInfoRow(Icons.access_time, "From", from_time_[index]),
//                     buildInfoRow(Icons.access_time, "To", to_time_[index]),
//                     SizedBox(height: 12),
//                     Center(
//                       child: ElevatedButton(
//                         onPressed: () {
//                           bookNow(scheduleIds[index]);
//                         },
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: Colors.teal,
//                           padding: EdgeInsets.symmetric(horizontal: 30, vertical: 12),
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(10),
//                           ),
//                         ),
//                         child: Text("Book Now", style: TextStyle(fontSize: 16)),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
//
//   Widget buildInfoRow(IconData icon, String label, String value) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 6.0),
//       child: Row(
//         children: [
//           Icon(icon, color: Colors.teal),
//           SizedBox(width: 10),
//           Text("$label: ", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
//           Expanded(
//             child: Text(
//               value,
//               style: TextStyle(fontSize: 16),
//               overflow: TextOverflow.ellipsis,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

//
// import 'dart:convert';
// import 'package:http/http.dart' as http;
// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';
//
// import 'home.dart';
//
// class ViewSchedule extends StatefulWidget {
//   final String expertId;
//   const ViewSchedule({Key? key, required this.expertId}) : super(key: key);
//
//   @override
//   State<ViewSchedule> createState() => _ViewScheduleState();
// }
//
// class _ViewScheduleState extends State<ViewSchedule> {
//   List<String> scheduleIds = [];
//   List<String> date_ = [];
//   List<String> from_time_ = [];
//   List<String> to_time_ = [];
//
//   @override
//   void initState() {
//     super.initState();
//     viewSchedule();
//   }
//
//   Future<void> viewSchedule() async {
//     try {
//       final pref = await SharedPreferences.getInstance();
//       String ip = pref.getString("url") ?? "";
//       String lid = pref.getString("lid") ?? "";
//
//       if (ip.isEmpty || lid.isEmpty) {
//         print("Error: Missing API URL or lid in SharedPreferences.");
//         return;
//       }
//
//       String url = "$ip/motherview_shedule";
//       var response = await http.post(
//         Uri.parse(url),
//         body: {'lid': lid, 'expert_id': widget.expertId},
//       );
//
//       if (response.statusCode == 200) {
//         var jsonData = json.decode(response.body);
//         if (jsonData['status'] == "ok" && jsonData['data'] != null) {
//           var arr = jsonData["data"];
//
//           setState(() {
//             scheduleIds = arr.map<String>((item) => item['id'].toString()).toList();
//             date_ = arr.map<String>((item) => item['date'].toString()).toList();
//             from_time_ = arr.map<String>((item) => item['from_time'].toString()).toList();
//             to_time_ = arr.map<String>((item) => item['to_time'].toString()).toList();
//           });
//         }
//       }
//     } catch (e) {
//       print("Error: $e");
//     }
//   }
//
//   Future<void> bookNow(String? shedule_id) async {
//     if (shedule_id == null || shedule_id.isEmpty) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text("Error: Schedule ID is missing!")),
//       );
//       return;
//     }
//
//     try {
//       final pref = await SharedPreferences.getInstance();
//       String ip = pref.getString("url") ?? "";
//       String lid = pref.getString("lid") ?? "";
//
//       if (ip.isEmpty || lid.isEmpty) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text("Error: Missing API URL or login ID.")),
//         );
//         return;
//       }
//
//       String url = "$ip/booknow";
//       var response = await http.post(
//         Uri.parse(url),
//         body: {'shedule_id': shedule_id, 'lid': lid},
//       );
//
//       if (response.statusCode == 200) {
//         var jsonData = json.decode(response.body);
//         if (jsonData['task'] == 'ok') {
//           ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(content: Text("Booking successful!")),
//           );
//           Future.delayed(Duration(seconds: 2), () {
//             Navigator.pushReplacementNamed(context, '/home');
//           });
//         } else {
//           String errorMessage = jsonData['message'] ?? "Unknown error occurred";
//           ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(content: Text("Booking failed: $errorMessage")),
//           );
//         }
//       }
//     } catch (e) {
//       print("Error: $e");
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("View Schedule", style: TextStyle(color: Colors.white)),
//         backgroundColor: Colors.pinkAccent,
//         leading: IconButton(
//           icon: Icon(Icons.arrow_back, color: Colors.white),
//           onPressed: () {
//             Navigator.pop(context);
//           },
//         ),
//       ),
//       body: date_.isEmpty
//           ? Center(child: CircularProgressIndicator())
//           : ListView.builder(
//         physics: BouncingScrollPhysics(),
//         itemCount: date_.length,
//         itemBuilder: (BuildContext context, int index) {
//           return Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//             child: Container(
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(15),
//                 border: Border.all(color: Colors.pinkAccent.shade100, width: 2),
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.pinkAccent.shade100.withOpacity(0.5),
//                     spreadRadius: 2,
//                     blurRadius: 5,
//                     offset: Offset(0, 3),
//                   ),
//                 ],
//               ),
//               child: Padding(
//                 padding: const EdgeInsets.all(16.0),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     buildInfoRow(Icons.calendar_today, "Date", date_[index]),
//                     buildInfoRow(Icons.access_time, "From", from_time_[index]),
//                     buildInfoRow(Icons.access_time, "To", to_time_[index]),
//                     SizedBox(height: 12),
//                     Center(
//                       child: ElevatedButton(
//                         onPressed: () {
//                           bookNow(scheduleIds[index]);
//                         },
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: Colors.pinkAccent,
//                           padding: EdgeInsets.symmetric(horizontal: 30, vertical: 12),
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(10),
//                           ),
//                         ),
//                         child: Text("Book Now", style: TextStyle(fontSize: 16)),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
//
//   Widget buildInfoRow(IconData icon, String label, String value) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 6.0),
//       child: Row(
//         children: [
//           Icon(icon, color: Colors.pinkAccent),
//           SizedBox(width: 10),
//           Text("$label: ", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.black87)),
//           Expanded(
//             child: Text(
//               value,
//               style: TextStyle(fontSize: 16, color: Colors.black54),
//               overflow: TextOverflow.ellipsis,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }




// import 'dart:convert';
// import 'package:http/http.dart' as http;
// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';
//
// class ViewSchedule extends StatefulWidget {
//   final String expertId;
//   const ViewSchedule({Key? key, required this.expertId}) : super(key: key);
//
//   @override
//   State<ViewSchedule> createState() => _ViewScheduleState();
// }
//
// class _ViewScheduleState extends State<ViewSchedule> {
//   List<String> scheduleIds = [];
//   List<String> date_ = [];
//   List<String> from_time_ = [];
//   List<String> to_time_ = [];
//
//   @override
//   void initState() {
//     super.initState();
//     viewSchedule();
//   }
//
//   Future<void> viewSchedule() async {
//     try {
//       final pref = await SharedPreferences.getInstance();
//       String ip = pref.getString("url") ?? "";
//       String lid = pref.getString("lid") ?? "";
//
//       if (ip.isEmpty || lid.isEmpty) {
//         print("Error: Missing API URL or lid in SharedPreferences.");
//         return;
//       }
//
//       String url = "$ip/motherview_shedule";
//       var response = await http.post(
//         Uri.parse(url),
//         body: {'lid': lid, 'expert_id': widget.expertId},
//       );
//
//       if (response.statusCode == 200) {
//         var jsonData = json.decode(response.body);
//         if (jsonData['status'] == "ok" && jsonData['data'] != null) {
//           var arr = jsonData["data"];
//
//           setState(() {
//             scheduleIds = arr.map<String>((item) => item['id'].toString()).toList();
//             date_ = arr.map<String>((item) => item['date'].toString()).toList();
//             from_time_ = arr.map<String>((item) => item['from_time'].toString()).toList();
//             to_time_ = arr.map<String>((item) => item['to_time'].toString()).toList();
//           });
//         }
//       }
//     } catch (e) {
//       print("Error: $e");
//     }
//   }
//
//   Future<void> bookNow(String? shedule_id) async {
//     if (shedule_id == null || shedule_id.isEmpty) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Error: Schedule ID is missing!")),
//       );
//       return;
//     }
//
//     try {
//       final pref = await SharedPreferences.getInstance();
//       String ip = pref.getString("url") ?? "";
//       String lid = pref.getString("lid") ?? "";
//
//       if (ip.isEmpty || lid.isEmpty) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text("Error: Missing API URL or login ID.")),
//         );
//         return;
//       }
//
//       String url = "$ip/booknow";
//       var response = await http.post(
//         Uri.parse(url),
//         body: {'shedule_id': shedule_id, 'lid': lid},
//       );
//
//       if (response.statusCode == 200) {
//         var jsonData = json.decode(response.body);
//         if (jsonData['task'] == 'ok') {
//           ScaffoldMessenger.of(context).showSnackBar(
//             const SnackBar(content: Text("Booking successful!")),
//           );
//           Future.delayed(const Duration(seconds: 2), () {
//             Navigator.pushReplacementNamed(context, '/home');
//           });
//         } else {
//           String errorMessage = jsonData['message'] ?? "Unknown error occurred";
//           ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(content: Text("Booking failed: $errorMessage")),
//           );
//         }
//       }
//     } catch (e) {
//       print("Error: $e");
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("View Schedule", style: TextStyle(color: Colors.white)),
//         backgroundColor: Colors.pinkAccent,
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back, color: Colors.white),
//           onPressed: () {
//             Navigator.pop(context);
//           },
//         ),
//       ),
//       body: date_.isEmpty
//           ? const Center(child: CircularProgressIndicator())
//           : ListView.builder(
//         physics: const BouncingScrollPhysics(),
//         itemCount: date_.length,
//         itemBuilder: (BuildContext context, int index) {
//           return Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//             child: Container(
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(15),
//                 border: Border.all(color: Colors.pinkAccent.shade100, width: 2),
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.pinkAccent.shade100.withOpacity(0.5),
//                     spreadRadius: 2,
//                     blurRadius: 5,
//                     offset: const Offset(0, 3),
//                   ),
//                 ],
//               ),
//               child: Padding(
//                 padding: const EdgeInsets.all(16.0),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     buildInfoRow(Icons.calendar_today, "Date", date_[index]),
//                     buildInfoRow(Icons.access_time, "From", from_time_[index]),
//                     buildInfoRow(Icons.access_time, "To", to_time_[index]),
//                     const SizedBox(height: 12),
//                     Center(
//                       child: ElevatedButton(
//                         onPressed: () {
//                           bookNow(scheduleIds[index]);
//                         },
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: Colors.pinkAccent,
//                           padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(10),
//                           ),
//                         ),
//                         child: const Text("Book Now", style: TextStyle(fontSize: 16)),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
//
//   Widget buildInfoRow(IconData icon, String label, String value) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 6.0),
//       child: Row(
//         children: [
//           Icon(icon, color: Colors.pinkAccent),
//           const SizedBox(width: 10),
//           Text(
//             "$label: ",
//             style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.black87),
//           ),
//           Expanded(
//             child: Text(
//               value,
//               style: const TextStyle(fontSize: 16, color: Colors.black54),
//               overflow: TextOverflow.ellipsis,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//



import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ViewSchedule extends StatefulWidget {
  final String expertId;
  const ViewSchedule({Key? key, required this.expertId}) : super(key: key);

  @override
  State<ViewSchedule> createState() => _ViewScheduleState();
}

class _ViewScheduleState extends State<ViewSchedule> {
  List<String> scheduleIds = [];
  List<String> date_ = [];
  List<String> from_time_ = [];
  List<String> to_time_ = [];

  @override
  void initState() {
    super.initState();
    viewSchedule();
  }

  Future<void> viewSchedule() async {
    try {
      final pref = await SharedPreferences.getInstance();
      String ip = pref.getString("url") ?? "";
      String lid = pref.getString("lid") ?? "";

      if (ip.isEmpty || lid.isEmpty) {
        print("Error: Missing API URL or lid in SharedPreferences.");
        return;
      }

      String url = "$ip/motherview_shedule";
      var response = await http.post(
        Uri.parse(url),
        body: {'lid': lid, 'expert_id': widget.expertId},
      );

      if (response.statusCode == 200) {
        var jsonData = json.decode(response.body);
        if (jsonData['status'] == "ok" && jsonData['data'] != null) {
          var arr = jsonData["data"];

          setState(() {
            scheduleIds = arr.map<String>((item) => item['id'].toString()).toList();
            date_ = arr.map<String>((item) => item['date'].toString()).toList();
            from_time_ = arr.map<String>((item) => item['from_time'].toString()).toList();
            to_time_ = arr.map<String>((item) => item['to_time'].toString()).toList();
          });
        }
      }
    } catch (e) {
      print("Error: $e");
    }
  }

  Future<void> bookNow(String? shedule_id) async {
    if (shedule_id == null || shedule_id.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Error: Schedule ID is missing!")),
      );
      return;
    }

    try {
      final pref = await SharedPreferences.getInstance();
      String ip = pref.getString("url") ?? "";
      String lid = pref.getString("lid") ?? "";

      if (ip.isEmpty || lid.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Error: Missing API URL or login ID.")),
        );
        return;
      }

      String url = "$ip/booknow";
      var response = await http.post(
        Uri.parse(url),
        body: {'shedule_id': shedule_id, 'lid': lid},
      );

      if (response.statusCode == 200) {
        var jsonData = json.decode(response.body);
        if (jsonData['task'] == 'ok') {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Booking successful!")),
          );
          Future.delayed(const Duration(seconds: 2), () {
            Navigator.pushReplacementNamed(context, '/home');
          });
        } else {
          String errorMessage = jsonData['message'] ?? "Unknown error occurred";
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("Booking failed: $errorMessage")),
          );
        }
      }
    } catch (e) {
      print("Error: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("View Schedule", style: TextStyle(color: Colors.white)),
        backgroundColor: Color(0xFFFFC0CB),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: date_.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
        physics: const BouncingScrollPhysics(),
        itemCount: date_.length,
        itemBuilder: (BuildContext context, int index) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: Color(0xFFFFD1DC), width: 2),
                boxShadow: [
                  BoxShadow(
                    color: Color(0xFFFFD1DC).withOpacity(0.5),
                    spreadRadius: 2,
                    blurRadius: 5,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    buildInfoRow(Icons.calendar_today, "Date", date_[index]),
                    buildInfoRow(Icons.access_time, "From", from_time_[index]),
                    buildInfoRow(Icons.access_time, "To", to_time_[index]),
                    const SizedBox(height: 12),
                    Center(
                      child: ElevatedButton(
                        onPressed: () {
                          bookNow(scheduleIds[index]);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFFFFC0CB),
                          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: const Text("Book Now", style: TextStyle(fontSize: 16)),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget buildInfoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        children: [
          Icon(icon, color: Color(0xFFFFC0CB)),
          const SizedBox(width: 10),
          Text(
            "$label: ",
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.black87),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontSize: 16, color: Colors.black54),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
