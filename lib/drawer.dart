//
// import 'package:flutter/material.dart';
//
// import 'home.dart';
// import 'login.dart';
// class Drawerclass extends StatelessWidget {
//   const Drawerclass({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return Drawer(
//       child: ListView(
//         padding: EdgeInsets.zero,
//         children: <Widget>[
//           const DrawerHeader(
//             decoration: BoxDecoration(
//               color: Colors.red,
//             ),
//             child: Text(
//               "My App",
//               style: TextStyle(color: Colors.black, fontSize: 24),
//             ),
//           ),
//           ListTile(
//             leading: IconButton(
//               onPressed: () {
//                 // Handle icon button press
//               },
//               icon: const Icon(Icons.home),
//             ),
//             title: const Text("Home"),
//             onTap: () {
//               // Navigator.push(context, MaterialPageRoute(builder: (context) => const home()));
//             },
//
//           ),
//
//           ListTile(
//             leading: IconButton(onPressed: () {}, icon: const Icon(Icons.payment)),
//             title: const Text("REGISTER"),
//             onTap: () {
//               // Navigator.push(context, MaterialPageRoute(builder: (context) => YourScreen()));
//
//             },
//
//
//
//           ),
//           ListTile(
//             leading:
//             IconButton(onPressed: () {}, icon: const Icon(Icons.directions_bus)),
//             title: const Text("VIEW PROFILE"),
//             onTap: () {
//               // Navigator.push(context, MaterialPageRoute(builder: (context) => viewbususer()));
//             },
//           ),
//           ListTile(
//             leading: IconButton(onPressed: () {}, icon: const Icon(Icons.bus_alert)),
//             title: const Text("VIEW MONTHWISE VACCINATION REMINDER"),
//             onTap: () {
//               // Navigator.push(context, MaterialPageRoute(builder: (context) => PaymentScreen()));
//
//             },
//           ),
//
//           ListTile(
//             leading: IconButton(onPressed: () {}, icon: const Icon(Icons.book_online)),
//             title: const Text("MANAGE FEEDING TIME AND SET REMINDER"),
//             onTap: () {
//               // Navigator.push(context, MaterialPageRoute(builder: (context) => BookingPage()));
//
//             },
//           ),
//           ListTile(
//             leading: IconButton(onPressed: () {}, icon: const Icon(Icons.payment)),
//             title: const Text("CHATBOT"),
//             onTap: () {
//               // Navigator.push(context, MaterialPageRoute(builder: (context) => YourScreen()));
//
//             },
//
//
//
//           ),
//           ListTile(
//             leading: IconButton(onPressed: () {}, icon: const Icon(Icons.payment)),
//             title: const Text("VIEW EXPERT"),
//             onTap: () {
//               // Navigator.push(context, MaterialPageRoute(builder: (context) => YourScreen()));
//
//             },
//
//
//
//           ),
//           ListTile(
//             leading: IconButton(onPressed: () {}, icon: const Icon(Icons.payment)),
//             title: const Text("VIEW SHEDULE AND BOOKING"),
//             onTap: () {
//               // Navigator.push(context, MaterialPageRoute(builder: (context) => YourScreen()));
//
//             },
//
//
//
//           ),
//           ListTile(
//             leading: IconButton(onPressed: () {}, icon: const Icon(Icons.payment)),
//             title: const Text("VIEWBOOKING"),
//             onTap: () {
//               // Navigator.push(context, MaterialPageRoute(builder: (context) => YourScreen()));
//
//             },
//
//
//
//           ),
//
//           ListTile(
//             leading: IconButton(onPressed: () {}, icon: const Icon(Icons.logout)),
//             title: const Text("Logout"),
//             onTap: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(builder: (context) => const login()),
//               );
//             },
//           ),
//         ],
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:newborncare/view%20profile.dart';
// import 'package:newborncare/viewbooking.dart';
// import 'expert.dart';
// import 'home.dart';
// import 'login.dart';
//
// class Drawerclass extends StatelessWidget {
//   const Drawerclass({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return Drawer(
//       child: ListView(
//         padding: EdgeInsets.zero,
//         children: <Widget>[
//           const DrawerHeader(
//             decoration: BoxDecoration(
//               color: Colors.red,
//             ),
//             child: Text(
//               "My App",
//               style: TextStyle(color: Colors.black, fontSize: 24),
//             ),
//           ),
//           ListTile(
//             leading: const Icon(Icons.home),
//             title: const Text("Home"),
//             onTap: () {
//               // Navigator.push(context, MaterialPageRoute(builder: (context) => const home()));
//             },
//           ),
//
//           ListTile(
//             leading: const Icon(Icons.person),
//             title: const Text("VIEW PROFILE"),
//             onTap: () {
//                Navigator.push(context, MaterialPageRoute(builder: (context) => Profile()));
//             },
//           ),
//           ListTile(
//             leading: const Icon(Icons.vaccines),
//             title: const Text("VIEW MONTHWISE VACCINATION REMINDER"),
//             onTap: () {},
//           ),
//           ListTile(
//             leading: const Icon(Icons.notifications),
//             title: const Text("MANAGE FEEDING TIME AND SET REMINDER"),
//             onTap: () {},
//           ),
//           ListTile(
//             leading: const Icon(Icons.chat),
//             title: const Text("CHATBOT"),
//             onTap: () {},
//           ),
//           ListTile(
//             leading: const Icon(Icons.school),
//             title: const Text("VIEW EXPERT"),
//             onTap: () {
//               Navigator.push(context, MaterialPageRoute(builder: (context) => ViewExpert(title: '',)));
//
//             },
//           ),
//           ListTile(
//             leading: const Icon(Icons.schedule),
//             title: const Text("VIEW SCHEDULE AND BOOKING"),
//             onTap: () {},
//           ),
//           ListTile(
//             leading: const Icon(Icons.book),
//             title: const Text("VIEW BOOKING"),
//             onTap: () {
//               Navigator.push(context, MaterialPageRoute(builder: (context) => ViewBooking()));
//             },
//           ),
//           ListTile(
//             leading: const Icon(Icons.logout),
//             title: const Text("Logout"),
//             onTap: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(builder: (context) => const login()),
//               );
//             },
//           ),
//         ],
//       ),
//     );
//   }
// }



