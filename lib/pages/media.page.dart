import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:file_picker/file_picker.dart';

class Media extends StatefulWidget {
  const Media({super.key});

  @override
  State<Media> createState() => _MediaState();
}

class _MediaState extends State<Media> {
  File? _selectedFile;
  String? _fileName;

  Future<void> uploadFile() async {
    try {
      final results = await FilePicker.platform.pickFiles(
        type: FileType.image,
        allowMultiple: false
      );

      if (results == null) return;

      PlatformFile pickedFile = results.files.single;

      setState(() {
        _selectedFile = File(pickedFile.path!);
      });
    } catch (e) {
      //
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        centerTitle: false,
        title: Row(
          children: [
            const Icon(Icons.image, size: 45, color: Colors.red),
            const SizedBox(width: 40),
            const Text(
              'Media',
              style: TextStyle(
                fontSize: 28,
                color: Colors.white,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Container(
            padding: const EdgeInsets.all(35),
            child: Column(
              children: [
                const Text(
                  "Image from assets",
                  style: TextStyle(fontSize: 25, color: Colors.amber),
                ),
                const SizedBox(height: 15),
                Image.asset(
                  "assets/image.png",
                  width: 300,
                  height: 150,
                  errorBuilder: (context, error, stackTrace) =>
                      Text('Asset error: $error'),
                ),
                const SizedBox(height: 15),
                const Text(
                  "Image from network",
                  style: TextStyle(fontSize: 25, color: Colors.amber),
                ),
                const SizedBox(height: 15),
                Image.network(
                  'https://docs.flutter.dev/assets/images/dash/dash-fainting.gif',
                  width: 350,
                  height: 150,
                  errorBuilder: (context, error, stackTrace) =>
                      Text('Network error: $error'),
                ),
                const SizedBox(height: 15),
                const Text(
                  "Image from memory",
                  style: TextStyle(fontSize: 25, color: Colors.amber),
                ),
                const SizedBox(height: 15),
                FutureBuilder<Uint8List>(
                  future: rootBundle
                      .load('assets/image.png')
                      .then((data) => data.buffer.asUint8List()),
                  builder: (context, snapshot) {
                    if (snapshot.hasData) {
                      return Image.memory(
                        snapshot.data!,
                        width: 350,
                        height: 150,
                      );
                    }
                    if (snapshot.hasError) {
                      return Text('Memory error: ${snapshot.error}');
                    }
                    return const CircularProgressIndicator();
                  },
                ),
                const SizedBox(height: 20),
                const Text(
                  "Image from file",
                  style: TextStyle(fontSize: 25, color: Colors.amber),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: uploadFile,
                  child: const Text("Upload File"),
                ),
                const SizedBox(height: 10),
                if (_selectedFile != null) ...[
                  Image.file(
                    _selectedFile!,
                    width: 350,
                    height: 150,
                    errorBuilder: (context, error, stackTrace) {
                      return Text('Error: $error');
                    },
                  ),
                ] else
                  const Text(
                    'No file selected yet',
                    style: TextStyle(color: Colors.grey),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}