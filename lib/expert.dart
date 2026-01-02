//
// import 'dart:convert';
// import 'package:http/http.dart' as http;
// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';
//
// class ViewExpert extends StatefulWidget {
//   const ViewExpert({Key? key, required this.title}) : super(key: key);
//
//   final String title;
//
//   @override
//   State<ViewExpert> createState() => _ViewExpert();
// }
//
// class _ViewExpert extends State<ViewExpert> {
//   List<String> name_ = [];
//   List<String> place_ = [];
//   List<String> pin_ = [];
//   List<String> post_ = [];
//   List<String> contact_ = [];
//   List<String> email_ = [];
//   List<String> image_ = [];
//   List<String> gender_ = [];
//
//   @override
//   void initState() {
//     super.initState();
//     view_expert();
//   }
//
//   Future<void> view_expert() async {
//     try {
//       final pref = await SharedPreferences.getInstance();
//       String lid = pref.getString("lid") ?? "";
//       String ip = pref.getString("url") ?? "";
//
//       if (lid.isEmpty || ip.isEmpty) {
//         print("Error: Missing SharedPreferences values.");
//         return;
//       }
//
//       String url = "$ip/view_expert";
//       print("Fetching data from: $url");
//
//       var response = await http.post(Uri.parse(url), body: {'lid': lid});
//       var jsonData = json.decode(response.body);
//       print("API Response: $jsonData");
//
//       if (jsonData['status'] == "ok" && jsonData['data'] != null) {
//         var arr = jsonData["data"];
//
//         List<String> name = [];
//         List<String> place = [];
//         List<String> pin = [];
//         List<String> post = [];
//         List<String> contact = [];
//         List<String> email = [];
//         List<String> image = [];
//         List<String> gender = [];
//
//         for (var item in arr) {
//           name.add(item['name'].toString());
//           place.add(item['place'].toString());
//           pin.add(item['pin'].toString());
//           post.add(item['post'].toString());
//           contact.add(item['contact'].toString());
//           email.add(item['email'].toString());
//           image.add(item['image']);  // Directly use the full URL from API
//           gender.add(item['gender'].toString());
//         }
//
//         setState(() {
//           name_ = name;
//           place_ = place;
//           pin_ = pin;
//           post_ = post;
//           contact_ = contact;
//           email_ = email;
//           image_ = image;
//           gender_ = gender;
//         });
//
//         print("Data Loaded Successfully");
//       } else {
//         print("Error: Invalid response data.");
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
//         title: Text("View Expert", style: TextStyle(color: Colors.black)),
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
//                     image_[index].isNotEmpty
//                         ? Center(
//                       child: Image.network(
//                         image_[index],
//                         width: 100,
//                         height: 100,
//                         fit: BoxFit.cover,
//                         errorBuilder: (context, error, stackTrace) {
//                           return Icon(Icons.image_not_supported, size: 100);
//                         },
//                       ),
//                     )
//                         : SizedBox.shrink(),
//                     SizedBox(height: 10),
//                     buildInfoRow("Name", name_[index]),
//                     buildInfoRow("Place", place_[index]),
//                     buildInfoRow("Pin", pin_[index]),
//                     buildInfoRow("Post", post_[index]),
//                     buildInfoRow("Email", email_[index]),
//                     buildInfoRow("Contact", contact_[index]),
//                     buildInfoRow("Gender", gender_[index]),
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
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:newborncare/shedule.dart';
// import 'package:shared_preferences/shared_preferences.dart';
//
// class ViewExpert extends StatefulWidget {
//   const ViewExpert({Key? key, required this.title}) : super(key: key);
//
//   final String title;
//
//   @override
//   State<ViewExpert> createState() => _ViewExpert();
// }
//
// class _ViewExpert extends State<ViewExpert> {
//   List<String> name_ = [];
//   List<String> place_ = [];
//   List<String> pin_ = [];
//   List<String> post_ = [];
//   List<String> contact_ = [];
//   List<String> email_ = [];
//   List<String> image_ = [];
//   List<String> gender_ = [];
//   List<String> expertIds = [];
//
//   @override
//   void initState() {
//     super.initState();
//     view_expert();
//   }
//
//   Future<void> view_expert() async {
//     try {
//       final pref = await SharedPreferences.getInstance();
//       String lid = pref.getString("lid") ?? "";
//       String ip = pref.getString("url") ?? "";
//
//       if (lid.isEmpty || ip.isEmpty) {
//         print("Error: Missing SharedPreferences values.");
//         return;
//       }
//
//       String url = "$ip/view_expert";
//       print("Fetching data from: $url");
//
//       var response = await http.post(Uri.parse(url), body: {'lid': lid});
//       var jsonData = json.decode(response.body);
//       print("API Response: $jsonData");
//
//       if (jsonData['status'] == "ok" && jsonData['data'] != null) {
//         var arr = jsonData["data"];
//
//         List<String> name = [];
//         List<String> place = [];
//         List<String> pin = [];
//         List<String> post = [];
//         List<String> contact = [];
//         List<String> email = [];
//         List<String> image = [];
//         List<String> gender = [];
//         List<String> ids = [];
//
//         for (var item in arr) {
//           ids.add(item['id'].toString());
//           name.add(item['name'].toString());
//           place.add(item['place'].toString());
//           pin.add(item['pin'].toString());
//           post.add(item['post'].toString());
//           contact.add(item['contact'].toString());
//           email.add(item['email'].toString());
//           image.add(item['image']);
//           gender.add(item['gender'].toString());
//         }
//
//         setState(() {
//           expertIds = ids;
//           name_ = name;
//           place_ = place;
//           pin_ = pin;
//           post_ = post;
//           contact_ = contact;
//           email_ = email;
//           image_ = image;
//           gender_ = gender;
//         });
//
//         print("Data Loaded Successfully");
//       } else {
//         print("Error: Invalid response data.");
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
//         title: Text("View Expert", style: TextStyle(color: Colors.black)),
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
//                     image_[index].isNotEmpty
//                         ? Center(
//                       child: Image.network(
//                         image_[index],
//                         width: 100,
//                         height: 100,
//                         fit: BoxFit.cover,
//                         errorBuilder: (context, error, stackTrace) {
//                           return Icon(Icons.image_not_supported, size: 100);
//                         },
//                       ),
//                     )
//                         : SizedBox.shrink(),
//                     SizedBox(height: 10),
//                     buildInfoRow("Name", name_[index]),
//                     buildInfoRow("Place", place_[index]),
//                     buildInfoRow("Pin", pin_[index]),
//                     buildInfoRow("Post", post_[index]),
//                     buildInfoRow("Email", email_[index]),
//                     buildInfoRow("Contact", contact_[index]),
//                     buildInfoRow("Gender", gender_[index]),
//                     SizedBox(height: 10),
//                     Center(
//                       child: ElevatedButton(
//                         onPressed: () {
//                           Navigator.push(
//                             context,
//                             MaterialPageRoute(
//                               builder: (context) => ViewSchedule(
//                                 expertId: expertIds[index], // Passing expertId correctly
//                               ),
//                             ),
//                           );
//
//                         },
//                         child: Text("View Schedule"),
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
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:newborncare/shedule.dart';
// import 'package:shared_preferences/shared_preferences.dart';
//
// class ViewExpert extends StatefulWidget {
//   const ViewExpert({Key? key, required this.title}) : super(key: key);
//
//   final String title;
//
//   @override
//   State<ViewExpert> createState() => _ViewExpert();
// }
//
// class _ViewExpert extends State<ViewExpert> {
//   List<String> name_ = [];
//   List<String> place_ = [];
//   List<String> pin_ = [];
//   List<String> post_ = [];
//   List<String> contact_ = [];
//   List<String> email_ = [];
//   List<String> image_ = [];
//   List<String> gender_ = [];
//   List<String> expertIds = [];
//
//   @override
//   void initState() {
//     super.initState();
//     view_expert();
//   }
//
//   Future<void> view_expert() async {
//     try {
//       final pref = await SharedPreferences.getInstance();
//       String lid = pref.getString("lid") ?? "";
//       String ip = pref.getString("url") ?? "";
//
//       if (lid.isEmpty || ip.isEmpty) {
//         print("Error: Missing SharedPreferences values.");
//         return;
//       }
//
//       String url = "$ip/view_expert";
//       print("Fetching data from: $url");
//
//       var response = await http.post(Uri.parse(url), body: {'lid': lid});
//       var jsonData = json.decode(response.body);
//       print("API Response: $jsonData");
//
//       if (jsonData['status'] == "ok" && jsonData['data'] != null) {
//         var arr = jsonData["data"];
//
//         List<String> name = [];
//         List<String> place = [];
//         List<String> pin = [];
//         List<String> post = [];
//         List<String> contact = [];
//         List<String> email = [];
//         List<String> image = [];
//         List<String> gender = [];
//         List<String> ids = [];
//
//         for (var item in arr) {
//           ids.add(item['id'].toString());
//           name.add(item['name'].toString());
//           place.add(item['place'].toString());
//           pin.add(item['pin'].toString());
//           post.add(item['post'].toString());
//           contact.add(item['contact'].toString());
//           email.add(item['email'].toString());
//           image.add(item['image']);
//           gender.add(item['gender'].toString());
//         }
//
//         setState(() {
//           expertIds = ids;
//           name_ = name;
//           place_ = place;
//           pin_ = pin;
//           post_ = post;
//           contact_ = contact;
//           email_ = email;
//           image_ = image;
//           gender_ = gender;
//         });
//
//         print("Data Loaded Successfully");
//       } else {
//         print("Error: Invalid response data.");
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
//         title: Text("View Expert", style: TextStyle(color: Colors.white)),
//         backgroundColor: Colors.teal,
//         leading: IconButton(
//           icon: Icon(Icons.arrow_back, color: Colors.white),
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
//             padding: const EdgeInsets.all(12.0),
//             child: Card(
//               elevation: 8,
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(15.0),
//               ),
//               child: Padding(
//                 padding: const EdgeInsets.all(16.0),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Center(
//                       child: ClipRRect(
//                         borderRadius: BorderRadius.circular(10.0),
//                         child: image_[index].isNotEmpty
//                             ? Image.network(
//                           image_[index],
//                           width: 120,
//                           height: 120,
//                           fit: BoxFit.cover,
//                           errorBuilder: (context, error, stackTrace) {
//                             return Icon(Icons.image_not_supported, size: 120, color: Colors.grey);
//                           },
//                         )
//                             : Icon(Icons.account_circle, size: 120, color: Colors.grey),
//                       ),
//                     ),
//                     SizedBox(height: 15),
//                     buildInfoRow("Name", name_[index]),
//                     buildInfoRow("Place", place_[index]),
//                     buildInfoRow("Pin", pin_[index]),
//                     buildInfoRow("Post", post_[index]),
//                     buildInfoRow("Email", email_[index]),
//                     buildInfoRow("Contact", contact_[index]),
//                     buildInfoRow("Gender", gender_[index]),
//                     SizedBox(height: 10),
//                     Center(
//                       child: ElevatedButton(
//                         onPressed: () {
//                           Navigator.push(
//                             context,
//                             MaterialPageRoute(
//                               builder: (context) => ViewSchedule(
//                                 expertId: expertIds[index],
//                               ),
//                             ),
//                           );
//                         },
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: Colors.teal,
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(8),
//                           ),
//                           padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
//                         ),
//                         child: Text("View Schedule", style: TextStyle(fontSize: 16, color: Colors.white)),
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
//       padding: const EdgeInsets.symmetric(vertical: 6.0),
//       child: Row(
//         children: [
//           Text("$label: ", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.teal)),
//           SizedBox(width: 5),
//           Expanded(
//             child: Text(
//               value,
//               style: TextStyle(fontSize: 16, color: Colors.black87),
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
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:newborncare/shedule.dart';
// import 'package:shared_preferences/shared_preferences.dart';
//
// class ViewExpert extends StatefulWidget {
//   const ViewExpert({Key? key, required this.title}) : super(key: key);
//
//   final String title;
//
//   @override
//   State<ViewExpert> createState() => _ViewExpert();
// }
//
// class _ViewExpert extends State<ViewExpert> {
//   List<String> name_ = [];
//   List<String> place_ = [];
//   List<String> pin_ = [];
//   List<String> post_ = [];
//   List<String> contact_ = [];
//   List<String> email_ = [];
//   List<String> image_ = [];
//   List<String> gender_ = [];
//   List<String> expertIds = [];
//
//   @override
//   void initState() {
//     super.initState();
//     view_expert();
//   }
//
//   Future<void> view_expert() async {
//     try {
//       final pref = await SharedPreferences.getInstance();
//       String lid = pref.getString("lid") ?? "";
//       String ip = pref.getString("url") ?? "";
//
//       if (lid.isEmpty || ip.isEmpty) {
//         print("Error: Missing SharedPreferences values.");
//         return;
//       }
//
//       String url = "$ip/view_expert";
//       print("Fetching data from: $url");
//
//       var response = await http.post(Uri.parse(url), body: {'lid': lid});
//       var jsonData = json.decode(response.body);
//       print("API Response: $jsonData");
//
//       if (jsonData['status'] == "ok" && jsonData['data'] != null) {
//         var arr = jsonData["data"];
//
//         List<String> name = [];
//         List<String> place = [];
//         List<String> pin = [];
//         List<String> post = [];
//         List<String> contact = [];
//         List<String> email = [];
//         List<String> image = [];
//         List<String> gender = [];
//         List<String> ids = [];
//
//         for (var item in arr) {
//           ids.add(item['id'].toString());
//           name.add(item['name'].toString());
//           place.add(item['place'].toString());
//           pin.add(item['pin'].toString());
//           post.add(item['post'].toString());
//           contact.add(item['contact'].toString());
//           email.add(item['email'].toString());
//           image.add(item['image']);
//           gender.add(item['gender'].toString());
//         }
//
//         setState(() {
//           expertIds = ids;
//           name_ = name;
//           place_ = place;
//           pin_ = pin;
//           post_ = post;
//           contact_ = contact;
//           email_ = email;
//           image_ = image;
//           gender_ = gender;
//         });
//
//         print("Data Loaded Successfully");
//       } else {
//         print("Error: Invalid response data.");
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
//         title: Text("View Expert", style: TextStyle(color: Colors.white)),
//         backgroundColor: Colors.pinkAccent,
//         leading: IconButton(
//           icon: Icon(Icons.arrow_back, color: Colors.white),
//           onPressed: () {
//             Navigator.pop(context);
//           },
//         ),
//       ),
//       backgroundColor: Colors.white,
//       body: name_.isEmpty
//           ? Center(child: CircularProgressIndicator())
//           : ListView.builder(
//         physics: BouncingScrollPhysics(),
//         itemCount: name_.length,
//         itemBuilder: (BuildContext context, int index) {
//           return Padding(
//             padding: const EdgeInsets.all(12.0),
//             child: Card(
//               color: Colors.pink[50],
//               elevation: 8,
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(15.0),
//               ),
//               child: Padding(
//                 padding: const EdgeInsets.all(16.0),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Center(
//                       child: ClipRRect(
//                         borderRadius: BorderRadius.circular(10.0),
//                         child: image_[index].isNotEmpty
//                             ? Image.network(
//                           image_[index],
//                           width: 120,
//                           height: 120,
//                           fit: BoxFit.cover,
//                           errorBuilder: (context, error, stackTrace) {
//                             return Icon(Icons.image_not_supported, size: 120, color: Colors.grey);
//                           },
//                         )
//                             : Icon(Icons.account_circle, size: 120, color: Colors.grey),
//                       ),
//                     ),
//                     SizedBox(height: 15),
//                     buildInfoRow("Name", name_[index]),
//                     buildInfoRow("Place", place_[index]),
//                     buildInfoRow("Pin", pin_[index]),
//                     buildInfoRow("Post", post_[index]),
//                     buildInfoRow("Email", email_[index]),
//                     buildInfoRow("Contact", contact_[index]),
//                     buildInfoRow("Gender", gender_[index]),
//                     SizedBox(height: 10),
//                     Center(
//                       child: ElevatedButton(
//                         onPressed: () {
//                           Navigator.push(
//                             context,
//                             MaterialPageRoute(
//                               builder: (context) => ViewSchedule(
//                                 expertId: expertIds[index],
//                               ),
//                             ),
//                           );
//                         },
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: Colors.pinkAccent,
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(8),
//                           ),
//                           padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
//                         ),
//                         child: Text("View Schedule", style: TextStyle(fontSize: 16, color: Colors.white)),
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
//       padding: const EdgeInsets.symmetric(vertical: 6.0),
//       child: Row(
//         children: [
//           Text("$label: ", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.pinkAccent)),
//           SizedBox(width: 5),
//           Expanded(
//             child: Text(
//               value,
//               style: TextStyle(fontSize: 16, color: Colors.black87),
//               overflow: TextOverflow.ellipsis,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }






