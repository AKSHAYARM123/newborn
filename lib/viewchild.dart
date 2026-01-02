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
// class ViewChild extends StatefulWidget {
//   const ViewChild({Key? key}) : super(key: key);
//
//   @override
//   State<ViewChild> createState() => _ViewChildState();
// }
//
// class _ViewChildState extends State<ViewChild> {
//
//   List<String> name_ = [];
//   List<String> weight_ = [];
//   List<String> age_ = [];
//
//
//   @override
//   void initState() {
//     super.initState();
//     ViewChild();
//   }
//
//   Future<void> ViewChild() async {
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
//           List<String> name = [];
//           List<String> weight = [];
//           List<String> age = [];
//
//
//           for (var item in arr) {
//             // Store schedule ID
//             name.add(item['name'].toString());
//             weight.add(item['weight'].toString());
//
//             age.add(item['age'].toString());
//           }
//
//           setState(() {
//
//             name_ = name;
//             weight_ = weight;
//
//             age_ = age;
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
//       body: name_.isEmpty
//           ? Center(child: CircularProgressIndicator())
//           : ListView.builder(
//         physics: BouncingScrollPhysics(),
//         itemCount: name_.length,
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
//                     buildInfoRow("name", name_[index]),
//                     buildInfoRow("weight", weight_[index]),
//                     buildInfoRow("age", age_[index]),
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




import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class ViewChild extends StatefulWidget {
  final String bid; // Receive bid (mother's ID)

  ViewChild({required this.bid});

  @override
  _ViewChildState createState() => _ViewChildState();
}

class _ViewChildState extends State<ViewChild> {
  List<dynamic> children = [];

  @override
  void initState() {
    super.initState();
    fetchChildDetails();
  }

  Future<void> fetchChildDetails() async {
    try {
      final pref = await SharedPreferences.getInstance();
      String ip = pref.getString("url").toString();
      String lid = pref.getString("lid").toString();
      String url = ip + "view_childd";

      var response = await http.post(Uri.parse(url), body: {'lid': lid, 'bid': widget.bid});
      var jsondata = json.decode(response.body);

      if (jsondata['status'] == 'ok') {
        setState(() {
          children = jsondata['children'];
        });
      }
    } catch (e) {
      print("Error: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   title: Text('Child Details',
      //   style: TextStyle(color: Colors.white)
      //   ),
      //   backgroundColor: Color(0xFFFFC0CB),
      // ),
      appBar: AppBar(
        title: const Text("Child Details", style: TextStyle(color: Colors.white)),
        backgroundColor: Color(0xFFFFC0CB),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(10),
        itemCount: children.length,
        itemBuilder: (context, index) {
          return Card(
            elevation: 3,
            margin: EdgeInsets.symmetric(vertical: 10),
            child: ListTile(
              title: Text('Name: ${children[index]['name']}'),
              subtitle: Text('Age: ${children[index]['age']}, Weight: ${children[index]['weight']} kg'),
            ),
          );
        },
      ),
    );
  }
}
