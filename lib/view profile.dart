// import 'dart:convert';
//
// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
// import 'package:fluttertoast/fluttertoast.dart';
//
// class Profile extends StatefulWidget {
//   const Profile({super.key});
//
//   @override
//   State<Profile> createState() => _ProfileState();
// }
//
// class _ProfileState extends State<Profile> {
//   // bool _isAvailable = true; // Track availability status
//   String Name = ""; // Sample data, replace with actual data fetching
//   String place = ""; // Sample data
//   String pin = ""; // Sample contact number
//   String post = ""; // Sample contact number
//   String contact = ""; // Sample officer name
//   String email="";
//   String photo="";
//
//   @override
//   void initState() {
//     super.initState();
//     viewProfile();
//     // updateAvailability();
//   }
//
//   Future<void> viewProfile() async {
//     print("view_profile===");
//     try {
//       final pref = await SharedPreferences.getInstance();
//       String ip = pref.getString("url").toString();
//       String lid = pref.getString("lid").toString();
//
//       String url = ip + "view_motherprofile";
//       print(url);
//       print("=========================");
//
//       var data = await http.post(Uri.parse(url), body: {'lid': lid});
//       var jsondata = json.decode(data.body);
//       print(jsondata); // Print the API response for debugging
//
//       // Access profile fields directly from jsondata
//       if (jsondata != null) {
//         setState(() {
//           Name = jsondata['name'].toString();
//           place = jsondata['place'].toString();
//           pin = jsondata['pin'].toString();
//           post = jsondata['post'].toString();
//           email = jsondata['email'].toString();
//           contact = jsondata['contact'].toString();
//
//           // _isAvailable= stringToBool(jsondata['availability']);
//           // photo = ip + jsondata['photo'].toString(); // Update image URL
//           photo = ip.replaceAll(RegExp(r'/$'), '') + '/' + jsondata['photo'].replaceAll(RegExp(r'^/'), '');
//         });
//         // setState((){});
//       } else {
//         print("No profile data found in the response");
//       }
//     } catch (e) {
//       print("Error: $e");
//     }
//   }
//
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Mother Profile'),
//         backgroundColor: Colors.greenAccent,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Team Details Section
//             Row(
//               children: [
//                 CircleAvatar(
//                   radius: 50,
//                   backgroundImage: photo.isNotEmpty
//                       ? NetworkImage(photo)
//                       : AssetImage('assets/rescue_team.jpg') as ImageProvider,
//                   onBackgroundImageError: (exception, stackTrace) {
//                     print('Image loading error: $exception');
//                   },
//                 ),
//
//                 SizedBox(width: 16),
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       Name,
//                       style: TextStyle(
//                           fontSize: 22, fontWeight: FontWeight.bold),
//                     ),
//                     // Text(
//                     //   'Officer: $officerName',
//                     //   style:
//                     //   TextStyle(fontSize: 16, color: Colors.grey[600]),
//                     // ),
//                   ],
//                 ),
//               ],
//             ),
//
//             SizedBox(height: 16),
//             // Rescue Team Information
//             buildInfoRow('Place', place.toString()),
//             buildInfoRow('Pin', pin.toString()),
//             buildInfoRow('Post', post.toString()),
//             buildInfoRow('Phone', contact.toString()),
//             buildInfoRow('Email', email.toString()),
//
//             SizedBox(height: 24),
//             // Update Button
//             Center(
//               // child: ElevatedButton(
//               //   onPressed: updateAvailability,
//               //   child: Text('Update'),
//               //   style: ElevatedButton.styleFrom(
//               //     primary: Colors.greenAccent,
//               //     padding:
//               //     EdgeInsets.symmetric(horizontal: 50, vertical: 15),
//               //     textStyle: TextStyle(
//               //         fontSize: 16, fontWeight: FontWeight.bold),
//               //   ),
//               // ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   // Helper method to build information rows
//   Widget buildInfoRow(String label, String value) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 8.0),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Text(
//             label,
//             style: TextStyle(fontSize: 16, color: Colors.black54),
//           ),
//           Text(
//             value,
//             style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
//



