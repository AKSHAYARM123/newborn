//
//
//
// import 'package:flutter/material.dart';
// import 'drawer.dart';
//
// class home extends StatefulWidget {
//   const home({Key? key}) : super(key: key);
//
//   @override
//   State<home> createState() => homeState();
// }
//
// class homeState extends State<home> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.pink[50], // Pale pink background
//       appBar: AppBar(
//         title: const Text(
//           "home",
//           style: TextStyle(
//             fontWeight: FontWeight.bold,
//             fontSize: 22,
//             letterSpacing: 1.2,
//             color: Colors.white, // Title text color
//           ),
//         ),
//         centerTitle: true,
//         elevation: 0,
//         iconTheme: const IconThemeData(color: Colors.white), // Set menu icon color to white
//         flexibleSpace: Container(
//           decoration: const BoxDecoration(
//             gradient: LinearGradient(
//               colors: [Color(0xFFFFD1DC), Color(0xFFFFC0CB)], // Soft pink shades
//               begin: Alignment.topLeft,
//               end: Alignment.bottomRight,
//             ),
//           ),
//         ),
//       ),
//
//       drawer: Drawer(
//         child: Container(
//           color: Colors.white,
//           child: const Drawerclass(),
//         ),
//       ),
//       body: SafeArea(
//         child: Container(
//           decoration: const BoxDecoration(
//             image: DecorationImage(
//               image: AssetImage("assets/images/momm.jpg"),
//               fit: BoxFit.cover,
//             ),
//           ),
//           child: Container(
//             decoration: BoxDecoration(
//               gradient: LinearGradient(
//                 colors: [
//                   Colors.pink[50]!.withOpacity(0.3),
//                   Colors.pink[100]!.withOpacity(0.5),
//                 ],
//                 begin: Alignment.topCenter,
//                 end: Alignment.bottomCenter,
//               ),
//             ),
//             child: const Center(
//               child: Text(
//                 "Care cradile",
//                 style: TextStyle(
//                   fontSize: 28,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.white,
//                   letterSpacing: 1.5,
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
//
//
//





// import 'dart:async';
// import 'package:flutter/material.dart';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
// import 'drawer.dart';
//
// class home extends StatefulWidget {
//   const home({Key? key}) : super(key: key);
//
//   @override
//   State<home> createState() => homeState();
// }
//
// class homeState extends State<home> {
//   final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
//   FlutterLocalNotificationsPlugin();
//   Timer? _timer;
//
//   @override
//   void initState() {
//     super.initState();
//     _initializeNotifications();
//     _startPeriodicNotification();
//   }
//
//   Future<void> _initializeNotifications() async {
//     const AndroidInitializationSettings androidSettings =
//     AndroidInitializationSettings('@mipmap/ic_launcher');
//
//     final InitializationSettings initSettings =
//     InitializationSettings(android: androidSettings);
//
//     await flutterLocalNotificationsPlugin.initialize(initSettings);
//   }
//
//   Future<void> _showNotification(String title, String body) async {
//     const AndroidNotificationDetails androidDetails = AndroidNotificationDetails(
//       'channel_id',
//       'Care Cradle Alerts',
//       importance: Importance.high,
//       priority: Priority.high,
//     );
//
//     const NotificationDetails platformDetails =
//     NotificationDetails(android: androidDetails);
//
//     await flutterLocalNotificationsPlugin.show(
//       0,
//       title,
//       body,
//       platformDetails,
//     );
//   }
//
//   void _startPeriodicNotification() {
//     const duration = Duration(seconds: 10); // adjust to fit your use case
//     _timer = Timer.periodic(duration, (timer) async {
//       await _showNotification("Reminder", "This is a scheduled notification.");
//     });
//   }
//
//   @override
//   void dispose() {
//     _timer?.cancel();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.pink[50],
//       appBar: AppBar(
//         title: const Text(
//           "home",
//           style: TextStyle(
//             fontWeight: FontWeight.bold,
//             fontSize: 22,
//             letterSpacing: 1.2,
//             color: Colors.white,
//           ),
//         ),
//         centerTitle: true,
//         elevation: 0,
//         iconTheme: const IconThemeData(color: Colors.white),
//         flexibleSpace: Container(
//           decoration: const BoxDecoration(
//             gradient: LinearGradient(
//               colors: [Color(0xFFFFD1DC), Color(0xFFFFC0CB)],
//               begin: Alignment.topLeft,
//               end: Alignment.bottomRight,
//             ),
//           ),
//         ),
//       ),
//       drawer: Drawer(
//         child: Container(
//           color: Colors.white,
//           child: const Drawerclass(),
//         ),
//       ),
//       body: SafeArea(
//         child: Container(
//           decoration: const BoxDecoration(
//             image: DecorationImage(
//               image: AssetImage("assets/images/momm.jpg"),
//               fit: BoxFit.cover,
//             ),
//           ),
//           child: Container(
//             decoration: BoxDecoration(
//               gradient: LinearGradient(
//                 colors: [
//                   Colors.pink[50]!.withOpacity(0.3),
//                   Colors.pink[100]!.withOpacity(0.5),
//                 ],
//                 begin: Alignment.topCenter,
//                 end: Alignment.bottomCenter,
//               ),
//             ),
//             child: const Center(
//               child: Text(
//                 "Care cradile",
//                 style: TextStyle(
//                   fontSize: 28,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.white,
//                   letterSpacing: 1.5,
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }






