// import 'package:flutter/material.dart';
// import 'package:parkingsystem/alerts.dart';
// import 'package:parkingsystem/login.dart';
// import 'package:parkingsystem/manage_feedback.dart';
// import 'package:parkingsystem/manage_noti.dart';
// import 'package:parkingsystem/manage_profile.dart';
// import 'package:parkingsystem/view_slots.dart';
// import 'package:parkingsystem/view_history.dart';
// import 'package:parkingsystem/manage_complaints.dart';
//
// class HomePage extends StatefulWidget {
//   const HomePage({super.key});
//
//   @override
//   State<HomePage> createState() => _HomePageState();
// }
//
// class _HomePageState extends State<HomePage> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Dashboard'),
//         centerTitle: true,
//         backgroundColor: Colors.teal,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.stretch,
//           children: [
//             const Text(
//               'Welcome to the Parking Management System',
//               textAlign: TextAlign.center,
//               style: TextStyle(
//                 fontSize: 20,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//             const SizedBox(height: 20),
//
//             // View Parking Slot
//             _buildFeatureCard(
//               icon: Icons.local_parking,
//               title: 'View Parking Slot',
//               onTap: () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(builder: (context) => const ViewArea()),
//                 );
//               },
//             ),
//
//             // View History
//             _buildFeatureCard(
//               icon: Icons.history,
//               title: 'View History',
//               onTap: () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(builder: (context) => const History()),
//                 );
//               },
//             ),
//
//             _buildFeatureCard(
//               icon: Icons.warning,
//               title: 'Complaint',
//               onTap: () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(builder: (context) => ComplaintsPage()),
//                 );
//               },
//             ),
//             _buildFeatureCard(
//               icon: Icons.feedback_outlined,
//               title: 'Feedback',
//               onTap: () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(builder: (context) => FeedbacksPage()),
//                 );
//               },
//             ),
//             _buildFeatureCard(
//               icon: Icons.notifications,
//               title: 'Notification',
//               onTap: () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(builder: (context) => NotificationPage()),
//                 );
//               },
//             ),
//             _buildFeatureCard(
//               icon: Icons.logout,
//               title: 'Logout',
//               onTap: () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(builder: (context) => Login()),
//                 );
//               },
//             ),
//
//
//
//           ],
//         ),
//       ),
//     );
//   }
//
//   // A helper widget for each feature card
//   Widget _buildFeatureCard({required IconData icon, required String title, required VoidCallback onTap}) {
//     return Card(
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
//       elevation: 4,
//       margin: const EdgeInsets.symmetric(vertical: 10),
//       child: ListTile(
//         leading: Icon(icon, size: 40, color: Colors.teal),
//         title: Text(title, style: const TextStyle(fontSize: 18)),
//         trailing: const Icon(Icons.arrow_forward_ios, color: Colors.teal),
//         onTap: onTap,
//       ),
//     );
//   }
// }

import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
// import 'package:parkingsystem/alerts.dart';
// import 'package:parkingsystem/login.dart';
// import 'package:parkingsystem/manage_feedback.dart';
// import 'package:parkingsystem/manage_noti.dart';
// import 'package:parkingsystem/manage_profile.dart';
// import 'package:parkingsystem/view_slots.dart';
// import 'package:parkingsystem/view_history.dart';
// import 'package:parkingsystem/manage_complaints.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:http/http.dart' as http;
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

_HomePageState()
{
  _startPeriodicTask();
}
  Future<void> notiload()
  async {

    WidgetsFlutterBinding.ensureInitialized();

    // Initialize the notification plugin
    final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
    FlutterLocalNotificationsPlugin();

    // Request notification permission for Android 14+
    await _requestNotificationPermission(flutterLocalNotificationsPlugin);

    // Initialize settings for Android notifications
    const AndroidInitializationSettings initializationSettingsAndroid =
    AndroidInitializationSettings('@mipmap/ic_launcher');

    final InitializationSettings initializationSettings =
    InitializationSettings(android: initializationSettingsAndroid);

    await flutterLocalNotificationsPlugin.initialize(initializationSettings);
  }
