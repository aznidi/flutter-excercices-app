// import 'dart:io';
//
// import 'package:file_picker/file_picker.dart';
// import 'package:flutter/material.dart';
//
// class PickerImage extends StatefulWidget {
//   const PickerImage({super.key});
//
//   @override
//   State<PickerImage> createState() => _PickerImageState();
// }
//
// class _PickerImageState extends State<PickerImage> {
//   @override
//   Widget build(BuildContext context) {
//
//     File? selectedImage;
//
//     Future<void> pickImage() async {
//       final result = await FilePicker.platform.pickFiles(
//         type: FileType.image,
//       );
//
//       if (result != null) {
//         setState(() {
//           selectedImage = File(result.files.single.path!);
//         });
//       }
//     }
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: Colors.blue,
//         centerTitle: false,
//         title: Row(
//           children: [
//             Icon(Icons.image, size: 45, color: Colors.red,),
//             SizedBox(width: 40,),
//             Text(
//               'Media Picker',
//               style: TextStyle(
//                 fontSize: 28,
//                 color: Colors.white,
//                 letterSpacing: 0.5,
//               ),
//             ),
//           ],
//         ),
//       ),
//       body: Center(
//         child: Container(
//           padding: EdgeInsets.all(35),
//           child: Column(
//             children: [
//               SizedBox(height: 30,),
//               Text("Image from memory", style: TextStyle(fontSize: 35, color: Colors.amber),),
//               SizedBox(height: 30,),
//
//               Text("Image from file", style: TextStyle(fontSize: 35, color: Colors.amber),),
//
//               ElevatedButton(onPressed: () => pickImage(), child: Text("Upload Image")),
//               Image.file(selectedImage!),
//               SizedBox(height: 30,),
//
//
//             ],
//           ),
//         ),
//       ),
//     );;
//   }
// }