import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:newborncare/shedule.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ViewExpert extends StatefulWidget {
  const ViewExpert({Key? key, required this.title}) : super(key: key);

  final String title;

  @override
  State<ViewExpert> createState() => _ViewExpert();
}

class _ViewExpert extends State<ViewExpert> {
  List<String> name_ = [];
  List<String> place_ = [];
  List<String> pin_ = [];
  List<String> post_ = [];
  List<String> contact_ = [];
  List<String> email_ = [];
  List<String> image_ = [];
  List<String> gender_ = [];
  List<String> expertIds = [];

  @override
  void initState() {
    super.initState();
    view_expert();
  }

  Future<void> view_expert() async {
    try {
      final pref = await SharedPreferences.getInstance();
      String lid = pref.getString("lid") ?? "";
      String ip = pref.getString("url") ?? "";

      if (lid.isEmpty || ip.isEmpty) {
        print("Error: Missing SharedPreferences values.");
        return;
      }

      String url = "$ip/view_expert";
      print("Fetching data from: $url");

      var response = await http.post(Uri.parse(url), body: {'lid': lid});
      var jsonData = json.decode(response.body);
      print("API Response: $jsonData");

      if (jsonData['status'] == "ok" && jsonData['data'] != null) {
        var arr = jsonData["data"];

        List<String> name = [];
        List<String> place = [];
        List<String> pin = [];
        List<String> post = [];
        List<String> contact = [];
        List<String> email = [];
        List<String> image = [];
        List<String> gender = [];
        List<String> ids = [];

        for (var item in arr) {
          ids.add(item['id'].toString());
          name.add(item['name'].toString());
          place.add(item['place'].toString());
          pin.add(item['pin'].toString());
          post.add(item['post'].toString());
          contact.add(item['contact'].toString());
          email.add(item['email'].toString());
          image.add(item['image']);
          gender.add(item['gender'].toString());
        }

        setState(() {
          expertIds = ids;
          name_ = name;
          place_ = place;
          pin_ = pin;
          post_ = post;
          contact_ = contact;
          email_ = email;
          image_ = image;
          gender_ = gender;
        });

        print("Data Loaded Successfully");
      } else {
        print("Error: Invalid response data.");
      }
    } catch (e) {
      print("Error: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("View Expert", style: TextStyle(color: Colors.white)),
        backgroundColor: Color(0xFFFFC0CB),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      backgroundColor: Colors.white,
      body: name_.isEmpty
          ? Center(child: CircularProgressIndicator())
          : ListView.builder(
        physics: BouncingScrollPhysics(),
        itemCount: name_.length,
        itemBuilder: (BuildContext context, int index) {
          return Padding(
            padding: const EdgeInsets.all(12.0),
            child: Card(
              color: Colors.white,
              elevation: 8,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15.0),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(10.0),
                        child: image_[index].isNotEmpty
                            ? Image.network(
                          image_[index],
                          width: 120,
                          height: 120,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Icon(Icons.image_not_supported, size: 120, color: Colors.grey);
                          },
                        )
                            : Icon(Icons.account_circle, size: 120, color: Colors.grey),
                      ),
                    ),
                    SizedBox(height: 15),
                    buildInfoRow("Name", name_[index]),
                    buildInfoRow("Place", place_[index]),
                    buildInfoRow("Pin", pin_[index]),
                    buildInfoRow("Post", post_[index]),
                    buildInfoRow("Email", email_[index]),
                    buildInfoRow("Contact", contact_[index]),
                    buildInfoRow("Gender", gender_[index]),
                    SizedBox(height: 10),
                    Center(
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ViewSchedule(
                                expertId: expertIds[index],
                              ),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFFFFC0CB),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                        ),
                        child: Text("View Schedule", style: TextStyle(fontSize: 16, color: Colors.white)),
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

  Widget buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        children: [
          Text("$label: ", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.black)),
          SizedBox(width: 5),
          Expanded(
            child: Text(
              value,
              style: TextStyle(fontSize: 16, color: Colors.black87),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}