// Request notification permission (Android 14+)
  Future<void> _requestNotificationPermission(
      FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin) async {

  }

// Show a test notification
  Future<void> showNotification(
      FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin) async {
    var androidDetails = AndroidNotificationDetails(
      'your_channel_id',
      'your_channel_name',
      importance: Importance.high,
      priority: Priority.high,
    );

    var platformDetails = NotificationDetails(android: androidDetails);

    await flutterLocalNotificationsPlugin.show(
      0,
      'New Alert',
      'Theft Chance Detected',
      platformDetails,
    );
  }
  Timer? _timer;
  void _startPeriodicTask() {
    const duration = Duration(seconds:5); // Set the interval to 5 minutes
    _timer = Timer.periodic(duration, (timer) async {
      // Code to execute every 5 minutes
      print('Executing task at ${DateTime.now()}');


      final sh = await SharedPreferences.getInstance();


      String url = sh.getString("url") ?? "";
      String lid = sh.getString("lid") ?? "";

      var data = await http.post(
          Uri.parse(url + "/updatelocation"),
          body: {
            "lid": lid
          });

      var jasondata = json.decode(data.body);
      String status = jasondata['task'].toString();
      print(status + "+++++++++++++++====++----");
      if(status=="ok")
      {
        final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
        FlutterLocalNotificationsPlugin();
        await showNotification(flutterLocalNotificationsPlugin);
      }











    });
  }
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: ()async{
        Navigator.push(context, MaterialPageRoute(builder: (context) => HomePage(),));
        return false;
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Dashboard'),
          centerTitle: true,
          backgroundColor: Colors.teal,
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              // Title section
              Container(
                margin: const EdgeInsets.only(bottom: 30),
                child: const Text(
                  'Welcome to the Parking Management System',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.teal,
                  ),
                ),
              ),

              // Grid layout for feature cards
              Expanded(
                child: GridView.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: 20,
                  mainAxisSpacing: 20,
                  childAspectRatio: 1.1,
                  children: [
                    // View Parking Slot
                    _buildFeatureCard(
                      icon: Icons.local_parking,
                      title: 'View Parking Slot',
                      onTap: () {
                        // Navigator.push(
                        //   context,
                        //   MaterialPageRoute(builder: (context) => const ViewArea()),
                        // );
                      },
                    ),

                    // View History
                    _buildFeatureCard(
                      icon: Icons.history,
                      title: 'View History',
                      onTap: () {
                        // Navigator.push(
                        //   context,
                        //   MaterialPageRoute(builder: (context) => const History()),
                        // );
                      },
                    ),

                    // Complaint
                    _buildFeatureCard(
                      icon: Icons.warning,
                      title: 'Complaint',
                      onTap: () {
                        // Navigator.push(
                        //   context,
                        //   MaterialPageRoute(builder: (context) => ComplaintsPage()),
                        // );
                      },
                    ),

                    // Feedback
                    _buildFeatureCard(
                      icon: Icons.feedback_outlined,
                      title: 'Feedback',
                      onTap: () {
                        // Navigator.push(
                        //   context,
                        //   MaterialPageRoute(builder: (context) => FeedbacksPage()),
                        // );
                      },
                    ),

                    // Notification
                    _buildFeatureCard(
                      icon: Icons.notifications,
                      title: 'Notification',
                      onTap: () {
                        // Navigator.push(
                        //   context,
                        //   MaterialPageRoute(builder: (context) => NotificationPage()),
                        // );
                      },
                    ),

                    // Logout
                    _buildFeatureCard(
                      icon: Icons.logout,
                      title: 'Logout',
                      onTap: () {
                        // Navigator.push(
                        //   context,
                        //   MaterialPageRoute(builder: (context) => Login()),
                        // );
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // A helper widget for each feature card with additional styling
  Widget _buildFeatureCard({required IconData icon, required String title, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              offset: Offset(0, 4),
              blurRadius: 8,
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Add some spacing between the icon and the text
            Icon(icon, size: 60, color: Colors.teal),
            const SizedBox(height: 15),
            Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.teal,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