//
// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
//
// class Profile extends StatefulWidget {
//   const Profile({super.key});
//
//   @override
//   State<Profile> createState() => _ProfileState();
// }
//
// class _ProfileState extends State<Profile> {
//   String Name = "";
//   String place = "";
//   String pin = "";
//   String post = "";
//   String contact = "";
//   String email = "";
//   String photo = "";
//
//   @override
//   void initState() {
//     super.initState();
//     viewProfile();
//   }
//
//   Future<void> viewProfile() async {
//     try {
//       final pref = await SharedPreferences.getInstance();
//       String ip = pref.getString("url").toString();
//       String lid = pref.getString("lid").toString();
//       String url = ip + "view_motherprofile";
//
//       var data = await http.post(Uri.parse(url), body: {'lid': lid});
//       var jsondata = json.decode(data.body);
//
//       if (jsondata != null) {
//         setState(() {
//           Name = jsondata['name'].toString();
//           place = jsondata['place'].toString();
//           pin = jsondata['pin'].toString();
//           post = jsondata['post'].toString();
//           email = jsondata['email'].toString();
//           contact = jsondata['contact'].toString();
//           photo = ip.replaceAll(RegExp(r'/$'), '') + '/' + jsondata['photo'].replaceAll(RegExp(r'^/'), '');
//         });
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
//         title: Text('Mother Profile', style: TextStyle(fontWeight: FontWeight.bold)),
//         backgroundColor: Colors.greenAccent,
//         centerTitle: true,
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(20.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.center,
//           children: [
//             CircleAvatar(
//               radius: 60,
//               backgroundImage: photo.isNotEmpty
//                   ? NetworkImage(photo)
//                   : AssetImage('assets/rescue_team.jpg') as ImageProvider,
//               onBackgroundImageError: (exception, stackTrace) {
//                 print('Image loading error: $exception');
//               },
//             ),
//             SizedBox(height: 16),
//             Text(
//               Name,
//               style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black87),
//               textAlign: TextAlign.center,
//             ),
//             SizedBox(height: 10),
//             Divider(color: Colors.grey[300], thickness: 1),
//             SizedBox(height: 10),
//             buildInfoCard('Place', place),
//             buildInfoCard('Pin', pin),
//             buildInfoCard('Post', post),
//             buildInfoCard('Phone', contact),
//             buildInfoCard('Email', email),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget buildInfoCard(String label, String value) {
//     return Card(
//       elevation: 2,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
//       child: ListTile(
//         title: Text(label, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.black54)),
//         subtitle: Text(value, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87)),
//         tileColor: Colors.white,
//       ),
//     );
//   }
// }




//
// import 'package:flutter/material.dart';
// import 'package:newborncare/viewchild.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';
//
// class Profile extends StatefulWidget {
//   const Profile({super.key});
//
//   @override
//   State<Profile> createState() => _ProfileState();
// }
//
// class _ProfileState extends State<Profile> {
//   String Name = "";
//   String place = "";
//   String pin = "";
//   String post = "";
//   String contact = "";
//   String email = "";
//   String photo = "";
//
//   @override
//   void initState() {
//     super.initState();
//     viewProfile();
//   }
//
//   Future<void> viewProfile() async {
//     try {
//       final pref = await SharedPreferences.getInstance();
//       String ip = pref.getString("url").toString();
//       String lid = pref.getString("lid").toString();
//       String url = ip + "view_motherprofile";
//
//       var data = await http.post(Uri.parse(url), body: {'lid': lid});
//       var jsondata = json.decode(data.body);
//
//       if (jsondata != null) {
//         setState(() {
//           Name = jsondata['name'].toString();
//           place = jsondata['place'].toString();
//           pin = jsondata['pin'].toString();
//           post = jsondata['post'].toString();
//           email = jsondata['email'].toString();
//           contact = jsondata['contact'].toString();
//           photo = ip.replaceAll(RegExp(r'/$'), '') + '/' + jsondata['photo'].replaceAll(RegExp(r'^/'), '');
//         });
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
//         title: Text('Mother Profile', style: TextStyle(fontWeight: FontWeight.bold)),
//         backgroundColor: Colors.greenAccent,
//         centerTitle: true,
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(20.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.center,
//           children: [
//             CircleAvatar(
//               radius: 60,
//               backgroundImage: photo.isNotEmpty
//                   ? NetworkImage(photo)
//                   : AssetImage('assets/rescue_team.jpg') as ImageProvider,
//             ),
//             SizedBox(height: 16),
//             Text(
//               Name,
//               style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black87),
//               textAlign: TextAlign.center,
//             ),
//             SizedBox(height: 10),
//             Divider(color: Colors.grey[300], thickness: 1),
//             SizedBox(height: 10),
//             buildInfoCard('Place', place),
//             buildInfoCard('Pin', pin),
//             buildInfoCard('Post', post),
//             buildInfoCard('Phone', contact),
//             buildInfoCard('Email', email),
//
//             SizedBox(height: 20),
//
//             // Button to view child details
//             ElevatedButton(
//               onPressed: () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(builder: (context) => ViewChild()),
//                 );
//               },
//               child: Text('View Child Details'),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget buildInfoCard(String label, String value) {
//     return Card(
//       elevation: 2,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
//       child: ListTile(
//         title: Text(label, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.black54)),
//         subtitle: Text(value, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87)),
//       ),
//     );
//   }
// }


//

//
//
// import 'package:flutter/material.dart';
// import 'package:newborncare/viewchild.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';
//
// class Profile extends StatefulWidget {
//   const Profile({super.key});
//
//   @override
//   State<Profile> createState() => _ProfileState();
// }
//
// class _ProfileState extends State<Profile> {
//   String Name = "";
//   String place = "";
//   String pin = "";
//   String post = "";
//   String contact = "";
//   String email = "";
//   String photo = "";
//   String bid = ""; // Mother's ID to pass as bid
//
//   @override
//   void initState() {
//     super.initState();
//     viewProfile();
//   }
//
//   Future<void> viewProfile() async {
//     try {
//       final pref = await SharedPreferences.getInstance();
//       String ip = pref.getString("url").toString();
//       String lid = pref.getString("lid").toString();
//       String url = ip + "view_motherprofile";
//
//       var response = await http.post(Uri.parse(url), body: {'lid': lid});
//       var jsondata = json.decode(response.body);
//
//       if (jsondata['status'] == 'ok') {
//         setState(() {
//           Name = jsondata['name'].toString();
//           place = jsondata['place'].toString();
//           pin = jsondata['pin'].toString();
//           post = jsondata['post'].toString();
//           email = jsondata['email'].toString();
//           contact = jsondata['contact'].toString();
//           photo = ip.replaceAll(RegExp(r'/$'), '') + '/' + jsondata['photo'].replaceAll(RegExp(r'^/'), '');
//           bid = jsondata['bid'].toString(); // Store mother's ID as bid
//         });
//       }
//     } catch (e) {
//       print("Error: $e");
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.pink[50], // Soft pastel pink background
//       appBar: AppBar(
//         title: Text(
//           'Mother Profile',
//           style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
//         ),
//         backgroundColor: Colors.pinkAccent,
//         centerTitle: true,
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(20.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.center,
//           children: [
//             CircleAvatar(
//               radius: 60,
//               backgroundImage: photo.isNotEmpty
//                   ? NetworkImage(photo)
//                   : AssetImage('assets/rescue_team.jpg') as ImageProvider,
//             ),
//             SizedBox(height: 16),
//             Text(
//               Name,
//               style: TextStyle(
//                 fontSize: 24,
//                 fontWeight: FontWeight.bold,
//                 color: Colors.pinkAccent,
//               ),
//             ),
//             SizedBox(height: 10),
//             Divider(color: Colors.white, thickness: 1),
//             SizedBox(height: 10),
//             buildInfoCard('Place', place),
//             buildInfoCard('Pin', pin),
//             buildInfoCard('Post', post),
//             buildInfoCard('Phone', contact),
//             buildInfoCard('Email', email),
//             SizedBox(height: 20),
//             ElevatedButton(
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: Colors.pinkAccent,
//                 padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//               ),
//               onPressed: () {
//                 if (bid.isNotEmpty) {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(builder: (context) => ViewChild(bid: bid)),
//                   );
//                 }
//               },
//               child: Text('View Child Details', style: TextStyle(color: Colors.white)),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget buildInfoCard(String label, String value) {
//     return Card(
//       color: Colors.white,
//       elevation: 2,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
//       child: ListTile(
//         title: Text(
//           label,
//           style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.pinkAccent),
//         ),
//         subtitle: Text(
//           value,
//           style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87),
//         ),
//       ),
//     );
//   }
// }






import 'package:flutter/material.dart';
import 'package:newborncare/viewchild.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  String Name = "";
  String place = "";
  String pin = "";
  String post = "";
  String contact = "";
  String email = "";
  String photo = "";
  String bid = ""; // Mother's ID to pass as bid

  @override
  void initState() {
    super.initState();
    viewProfile();
  }

  Future<void> viewProfile() async {
    try {
      final pref = await SharedPreferences.getInstance();
      String ip = pref.getString("url").toString();
      String lid = pref.getString("lid").toString();
      String url = ip + "view_motherprofile";

      var response = await http.post(Uri.parse(url), body: {'lid': lid});
      var jsondata = json.decode(response.body);

      if (jsondata['status'] == 'ok') {
        setState(() {
          Name = jsondata['name'].toString();
          place = jsondata['place'].toString();
          pin = jsondata['pin'].toString();
          post = jsondata['post'].toString();
          email = jsondata['email'].toString();
          contact = jsondata['contact'].toString();
          photo = ip.replaceAll(RegExp(r'/$'), '') + '/' + jsondata['photo'].replaceAll(RegExp(r'^/'), '');
          bid = jsondata['bid'].toString(); // Store mother's ID as bid
        });
      }
    } catch (e) {
      print("Error: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // Background set to white
      appBar: AppBar(
        title: const Text(
          'Mother Profile',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
        elevation: 0, // Optional: Removes shadow for a cleaner look
        iconTheme: const IconThemeData(color: Colors.white), // Ensures menu icon is white
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFFFFD1DC), Color(0xFFFFC0CB)], // Soft pink shades
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 60,
              backgroundImage: photo.isNotEmpty
                  ? NetworkImage(photo)
                  : AssetImage('assets/rescue_team.jpg') as ImageProvider,
            ),
            SizedBox(height: 16),
            Text(
              Name,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.pinkAccent,
              ),
            ),
            SizedBox(height: 10),
            Divider(color: Colors.pinkAccent, thickness: 1),
            SizedBox(height: 10),
            buildInfoCard('Place', place),
            buildInfoCard('Pin', pin),
            buildInfoCard('Post', post),
            buildInfoCard('Phone', contact),
            buildInfoCard('Email', email),
            SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.pinkAccent, // Pastel pink button
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onPressed: () {
                if (bid.isNotEmpty) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => ViewChild(bid: bid)),
                  );
                }
              },
              child: Text('View Child Details', style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildInfoCard(String label, String value) {
    return Card(
      color: Colors.white,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: ListTile(
        title: Text(
          label,
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.pinkAccent),
        ),
        subtitle: Text(
          value,
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87),
        ),
      ),
    );
  }
}


