//
//
//
//
//
// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
// import 'dart:io';
// import 'package:image_picker/image_picker.dart';
// import 'login.dart';
//
// class SignUpForm extends StatefulWidget {
//   const SignUpForm({super.key});
//
//   @override
//   State<SignUpForm> createState() => _SignUpFormState();
// }
//
// class _SignUpFormState extends State<SignUpForm> {
//   TextEditingController nameController = TextEditingController();
//   TextEditingController placeController = TextEditingController();
//   TextEditingController postController = TextEditingController();
//   TextEditingController pinController = TextEditingController();
//   TextEditingController emailController = TextEditingController();
//   TextEditingController phoneController = TextEditingController();
//   TextEditingController usernameController = TextEditingController();
//   TextEditingController passwordController = TextEditingController();
//   bool _obscurePassword = true;
//
//   XFile? _image;
//
//   _imgFromCamera() async {
//     XFile? image = await ImagePicker().pickImage(
//       source: ImageSource.camera,
//       imageQuality: 50,
//     );
//     if (image != null) {
//       setState(() {
//         _image = image;
//       });
//     }
//   }
//
//   _imgFromGallery() async {
//     XFile? image = await ImagePicker().pickImage(
//       source: ImageSource.gallery,
//     );
//     if (image != null) {
//       setState(() {
//         _image = image;
//       });
//     }
//   }
//
//   void _showPicker(context) {
//     showModalBottomSheet(
//       context: context,
//       builder: (BuildContext bc) {
//         return SafeArea(
//           child: Container(
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//             ),
//             child: Wrap(
//               children: <Widget>[
//                 ListTile(
//                   leading: Icon(Icons.photo_library, color: Colors.pink[300]),
//                   title: Text('Photo Library', style: TextStyle(color: Colors.pink[300])),
//                   onTap: () {
//                     _imgFromGallery();
//                     Navigator.of(context).pop();
//                   },
//                 ),
//                 ListTile(
//                   leading: Icon(Icons.photo_camera, color: Colors.pink[300]),
//                   title: Text('Camera', style: TextStyle(color: Colors.pink[300])),
//                   onTap: () {
//                     _imgFromCamera();
//                     Navigator.of(context).pop();
//                   },
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           "User Registration",
//           style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
//         ),
//         backgroundColor: Colors.pink[100],
//         centerTitle: true,
//         iconTheme: IconThemeData(color: Colors.white),
//       ),
//       body: Form(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.all(30.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Padding(
//                 padding: EdgeInsets.all(8.0),
//                 child: Center(
//                   child: GestureDetector(
//                     onTap: () {
//                       _showPicker(context);
//                     },
//                     child: CircleAvatar(
//                       radius: 55,
//                       backgroundColor: Colors.pink[100],
//                       child: _image != null
//                           ? ClipRRect(
//                         borderRadius: BorderRadius.circular(50),
//                         child: Image.file(
//                           File(_image!.path),
//                           width: 100,
//                           height: 100,
//                           fit: BoxFit.cover,
//                         ),
//                       )
//                           : Container(
//                         decoration: BoxDecoration(
//                           color: Colors.white,
//                           borderRadius: BorderRadius.circular(50),
//                         ),
//                         width: 100,
//                         height: 100,
//                         child: Icon(
//                           Icons.camera_alt,
//                           color: Colors.pink[300],
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 20),
//               _buildTitle("Personal Information"),
//               const SizedBox(height: 20),
//               _buildTextField(
//                 controller: nameController,
//                 label: "First Name",
//                 icon: Icons.person_outline,
//                 validator: (value) {
//                   if (value == null || value.isEmpty) {
//                     return 'Please enter your first name';
//                   }
//                   return null;
//                 },
//               ),
//               const SizedBox(height: 20),
//               _buildTextField(
//                 controller: emailController,
//                 label: "Email",
//                 icon: Icons.email,
//                 keyboardType: TextInputType.emailAddress,
//                 validator: (value) {
//                   if (value == null || value.isEmpty) {
//                     return 'Please enter your email';
//                   }
//                   if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
//                     return 'Please enter a valid email';
//                   }
//                   return null;
//                 },
//               ),
//               const SizedBox(height: 20),
//               _buildTextField(
//                 controller: phoneController,
//                 label: "Phone",
//                 icon: Icons.phone,
//                 keyboardType: TextInputType.phone,
//                 validator: (value) {
//                   if (value == null || value.isEmpty) {
//                     return 'Please enter your phone number';
//                   }
//                   if (!RegExp(r'^[0-9]{10}$').hasMatch(value)) {
//                     return 'Please enter a valid 10-digit phone number';
//                   }
//                   return null;
//                 },
//               ),
//               const SizedBox(height: 20),
//               _buildTextField(
//                 controller: placeController,
//                 label: "Place",
//                 icon: Icons.place,
//                 validator: (value) {
//                   if (value == null || value.isEmpty) {
//                     return 'Please enter your place';
//                   }
//                   return null;
//                 },
//               ),
//               const SizedBox(height: 20),
//               _buildTextField(
//                 controller: postController,
//                 label: "Post",
//                 icon: Icons.date_range,
//                 validator: (value) {
//                   if (value == null || value.isEmpty) {
//                     return 'Please enter your post';
//                   }
//                   return null;
//                 },
//               ),
//               const SizedBox(height: 20),
//               _buildTextField(
//                 controller: pinController,
//                 label: "Pin",
//                 icon: Icons.pin_drop,
//                 keyboardType: TextInputType.number,
//                 validator: (value) {
//                   if (value == null || value.isEmpty) {
//                     return 'Please enter your pin';
//                   }
//                   if (!RegExp(r'^[0-9]{6}$').hasMatch(value)) {
//                     return 'Please enter a valid 6-digit pin';
//                   }
//                   return null;
//                 },
//               ),
//               const SizedBox(height: 20),
//               _buildTextField(
//                 controller: usernameController,
//                 label: "Username As email",
//                 icon: Icons.person_outline,
//                 validator: (value) {
//                   if (value == null || value.isEmpty) {
//                     return 'Please enter your username';
//                   }
//                   return null;
//                 },
//               ),
//               const SizedBox(height: 20),
//               _buildTextField(
//                 controller: passwordController,
//                 label: "Password",
//                 icon: Icons.password_outlined,
//                 obscureText: _obscurePassword,
//                 suffixIcon: IconButton(
//                   icon: Icon(
//                     _obscurePassword
//                         ? Icons.visibility_outlined
//                         : Icons.visibility_off_outlined,
//                     color: Colors.pink[300],
//                   ),
//                   onPressed: () {
//                     setState(() {
//                       _obscurePassword = !_obscurePassword;
//                     });
//                   },
//                 ),
//                 validator: (value) {
//                   if (value == null || value.isEmpty) {
//                     return 'Please enter your password';
//                   }
//                   if (value.length < 6) {
//                     return 'Password must be at least 6 characters long';
//                   }
//                   return null;
//                 },
//               ),
//               const SizedBox(height: 40),
//               Center(
//                 child: ElevatedButton(
//                   onPressed: () async {
//
//
//                     String firstname = nameController.text;
//                     String place = placeController.text;
//                     String post = postController.text;
//                     String pin = pinController.text;
//                     String email = emailController.text;
//                     String contact = phoneController.text;
//                     String username = usernameController.text;
//                     String password = passwordController.text;
//
//                     final sh = await SharedPreferences.getInstance();
//                     String url = sh.getString("url").toString();
//
//                     try {
//                       var uri = Uri.parse(url + 'userreg');
//                       var request = http.MultipartRequest('POST', uri);
//
//                       request.files.add(await http.MultipartFile.fromPath('image', _image!.path));
//                       request.fields['name'] = firstname;
//                       request.fields['email'] = email;
//                       request.fields['place'] = place;
//                       request.fields['post'] = post;
//                       request.fields['pin'] = pin;
//                       request.fields['contact'] = contact;
//                       request.fields['username'] = username;
//                       request.fields['password'] = password;
//
//                       var response = await request.send();
//
//                       if (response.statusCode == 200) {
//                         ScaffoldMessenger.of(context).showSnackBar(
//                           SnackBar(
//                             content: Text('Successfully Registered'),
//                             duration: Duration(seconds: 4),
//                             backgroundColor: Colors.pink[100],
//                           ),
//                         );
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(builder: (context) => login()),
//                         );
//                       } else {
//                         print('Registration failed');
//                       }
//                     } catch (e) {
//                       print(e);
//                     }
//
//                   },
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.pink[100],
//                     padding: EdgeInsets.symmetric(horizontal: 50, vertical: 15),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(20),
//                     ),
//                   ),
//                   child: Text(
//                     "Sign Up",
//                     style: TextStyle(color: Colors.white, fontSize: 18),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildTitle(String title) {
//     return Text(
//       title,
//       style: TextStyle(
//         fontSize: 24,
//         fontWeight: FontWeight.bold,
//         color: Colors.pink[300],
//       ),
//     );
//   }
//
//   Widget _buildTextField({
//     required TextEditingController controller,
//     required String label,
//     required IconData icon,
//     bool obscureText = false,
//     TextInputType keyboardType = TextInputType.text,
//     Widget? suffixIcon,
//     String? Function(String?)? validator,
//   }) {
//     return TextFormField(
//       controller: controller,
//       keyboardType: keyboardType,
//       obscureText: obscureText,
//       decoration: InputDecoration(
//         labelText: label,
//         labelStyle: TextStyle(color: Colors.pink[300]),
//         prefixIcon: Icon(icon, color: Colors.pink[300]),
//         suffixIcon: suffixIcon,
//         filled: true,
//         fillColor: Colors.white,
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(10),
//           borderSide: BorderSide.none,
//         ),
//       ),
//       validator: validator,
//     );
//   }
// }