import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'drawer.dart';

class home extends StatefulWidget {
  const home({Key? key}) : super(key: key);

  @override
  State<home> createState() => homeState();
}

class homeState extends State<home> {
  final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
  FlutterLocalNotificationsPlugin();
  Timer? _timer;
  Set<String> _notifiedToday = {}; // To prevent duplicate alerts

  @override
  void initState() {
    super.initState();
    _initializeNotifications();
    _startReminderCheck();
  }

  Future<void> _initializeNotifications() async {
    const AndroidInitializationSettings androidSettings =
    AndroidInitializationSettings('@mipmap/ic_launcher');

    final InitializationSettings initSettings =
    InitializationSettings(android: androidSettings);

    await flutterLocalNotificationsPlugin.initialize(initSettings);
  }

  Future<void> _showNotification(String title, String body) async {
    const AndroidNotificationDetails androidDetails = AndroidNotificationDetails(
      'channel_id',
      'Care Cradle Alerts',
      importance: Importance.high,
      priority: Priority.high,
    );

    const NotificationDetails platformDetails =
    NotificationDetails(android: androidDetails);

    await flutterLocalNotificationsPlugin.show(
      0,
      title,
      body,
      platformDetails,
    );
  }

  void _startReminderCheck() {
    const duration = Duration(minutes: 1); // check every 1 minute
    _timer = Timer.periodic(duration, (timer) async {
      final prefs = await SharedPreferences.getInstance();
      String? lid = prefs.getString("lid");
      String? url = prefs.getString("url");

      if (lid == null || url == null) return;

      try {
        final response = await http.post(
          Uri.parse("$url"+"view_feedingremainder"),
          body: {'lid': lid},
        );

        final jsonData = json.decode(response.body);
        if (jsonData['status'] == 'ok') {
          final List reminders = jsonData['data'];

          final now = DateTime.now();
          final currentHour = now.hour;
          final currentMinute = now.minute;

          for (var reminder in reminders) {
            final timeParts = reminder['time'].toString().split(":");
            final reminderHour = int.parse(timeParts[0]);
            final reminderMinute = int.parse(timeParts[1]);

            final reminderKey = "${reminder['id']}_${now.day}_${now.month}_${now.year}";

            if (reminderHour == currentHour &&
                reminderMinute == currentMinute &&
                !_notifiedToday.contains(reminderKey)) {
              await _showNotification("Feeding Reminder", reminder['desc']);
              _notifiedToday.add(reminderKey);
            }
          }
        }
      } catch (e) {
        print("Reminder check error: $e");
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pink[50],
      appBar: AppBar(
        title: const Text(
          "home",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 22,
            letterSpacing: 1.2,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFFFFD1DC), Color(0xFFFFC0CB)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      drawer: Drawer(
        child: Container(
          color: Colors.white,
          child: const Drawerclass(),
        ),
      ),
      body: SafeArea(
        child: Container(
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage("assets/images/momm.jpg"),
              fit: BoxFit.cover,
            ),
          ),
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.pink[50]!.withOpacity(0.3),
                  Colors.pink[100]!.withOpacity(0.5),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            child: const Center(
              child: Text(
                "Care cradile",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  letterSpacing: 1.5,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