import 'package:flutter/material.dart';
import 'package:newborncare/add_child.dart';
import 'package:newborncare/chatbot.dart';
import 'package:newborncare/view%20profile.dart';
import 'package:newborncare/view_prescription.dart';
import 'package:newborncare/view_remainer.dart';
import 'package:newborncare/view_vaccinedetails.dart';
import 'package:newborncare/viewbooking.dart';
import 'package:newborncare/viewchild.dart';
import 'expert.dart';
import 'home.dart';
import 'home_page.dart';
import 'login.dart';

class Drawerclass extends StatelessWidget {
  const Drawerclass({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        color: Colors.pink[100],
        child: ListView(
          padding: EdgeInsets.zero,
          children: <Widget>[
            const DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.pinkAccent,
              ),
              child: Text(
                "My App",
                style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home, color: Colors.white),
              title: const Text("Home", style: TextStyle(color: Colors.white)),
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => const home()));
              },
            ),
            ListTile(
              leading: const Icon(Icons.person, color: Colors.white),
              title: const Text("PROFILE", style: TextStyle(color: Colors.white)),
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => Profile()));
              },
            ),
            ListTile(
              leading: const Icon(Icons.vaccines, color: Colors.white),
              title: const Text(" VACCINATION DETAILS", style: TextStyle(color: Colors.white)),
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => ViewVaccineDetails()));

              },
            ),
            // ListTile(
            //   leading: const Icon(Icons.notifications, color: Colors.white),
            //   title: const Text("FEEDING SET REMINDER", style: TextStyle(color: Colors.white)),
            //   onTap: () {},
            // ),
            ListTile(
              leading: const Icon(Icons.chat, color: Colors.white),
              title: const Text("CHATBOT", style: TextStyle(color: Colors.white)),
              onTap: () {

                Navigator.push(context, MaterialPageRoute(builder: (context) => ChatApp()));

              },
            ),
            ListTile(
              leading: const Icon(Icons.school, color: Colors.white),
              title: const Text(" EXPERT", style: TextStyle(color: Colors.white)),
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => ViewExpert(title: '',)));
              },
            ),
            // ListTile(
            //   leading: const Icon(Icons.schedule, color: Colors.white),
            //   title: const Text("VIEW SCHEDULE AND BOOKING", style: TextStyle(color: Colors.white)),
            //   onTap: () {},
            // ),
            ListTile(
              leading: const Icon(Icons.book, color: Colors.white),
              title: const Text("VIEW BOOKING", style: TextStyle(color: Colors.white)),
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => ViewBooking()));
              },
            ),
            ListTile(
              leading: const Icon(Icons.note, color: Colors.white),
              title: const Text("VIEW PRESCRIPTION", style: TextStyle(color: Colors.white)),
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => ViewPrescriptionScreen()));
              },
            ),
            // ListTile(
            //   leading: const Icon(Icons.child_care, color: Colors.white),
            //   title: const Text("ADD CHILD", style: TextStyle(color: Colors.white)),
            //   onTap: () {
            //     Navigator.push(context, MaterialPageRoute(builder: (context) => AddBabyScreen()));
            //   },
            // ),
            ListTile(
              leading: const Icon(Icons.notifications, color: Colors.white),
              title: const Text("FEEDING REMINDER", style: TextStyle(color: Colors.white)),
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => ViewFeedingReminder()));
              },
            ),
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.white),
              title: const Text("LOGOUT", style: TextStyle(color: Colors.white)),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const login()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

