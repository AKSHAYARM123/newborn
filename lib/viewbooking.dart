
//
//
// import 'dart:convert';
// import 'package:http/http.dart' as http;
// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';
//
// import 'home.dart';
//
// class ViewBooking extends StatefulWidget {
//   const ViewBooking({Key? key}) : super(key: key);
//
//   @override
//   State<ViewBooking> createState() => _ViewBookingState();
// }
//
// class _ViewBookingState extends State<ViewBooking> {
//
//   List<String> date_ = [];
//   List<String> status_ = [];
//
//
//   @override
//   void initState() {
//     super.initState();
//     ViewBooking();
//   }
//
//   Future<void> ViewBooking() async {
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
//       String url = "$ip/user_view_booking";
//       print("Fetching schedule from: $url");
//
//       var response = await http.post(
//         Uri.parse(url),
//         body: {'lid': lid},
//       );
//
//       if (response.statusCode == 200) {
//         var jsonData = json.decode(response.body);
//         print("API Response: $jsonData");
//
//         if (jsonData['status'] == "ok" && jsonData['data'] != null) {
//           var arr = jsonData["data"];
//
//
//           List<String> date = [];
//           List<String> status = [];
//
//           for (var item in arr) {
//       // Store schedule ID
//             date.add(item['date'].toString());
//
//             status.add(item['to_time'].toString());
//           }
//
//           setState(() {
//
//             date_ = date;
//
//             status_ = status;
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
//         title: Text("View Booking", style: TextStyle(color: Colors.black)),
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
//                     buildInfoRow("From Time", status_[index]),
//
//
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



import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'home.dart';

class ViewBooking extends StatefulWidget {
  const ViewBooking({Key? key}) : super(key: key);

  @override
  State<ViewBooking> createState() => _ViewBookingState();
}

class _ViewBookingState extends State<ViewBooking> {
  List<String> date_ = [];
  List<String> status_ = [];

  @override
  void initState() {
    super.initState();
    ViewBooking();
  }

  Future<void> ViewBooking() async {
    try {
      final pref = await SharedPreferences.getInstance();
      String ip = pref.getString("url") ?? "";
      String lid = pref.getString("lid") ?? "";

      if (ip.isEmpty || lid.isEmpty) {
        print("Error: Missing API URL or lid in SharedPreferences.");
        return;
      }

      String url = "$ip/user_view_booking";
      print("Fetching schedule from: $url");

      var response = await http.post(
        Uri.parse(url),
        body: {'lid': lid},
      );

      if (response.statusCode == 200) {
        var jsonData = json.decode(response.body);
        print("API Response: $jsonData");

        if (jsonData['status'] == "ok" && jsonData['data'] != null) {
          var arr = jsonData["data"];

          setState(() {
            date_ = arr.map<String>((item) => item['date'].toString()).toList();
            status_ = arr.map<String>((item) => item['to_time'].toString()).toList();
          });

          print("Schedule Loaded Successfully");
        } else {
          print("Error: Invalid response data.");
        }
      } else {
        print("Error: API request failed with status code \${response.statusCode}");
      }
    } catch (e) {
      print("Error: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("View Booking", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.pink[100],
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: date_.isEmpty
          ? Center(child: CircularProgressIndicator())
          : ListView.builder(
        physics: BouncingScrollPhysics(),
        itemCount: date_.length,
        itemBuilder: (BuildContext context, int index) {
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: Card(
              color: Colors.pink[50],
              elevation: 5,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10.0),
              ),
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    buildInfoRow("Date", date_[index]),
                    buildInfoRow("From Time", status_[index]),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        children: [
          SizedBox(width: 10),
          Text("$label: ", style: TextStyle(fontWeight: FontWeight.bold)),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}

