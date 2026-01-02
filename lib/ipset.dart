// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';
//
// import 'login.dart';
//
//
//
//
// class ipset extends StatefulWidget {
//   const ipset({super.key});
//
//   @override
//   State<ipset> createState() => _ipsetstate();
// }
//
// class _ipsetstate extends State<ipset> {
//   final TextEditingController ipController = TextEditingController();
//   @override
//   Widget build(BuildContext context) {
//
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         title: const Text("BOOKING APP"),
//       ),
//       body: SafeArea(
//         child: Center(
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             crossAxisAlignment: CrossAxisAlignment.center,
//             children: [
//               Padding(
//                 padding: const EdgeInsets.all(2),
//                 child: TextField(
//
//                   controller: ipController,
//                   decoration: const InputDecoration(
//                       border: OutlineInputBorder(),
//                       labelText: "IP Address",
//                       hintText: "Enter a valid ip address"),
//
//
//                 ),
//               ),
//               Padding(
//                 padding: const EdgeInsets.all(16.0),
//                 child: ElevatedButton(
//                   onPressed: () async{
//
//                     String ip=ipController.text.toString();
//                     final sh = await SharedPreferences.getInstance();
//                     sh.setString("url", "http://"+ip+":8000/");
//                      Navigator.push(context, MaterialPageRoute(builder: (context) => login()));
//                   },
//                   child: const Icon(Icons.key),
//
//                   style: ButtonStyle(
//                     backgroundColor: MaterialStateProperty.all<Color>(
//                       Colors.amber, // Use a proper color value (e.g., Hex or RGB)
//                     ),
//                   ),
//                 ),
//               )
//
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';
//
// import 'login.dart';
//
// class ipset extends StatefulWidget {
//   const ipset({super.key});
//
//   @override
//   State<ipset> createState() => _ipsetstate();
// }
//
// class _ipsetstate extends State<ipset> {
//   final TextEditingController ipController = TextEditingController();
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.grey[200], // Light grey background for contrast
//       appBar: AppBar(
//         title: const Text(
//           "BOOKING APP",
//           style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.2),
//         ),
//         centerTitle: true,
//         flexibleSpace: Container(
//           decoration: BoxDecoration(
//             gradient: LinearGradient(
//               colors: [Colors.blueAccent, Colors.greenAccent],
//               begin: Alignment.topLeft,
//               end: Alignment.bottomRight,
//             ),
//           ),
//         ),
//       ),
//       body: SafeArea(
//         child: Center(
//           child: Padding(
//             padding: const EdgeInsets.all(24.0),
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               crossAxisAlignment: CrossAxisAlignment.center,
//               children: [
//                 const Text(
//                   "Enter Server IP Address",
//                   style: TextStyle(
//                     fontSize: 22,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.black87,
//                   ),
//                 ),
//                 const SizedBox(height: 10),
//                 Text(
//                   "Ensure it's a valid IP to connect properly.",
//                   style: TextStyle(
//                     fontSize: 14,
//                     color: Colors.grey[600],
//                   ),
//                 ),
//                 const SizedBox(height: 20),
//
//                 // IP Address Input Field
//                 TextField(
//                   controller: ipController,
//                   decoration: InputDecoration(
//                     labelText: "IP Address",
//                     hintText: "Enter a valid IP address",
//                     prefixIcon: Icon(Icons.wifi, color: Colors.blueGrey),
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(12.0),
//                       borderSide: BorderSide(color: Colors.blueAccent),
//                     ),
//                     filled: true,
//                     fillColor: Colors.white,
//                   ),
//                   keyboardType: TextInputType.number,
//                 ),
//
//                 const SizedBox(height: 20),
//
//                 // Submit Button
//                 ElevatedButton(
//                   onPressed: () async {
//                     String ip = ipController.text.trim();
//                     final sh = await SharedPreferences.getInstance();
//                     sh.setString("url", "http://$ip:8000/");
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(builder: (context) => login()),
//                     );
//                   },
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.blueAccent,
//                     padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(10),
//                     ),
//                   ),
//                   child: Row(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       Icon(Icons.check_circle, color: Colors.white),
//                       SizedBox(width: 10),
//                       Text(
//                         "Save & Continue",
//                         style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'login.dart';

class ipset extends StatefulWidget {
  const ipset({super.key});

  @override
  State<ipset> createState() => _ipsetstate();
}

class _ipsetstate extends State<ipset> {
  final TextEditingController ipController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // White background
      appBar: AppBar(
        title: const Text(
          "CARE CRADILE",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.pink[200], // Pastel pink app bar
      ),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Text(
                  "Enter Server IP Address",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.pinkAccent,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  "Ensure it's a valid IP to connect properly.",
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.pink[300],
                  ),
                ),
                const SizedBox(height: 20),

                // IP Address Input Field
                TextField(
                  controller: ipController,
                  decoration: InputDecoration(
                    labelText: "IP Address",
                    hintText: "Enter a valid IP address",
                    prefixIcon: Icon(Icons.wifi, color: Colors.pink[300]),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.0),
                      borderSide: BorderSide(color: Colors.pinkAccent),
                    ),
                    filled: true,
                    fillColor: Colors.pink[50], // Light pastel pink background
                  ),
                  keyboardType: TextInputType.number,
                ),

                const SizedBox(height: 20),

                // Submit Button
                ElevatedButton(
                  onPressed: () async {
                    String ip = ipController.text.trim();
                    final sh = await SharedPreferences.getInstance();
                    sh.setString("url", "http://$ip:8000/");
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => login()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.pink[200], // Pastel pink button
                    padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.check_circle, color: Colors.white),
                      SizedBox(width: 10),
                      Text(
                        "Save & Continue",
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