//
// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
// import 'dart:io';
// import 'package:image_picker/image_picker.dart';
// import 'login.dart';
//
// class SignUpForm extends StatefulWidget {
//   const SignUpForm({super.key});
//
//   @override
//   State<SignUpForm> createState() => _SignUpFormState();
// }
//
// class _SignUpFormState extends State<SignUpForm> {
//   TextEditingController nameController = TextEditingController();
//   TextEditingController placeController = TextEditingController();
//   TextEditingController postController = TextEditingController();
//   TextEditingController pinController = TextEditingController();
//   TextEditingController emailController = TextEditingController();
//   TextEditingController phoneController = TextEditingController();
//   TextEditingController usernameController = TextEditingController();
//   TextEditingController passwordController = TextEditingController();
//   bool _obscurePassword = true;
//
//   XFile? _image;
//
//   _imgFromCamera() async {
//     XFile? image = await ImagePicker().pickImage(
//       source: ImageSource.camera,
//       imageQuality: 50,
//     );
//     if (image != null) {
//       setState(() {
//         _image = image;
//       });
//     }
//   }
//
//   _imgFromGallery() async {
//     XFile? image = await ImagePicker().pickImage(
//       source: ImageSource.gallery,
//     );
//     if (image != null) {
//       setState(() {
//         _image = image;
//       });
//     }
//   }
//
//   void _showPicker(context) {
//     showModalBottomSheet(
//       context: context,
//       builder: (BuildContext bc) {
//         return SafeArea(
//           child: Container(
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//             ),
//             child: Wrap(
//               children: <Widget>[
//                 ListTile(
//                   leading: Icon(Icons.photo_library, color: Colors.pink[300]),
//                   title: Text('Photo Library', style: TextStyle(color: Colors.pink[300])),
//                   onTap: () {
//                     _imgFromGallery();
//                     Navigator.of(context).pop();
//                   },
//                 ),
//                 ListTile(
//                   leading: Icon(Icons.photo_camera, color: Colors.pink[300]),
//                   title: Text('Camera', style: TextStyle(color: Colors.pink[300])),
//                   onTap: () {
//                     _imgFromCamera();
//                     Navigator.of(context).pop();
//                   },
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           "User Registration",
//           style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
//         ),
//         backgroundColor: Colors.pink[100],
//         centerTitle: true,
//         iconTheme: IconThemeData(color: Colors.white),
//       ),
//       body: Form(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.all(30.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Padding(
//                 padding: EdgeInsets.all(8.0),
//                 child: Center(
//                   child: GestureDetector(
//                     onTap: () {
//                       _showPicker(context);
//                     },
//                     child: CircleAvatar(
//                       radius: 55,
//                       backgroundColor: Colors.pink[100],
//                       child: _image != null
//                           ? ClipRRect(
//                         borderRadius: BorderRadius.circular(50),
//                         child: Image.file(
//                           File(_image!.path),
//                           width: 100,
//                           height: 100,
//                           fit: BoxFit.cover,
//                         ),
//                       )
//                           : Container(
//                         decoration: BoxDecoration(
//                           color: Colors.white,
//                           borderRadius: BorderRadius.circular(50),
//                         ),
//                         width: 100,
//                         height: 100,
//                         child: Icon(
//                           Icons.camera_alt,
//                           color: Colors.pink[300],
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 20),
//               _buildTitle("Personal Information"),
//               const SizedBox(height: 20),
//               _buildTextField(
//                 controller: nameController,
//                 label: "First Name",
//                 icon: Icons.person_outline,
//                 validator: (value) {
//                   if (value == null || value.isEmpty) {
//                     return 'Please enter your first name';
//                   }
//                   return null;
//                 },
//               ),
//               const SizedBox(height: 20),
//               _buildTextField(
//                 controller: emailController,
//                 label: "Email",
//                 icon: Icons.email,
//                 keyboardType: TextInputType.emailAddress,
//                 validator: (value) {
//                   if (value == null || value.isEmpty) {
//                     return 'Please enter your email';
//                   }
//                   if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
//                     return 'Please enter a valid email';
//                   }
//                   return null;
//                 },
//               ),
//               const SizedBox(height: 20),
//               _buildTextField(
//                 controller: phoneController,
//                 label: "Phone",
//                 icon: Icons.phone,
//                 keyboardType: TextInputType.phone,
//                 validator: (value) {
//                   if (value == null || value.isEmpty) {
//                     return 'Please enter your phone number';
//                   }
//                   if (!RegExp(r'^[0-9]{10}$').hasMatch(value)) {
//                     return 'Please enter a valid 10-digit phone number';
//                   }
//                   return null;
//                 },
//               ),
//               const SizedBox(height: 20),
//               _buildTextField(
//                 controller: placeController,
//                 label: "Place",
//                 icon: Icons.place,
//                 validator: (value) {
//                   if (value == null || value.isEmpty) {
//                     return 'Please enter your place';
//                   }
//                   return null;
//                 },
//               ),
//               const SizedBox(height: 20),
//               _buildTextField(
//                 controller: postController,
//                 label: "Post",
//                 icon: Icons.date_range,
//                 validator: (value) {
//                   if (value == null || value.isEmpty) {
//                     return 'Please enter your post';
//                   }
//                   return null;
//                 },
//               ),
//               const SizedBox(height: 20),
//               _buildTextField(
//                 controller: pinController,
//                 label: "Pin",
//                 icon: Icons.pin_drop,
//                 keyboardType: TextInputType.number,
//                 validator: (value) {
//                   if (value == null || value.isEmpty) {
//                     return 'Please enter your pin';
//                   }
//                   if (!RegExp(r'^[0-9]{6}$').hasMatch(value)) {
//                     return 'Please enter a valid 6-digit pin';
//                   }
//                   return null;
//                 },
//               ),
//               const SizedBox(height: 20),
//               _buildTextField(
//                 controller: usernameController,
//                 label: "Username As email",
//                 icon: Icons.person_outline,
//                 validator: (value) {
//                   if (value == null || value.isEmpty) {
//                     return 'Please enter your username';
//                   }
//                   return null;
//                 },
//               ),
//               const SizedBox(height: 20),
//               _buildTextField(
//                 controller: passwordController,
//                 label: "Password",
//                 icon: Icons.password_outlined,
//                 obscureText: _obscurePassword,
//                 suffixIcon: IconButton(
//                   icon: Icon(
//                     _obscurePassword
//                         ? Icons.visibility_outlined
//                         : Icons.visibility_off_outlined,
//                     color: Colors.pink[300],
//                   ),
//                   onPressed: () {
//                     setState(() {
//                       _obscurePassword = !_obscurePassword;
//                     });
//                   },
//                 ),
//                 validator: (value) {
//                   if (value == null || value.isEmpty) {
//                     return 'Please enter your password';
//                   }
//                   if (value.length < 6) {
//                     return 'Password must be at least 6 characters long';
//                   }
//                   return null;
//                 },
//               ),
//               const SizedBox(height: 40),
//               Center(
//                 child: ElevatedButton(
//                   onPressed: () async {
//
//
//                     String firstname = nameController.text;
//                     String place = placeController.text;
//                     String post = postController.text;
//                     String pin = pinController.text;
//                     String email = emailController.text;
//                     String contact = phoneController.text;
//                     String username = usernameController.text;
//                     String password = passwordController.text;
//
//                     final sh = await SharedPreferences.getInstance();
//                     String url = sh.getString("url").toString();
//
//                     try {
//                       var uri = Uri.parse(url + 'userreg');
//                       var request = http.MultipartRequest('POST', uri);
//
//                       request.files.add(await http.MultipartFile.fromPath('image', _image!.path));
//                       request.fields['name'] = firstname;
//                       request.fields['email'] = email;
//                       request.fields['place'] = place;
//                       request.fields['post'] = post;
//                       request.fields['pin'] = pin;
//                       request.fields['contact'] = contact;
//                       request.fields['username'] = username;
//                       request.fields['password'] = password;
//
//                       var response = await request.send();
//
//                       if (response.statusCode == 200) {
//                         ScaffoldMessenger.of(context).showSnackBar(
//                           SnackBar(
//                             content: Text('Successfully Registered'),
//                             duration: Duration(seconds: 4),
//                             backgroundColor: Colors.pink[100],
//                           ),
//                         );
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(builder: (context) => login()),
//                         );
//                       } else {
//                         print('Registration failed');
//                       }
//                     } catch (e) {
//                       print(e);
//                     }
//
//                   },
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.pink[100],
//                     padding: EdgeInsets.symmetric(horizontal: 50, vertical: 15),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(20),
//                     ),
//                   ),
//                   child: Text(
//                     "Sign Up",
//                     style: TextStyle(color: Colors.white, fontSize: 18),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildTitle(String title) {
//     return Text(
//       title,
//       style: TextStyle(
//         fontSize: 24,
//         fontWeight: FontWeight.bold,
//         color: Colors.pink[300],
//       ),
//     );
//   }
//
//   Widget _buildTextField({
//     required TextEditingController controller,
//     required String label,
//     required IconData icon,
//     bool obscureText = false,
//     TextInputType keyboardType = TextInputType.text,
//     Widget? suffixIcon,
//     String? Function(String?)? validator,
//   }) {
//     return TextFormField(
//       controller: controller,
//       keyboardType: keyboardType,
//       obscureText: obscureText,
//       decoration: InputDecoration(
//         labelText: label,
//         labelStyle: TextStyle(color: Colors.pink[300]),
//         prefixIcon: Icon(icon, color: Colors.pink[300]),
//         suffixIcon: suffixIcon,
//         filled: true,
//         fillColor: Colors.white,
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(10),
//           borderSide: BorderSide.none,
//         ),
//       ),
//       validator: validator,
//     );
//   }
// }





// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
// import 'dart:io';
// import 'package:image_picker/image_picker.dart';
// import 'login.dart';
//
// class SignUpForm extends StatefulWidget {
//   const SignUpForm({super.key});
//
//   @override
//   State<SignUpForm> createState() => _SignUpFormState();
// }
//
// class _SignUpFormState extends State<SignUpForm> {
//   final _formKey = GlobalKey<FormState>();
//   TextEditingController nameController = TextEditingController();
//   TextEditingController placeController = TextEditingController();
//   TextEditingController postController = TextEditingController();
//   TextEditingController pinController = TextEditingController();
//   TextEditingController emailController = TextEditingController();
//   TextEditingController phoneController = TextEditingController();
//   TextEditingController usernameController = TextEditingController();
//   TextEditingController passwordController = TextEditingController();
//   bool _obscurePassword = true;
//
//   XFile? _image;
//
//   _imgFromCamera() async {
//     XFile? image = await ImagePicker().pickImage(
//       source: ImageSource.camera,
//       imageQuality: 50,
//     );
//     if (image != null) {
//       setState(() {
//         _image = image;
//       });
//     }
//   }
//
//   _imgFromGallery() async {
//     XFile? image = await ImagePicker().pickImage(
//       source: ImageSource.gallery,
//     );
//     if (image != null) {
//       setState(() {
//         _image = image;
//       });
//     }
//   }
//
//   void _showPicker(context) {
//     showModalBottomSheet(
//       context: context,
//       builder: (BuildContext bc) {
//         return SafeArea(
//           child: Container(
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//             ),
//             child: Wrap(
//               children: <Widget>[
//                 ListTile(
//                   leading: Icon(Icons.photo_library, color: Colors.pink[300]),
//                   title: Text('Photo Library', style: TextStyle(color: Colors.pink[300])),
//                   onTap: () {
//                     _imgFromGallery();
//                     Navigator.of(context).pop();
//                   },
//                 ),
//                 ListTile(
//                   leading: Icon(Icons.photo_camera, color: Colors.pink[300]),
//                   title: Text('Camera', style: TextStyle(color: Colors.pink[300])),
//                   onTap: () {
//                     _imgFromCamera();
//                     Navigator.of(context).pop();
//                   },
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           "User Registration",
//           style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
//         ),
//         backgroundColor: Colors.pink[100],
//         centerTitle: true,
//         iconTheme: IconThemeData(color: Colors.white),
//       ),
//       body: Form(
//         key: _formKey,
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.all(30.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Padding(
//                 padding: EdgeInsets.all(8.0),
//                 child: Center(
//                   child: GestureDetector(
//                     onTap: () {
//                       _showPicker(context);
//                     },
//                     child: CircleAvatar(
//                       radius: 55,
//                       backgroundColor: Colors.pink[100],
//                       child: _image != null
//                           ? ClipRRect(
//                         borderRadius: BorderRadius.circular(50),
//                         child: Image.file(
//                           File(_image!.path),
//                           width: 100,
//                           height: 100,
//                           fit: BoxFit.cover,
//                         ),
//                       )
//                           : Container(
//                         decoration: BoxDecoration(
//                           color: Colors.white,
//                           borderRadius: BorderRadius.circular(50),
//                         ),
//                         width: 100,
//                         height: 100,
//                         child: Icon(
//                           Icons.camera_alt,
//                           color: Colors.pink[300],
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 20),
//               _buildTitle("Personal Information"),
//               const SizedBox(height: 20),
//               _buildTextField(
//                 controller: nameController,
//                 label: "First Name",
//                 icon: Icons.person_outline,
//                 validator: (value) {
//                   if (value == null || value.isEmpty) {
//                     return 'Please enter your first name';
//                   }
//                   if (value.length < 2) {
//                     return 'Name must be at least 2 characters long';
//                   }
//                   if (!RegExp(r'^[a-zA-Z\s]+$').hasMatch(value)) {
//                     return 'Name should only contain letters';
//                   }
//                   return null;
//                 },
//               ),
//               const SizedBox(height: 20),
//               _buildTextField(
//                 controller: emailController,
//                 label: "Email",
//                 icon: Icons.email,
//                 keyboardType: TextInputType.emailAddress,
//                 validator: (value) {
//                   if (value == null || value.isEmpty) {
//                     return 'Please enter your email';
//                   }
//                   if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
//                     return 'Please enter a valid email';
//                   }
//                   return null;
//                 },
//               ),
//               const SizedBox(height: 20),
//               _buildTextField(
//                 controller: phoneController,
//                 label: "Phone",
//                 icon: Icons.phone,
//                 keyboardType: TextInputType.phone,
//                 validator: (value) {
//                   if (value == null || value.isEmpty) {
//                     return 'Please enter your phone number';
//                   }
//                   if (!RegExp(r'^[0-9]{10}$').hasMatch(value)) {
//                     return 'Please enter a valid 10-digit phone number';
//                   }
//                   if (value.startsWith('0')) {
//                     return 'Phone number should not start with 0';
//                   }
//                   return null;
//                 },
//               ),
//               const SizedBox(height: 20),
//               _buildTextField(
//                 controller: placeController,
//                 label: "Place",
//                 icon: Icons.place,
//                 validator: (value) {
//                   if (value == null || value.isEmpty) {
//                     return 'Please enter your place';
//                   }
//                   if (value.length < 2) {
//                     return 'Place must be at least 2 characters long';
//                   }
//                   if (!RegExp(r'^[a-zA-Z\s]+$').hasMatch(value)) {
//                     return 'Place should only contain letters';
//                   }
//                   return null;
//                 },
//               ),
//               const SizedBox(height: 20),
//               _buildTextField(
//                 controller: postController,
//                 label: "Post",
//                 icon: Icons.date_range,
//                 validator: (value) {
//                   if (value == null || value.isEmpty) {
//                     return 'Please enter your post';
//                   }
//                   if (value.length < 2) {
//                     return 'Post must be at least 2 characters long';
//                   }
//                   if (!RegExp(r'^[a-zA-Z\s]+$').hasMatch(value)) {
//                     return 'Post should only contain letters';
//                   }
//                   return null;
//                 },
//               ),
//               const SizedBox(height: 20),
//               _buildTextField(
//                 controller: pinController,
//                 label: "Pin",
//                 icon: Icons.pin_drop,
//                 keyboardType: TextInputType.number,
//                 validator: (value) {
//                   if (value == null || value.isEmpty) {
//                     return 'Please enter your pin';
//                   }
//                   if (!RegExp(r'^[0-9]{6}$').hasMatch(value)) {
//                     return 'Please enter a valid 6-digit pin';
//                   }
//                   if (!value.startsWith(RegExp(r'[1-9]'))) {
//                     return 'Pin should not start with 0';
//                   }
//                   return null;
//                 },
//               ),
//               const SizedBox(height: 20),
//               _buildTextField(
//                 controller: usernameController,
//                 label: "Username As email",
//                 icon: Icons.person_outline,
//                 validator: (value) {
//                   if (value == null || value.isEmpty) {
//                     return 'Please enter your username';
//                   }
//                   if (value.length < 4) {
//                     return 'Username must be at least 4 characters long';
//                   }
//                   if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
//                     return 'Username must be a valid email';
//                   }
//                   return null;
//                 },
//               ),
//               const SizedBox(height: 20),
//               _buildTextField(
//                 controller: passwordController,
//                 label: "Password",
//                 icon: Icons.password_outlined,
//                 obscureText: _obscurePassword,
//                 suffixIcon: IconButton(
//                   icon: Icon(
//                     _obscurePassword
//                         ? Icons.visibility_outlined
//                         : Icons.visibility_off_outlined,
//                     color: Colors.pink[300],
//                   ),
//                   onPressed: () {
//                     setState(() {
//                       _obscurePassword = !_obscurePassword;
//                     });
//                   },
//                 ),
//                 validator: (value) {
//                   if (value == null || value.isEmpty) {
//                     return 'Please enter your password';
//                   }
//                   if (value.length < 6) {
//                     return 'Password must be at least 6 characters long';
//                   }
//                   if (!RegExp(r'^(?=.*?[A-Za-z])(?=.*?[0-9]).{6,}$').hasMatch(value)) {
//                     return 'Password must contain letters and numbers';
//                   }
//                   return null;
//                 },
//               ),
//               const SizedBox(height: 40),
//               Center(
//                 child: ElevatedButton(
//                   onPressed: () async {
//                     if (_formKey.currentState!.validate()) {
//                       String firstname = nameController.text;
//                       String place = placeController.text;
//                       String post = postController.text;
//                       String pin = pinController.text;
//                       String email = emailController.text;
//                       String contact = phoneController.text;
//                       String username = usernameController.text;
//                       String password = passwordController.text;
//
//                       final sh = await SharedPreferences.getInstance();
//                       String url = sh.getString("url").toString();
//
//                       try {
//                         var uri = Uri.parse(url + 'userreg');
//                         var request = http.MultipartRequest('POST', uri);
//
//                         request.files.add(await http.MultipartFile.fromPath('image', _image!.path));
//                         request.fields['name'] = firstname;
//                         request.fields['email'] = email;
//                         request.fields['place'] = place;
//                         request.fields['post'] = post;
//                         request.fields['pin'] = pin;
//                         request.fields['contact'] = contact;
//                         request.fields['username'] = username;
//                         request.fields['password'] = password;
//
//                         var response = await request.send();
//
//                         if (response.statusCode == 200) {
//                           ScaffoldMessenger.of(context).showSnackBar(
//                             SnackBar(
//                               content: Text('Successfully Registered'),
//                               duration: Duration(seconds: 4),
//                               backgroundColor: Colors.pink[100],
//                             ),
//                           );
//                           Navigator.push(
//                             context,
//                             MaterialPageRoute(builder: (context) => login()),
//                           );
//                         } else {
//                           print('Registration failed');
//                         }
//                       } catch (e) {
//                         print(e);
//                       }
//                     }
//                   },
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.pink[100],
//                     padding: EdgeInsets.symmetric(horizontal: 50, vertical: 15),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(20),
//                     ),
//                   ),
//                   child: Text(
//                     "Sign Up",
//                     style: TextStyle(color: Colors.white, fontSize: 18),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildTitle(String title) {
//     return Text(
//       title,
//       style: TextStyle(
//         fontSize: 24,
//         fontWeight: FontWeight.bold,
//         color: Colors.pink[300],
//       ),
//     );
//   }
//
//   Widget _buildTextField({
//     required TextEditingController controller,
//     required String label,
//     required IconData icon,
//     bool obscureText = false,
//     TextInputType keyboardType = TextInputType.text,
//     Widget? suffixIcon,
//     String? Function(String?)? validator,
//   }) {
//     return TextFormField(
//       controller: controller,
//       keyboardType: keyboardType,
//       obscureText: obscureText,
//       decoration: InputDecoration(
//         labelText: label,
//         labelStyle: TextStyle(color: Colors.pink[300]),
//         prefixIcon: Icon(icon, color: Colors.pink[300]),
//         suffixIcon: suffixIcon,
//         filled: true,
//         fillColor: Colors.white,
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(10),
//           borderSide: BorderSide.none,
//         ),
//       ),
//       validator: validator,
//     );
//   }
// }





import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'login.dart';

class SignUpForm extends StatefulWidget {
  const SignUpForm({super.key});

  @override
  State<SignUpForm> createState() => _SignUpFormState();
}

class _SignUpFormState extends State<SignUpForm> {
  final _formKey = GlobalKey<FormState>();
  TextEditingController nameController = TextEditingController();
  TextEditingController placeController = TextEditingController();
  TextEditingController postController = TextEditingController();
  TextEditingController pinController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController usernameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  bool _obscurePassword = true;

  // Ward dropdown variables
  List<dynamic> _wards = [];
  String? _selectedWard;
  bool _isLoadingWards = false;

  XFile? _image;

  @override
  void initState() {
    super.initState();
    _fetchWards();
  }

  Future<void> _fetchWards() async {
    setState(() {
      _isLoadingWards = true;
    });

    try {
      final sh = await SharedPreferences.getInstance();
      String url = sh.getString("url").toString();

      final response = await http.get(Uri.parse(url + 'user_view_ward'));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['status'] == 'ok') {
          setState(() {
            _wards = data['data'];
          });
        }
      }
    } catch (e) {
      print('Error fetching wards: $e');
    } finally {
      setState(() {
        _isLoadingWards = false;
      });
    }
  }

  _imgFromCamera() async {
    XFile? image = await ImagePicker().pickImage(
      source: ImageSource.camera,
      imageQuality: 50,
    );
    if (image != null) {
      setState(() {
        _image = image;
      });
    }
  }

  _imgFromGallery() async {
    XFile? image = await ImagePicker().pickImage(
      source: ImageSource.gallery,
    );
    if (image != null) {
      setState(() {
        _image = image;
      });
    }
  }

  void _showPicker(context) {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext bc) {
        return SafeArea(
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            child: Wrap(
              children: <Widget>[
                ListTile(
                  leading: Icon(Icons.photo_library, color: Colors.pink[300]),
                  title: Text('Photo Library', style: TextStyle(color: Colors.pink[300])),
                  onTap: () {
                    _imgFromGallery();
                    Navigator.of(context).pop();
                  },
                ),
                ListTile(
                  leading: Icon(Icons.photo_camera, color: Colors.pink[300]),
                  title: Text('Camera', style: TextStyle(color: Colors.pink[300])),
                  onTap: () {
                    _imgFromCamera();
                    Navigator.of(context).pop();
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "User Registration",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.pink[100],
        centerTitle: true,
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(30.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.all(8.0),
                child: Center(
                  child: GestureDetector(
                    onTap: () {
                      _showPicker(context);
                    },
                    child: CircleAvatar(
                      radius: 55,
                      backgroundColor: Colors.pink[100],
                      child: _image != null
                          ? ClipRRect(
                        borderRadius: BorderRadius.circular(50),
                        child: Image.file(
                          File(_image!.path),
                          width: 100,
                          height: 100,
                          fit: BoxFit.cover,
                        ),
                      )
                          : Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(50),
                        ),
                        width: 100,
                        height: 100,
                        child: Icon(
                          Icons.camera_alt,
                          color: Colors.pink[300],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              _buildTitle("Personal Information"),
              const SizedBox(height: 20),
              _buildTextField(
                controller: nameController,
                label: "First Name",
                icon: Icons.person_outline,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your first name';
                  }
                  if (value.length < 2) {
                    return 'Name must be at least 2 characters long';
                  }
                  if (!RegExp(r'^[a-zA-Z\s]+$').hasMatch(value)) {
                    return 'Name should only contain letters';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              _buildTextField(
                controller: emailController,
                label: "Email",
                icon: Icons.email,
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your email';
                  }
                  if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
                    return 'Please enter a valid email';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              _buildTextField(
                controller: phoneController,
                label: "Phone",
                icon: Icons.phone,
                keyboardType: TextInputType.phone,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your phone number';
                  }
                  if (!RegExp(r'^[0-9]{10}$').hasMatch(value)) {
                    return 'Please enter a valid 10-digit phone number';
                  }
                  if (value.startsWith('0')) {
                    return 'Phone number should not start with 0';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              _buildTextField(
                controller: placeController,
                label: "Place",
                icon: Icons.place,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your place';
                  }
                  if (value.length < 2) {
                    return 'Place must be at least 2 characters long';
                  }
                  if (!RegExp(r'^[a-zA-Z\s]+$').hasMatch(value)) {
                    return 'Place should only contain letters';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              _buildTextField(
                controller: postController,
                label: "Post",
                icon: Icons.date_range,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your post';
                  }
                  if (value.length < 2) {
                    return 'Post must be at least 2 characters long';
                  }
                  if (!RegExp(r'^[a-zA-Z\s]+$').hasMatch(value)) {
                    return 'Post should only contain letters';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              _buildTextField(
                controller: pinController,
                label: "Pin",
                icon: Icons.pin_drop,
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your pin';
                  }
                  if (!RegExp(r'^[0-9]{6}$').hasMatch(value)) {
                    return 'Please enter a valid 6-digit pin';
                  }
                  if (!value.startsWith(RegExp(r'[1-9]'))) {
                    return 'Pin should not start with 0';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              _buildWardDropdown(),
              const SizedBox(height: 20),
              _buildTextField(
                controller: usernameController,
                label: "Username As email",
                icon: Icons.person_outline,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your username';
                  }
                  if (value.length < 4) {
                    return 'Username must be at least 4 characters long';
                  }
                  if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
                    return 'Username must be a valid email';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              _buildTextField(
                controller: passwordController,
                label: "Password",
                icon: Icons.password_outlined,
                obscureText: _obscurePassword,
                suffixIcon: IconButton(
                  icon: Icon(
                    _obscurePassword
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                    color: Colors.pink[300],
                  ),
                  onPressed: () {
                    setState(() {
                      _obscurePassword = !_obscurePassword;
                    });
                  },
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your password';
                  }
                  if (value.length < 6) {
                    return 'Password must be at least 6 characters long';
                  }
                  if (!RegExp(r'^(?=.*?[A-Za-z])(?=.*?[0-9]).{6,}$').hasMatch(value)) {
                    return 'Password must contain letters and numbers';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 40),
              Center(
                child: ElevatedButton(
                  onPressed: () async {
                    if (_formKey.currentState!.validate()) {
                      if (_selectedWard == null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Please select a ward'),
                            backgroundColor: Colors.red,
                          ),
                        );
                        return;
                      }

                      if (_image == null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Please select a profile image'),
                            backgroundColor: Colors.red,
                          ),
                        );
                        return;
                      }

                      String firstname = nameController.text;
                      String place = placeController.text;
                      String post = postController.text;
                      String pin = pinController.text;
                      String email = emailController.text;
                      String contact = phoneController.text;
                      String username = usernameController.text;
                      String password = passwordController.text;
                      String wardId = _selectedWard!;

                      final sh = await SharedPreferences.getInstance();
                      String url = sh.getString("url").toString();

                      try {
                        var uri = Uri.parse(url + 'userreg');
                        var request = http.MultipartRequest('POST', uri);

                        request.files.add(await http.MultipartFile.fromPath('image', _image!.path));
                        request.fields['name'] = firstname;
                        request.fields['email'] = email;
                        request.fields['place'] = place;
                        request.fields['post'] = post;
                        request.fields['pin'] = pin;
                        request.fields['contact'] = contact;
                        request.fields['username'] = username;
                        request.fields['password'] = password;
                        request.fields['ward'] = wardId;

                        var response = await request.send();

                        if (response.statusCode == 200) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Successfully Registered'),
                              duration: Duration(seconds: 4),
                              backgroundColor: Colors.pink[100],
                            ),
                          );
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => login()),
                          );
                        } else {
                          print('Registration failed');
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Registration failed. Please try again.'),
                              backgroundColor: Colors.red,
                            ),
                          );
                        }
                      } catch (e) {
                        print(e);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('An error occurred. Please try again.'),
                            backgroundColor: Colors.red,
                          ),
                        );
                      }
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.pink[100],
                    padding: EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  child: Text(
                    "Sign Up",
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTitle(String title) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: Colors.pink[300],
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    bool obscureText = false,
    TextInputType keyboardType = TextInputType.text,
    Widget? suffixIcon,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      obscureText: obscureText,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: Colors.pink[300]),
        prefixIcon: Icon(icon, color: Colors.pink[300]),
        suffixIcon: suffixIcon,
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
      ),
      validator: validator,
    );
  }

  Widget _buildWardDropdown() {
    return InputDecorator(
      decoration: InputDecoration(
        labelText: "Ward",
        labelStyle: TextStyle(color: Colors.pink[300]),
        prefixIcon: Icon(Icons.home_work_outlined, color: Colors.pink[300]),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: _selectedWard,
          isExpanded: true,
          hint: Text(
            _isLoadingWards ? 'Loading wards...' : 'Select your ward',
            style: TextStyle(color: Colors.grey),
          ),
          items: _wards.map((ward) {
            return DropdownMenuItem<String>(
              value: ward['id'].toString(),
              child: Text('Ward ${ward['wno']}'),
            );
          }).toList(),
          onChanged: (String? newValue) {
            setState(() {
              _selectedWard = newValue;
            });
          },
        ),
      ),
    );
  }
}